DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Aprendemos el numeral 3'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos instrumentos musicales de a tres.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 3.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 3 con semillas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a tres.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 3.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 3.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Es hora de jugar a completar los instrumentos musicales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a completar instrumentos musicales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los nombres de los instrumentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Completamos imágenes de instrumentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué instrumento completamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta de la música.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce instrumentos musicales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Completa imágenes de instrumentos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Encontramos las diferencias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos imágenes y buscamos diferencias de posición.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre dentro, fuera, encima y debajo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Encontramos diferencias entre dos imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué diferencias encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Observa con atención.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones espaciales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Encuentra diferencias entre imágenes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Aprendemos el numeral 4'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos vasos de agua de a cuatro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 4.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 4 con tiza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a cuatro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 4.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 4.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Aprendemos el numeral 5'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos nubes y dedos de una mano.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 5.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 5 con pintura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a cinco.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 5.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 5.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Jugamos a agrupar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a agrupar objetos en muchos y pocos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos qué es agrupar y cómo se hace.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Agrupamos objetos según consignas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cómo agrupamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con orden.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce cómo agrupar objetos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Agrupa objetos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'La noción de cantidad, temporalidad, clasificación y seriación asociada a las actividades productivas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a la feria: contamos, clasificamos y ordenamos productos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cantidades, tiempos y orden en las actividades productivas de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Ordenamos en serie productos de menor a mayor tamaño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuántos productos vendimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora las actividades productivas de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones de cantidad, tiempo, clasificación y seriación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica y ordena productos de la comunidad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Secuencias de patrones de diferentes tipos con objetos de su entorno'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Formamos series con objetos: tapa roja, tapa azul, tapa roja.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo se repite un patrón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un collar con un patrón de colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué patrón hicimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Persevera al completar patrones.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce secuencias de patrones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora secuencias de patrones con objetos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Temporalidad asociada a la realidad: ayer-hoy-mañana, día, semana, mes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos con un calendario: qué hicimos ayer, qué hacemos hoy y qué haremos mañana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el día, la semana y el mes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un calendario semanal con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué haremos mañana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Organiza sus actividades en el tiempo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones de ayer, hoy y mañana.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un calendario semanal.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'El nacimiento y crecimiento de un ser vivo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Sembramos una semilla y observamos cómo crece.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Observamos la imagen de la semillita y conversamos cómo nace y crece un ser vivo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Registramos con dibujos el crecimiento de la semilla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cómo está nuestra planta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Cuida a los seres vivos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el nacimiento y crecimiento de un ser vivo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Registra el crecimiento de una planta.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Artefactos tecnológicos, características y su uso en el ámbito familiar, escolar y comunitario'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos artefactos como la radio, el teléfono y la licuadora.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre sus características y su uso en la familia y la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un artefacto de juguete con cajas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué artefacto usa nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con cuidado los artefactos tecnológicos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce artefactos tecnológicos y su uso.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un artefacto de juguete.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Nociones de orden y correspondencia de cantidades y números en situaciones cotidianas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Repartimos un objeto a cada compañero y contamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el orden y la correspondencia uno a uno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Unimos cantidades con su número.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos si alcanzó para todos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Comparte con equidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la correspondencia entre cantidad y número.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Relaciona cantidades con números.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Las hermosas plantas ornamentales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Escuchamos a Uriel el jardinero y observamos plantas ornamentales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las plantas que adornan casas y plazas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Sembramos una flor en una maceta decorada.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué planta ornamental hay en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Cuida las plantas ornamentales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce plantas ornamentales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Siembra una flor en una maceta.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'El mate mágico'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Escuchamos la historia de Ana y el mate de la abuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Dialogamos sobre las plantas medicinales y su uso con adultos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Preparamos con ayuda un mate de manzanilla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué mate nos dan en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora los saberes de los abuelos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce plantas medicinales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Participa en la preparación de un mate.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Conteo y agrupación de elementos del entorno'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos y agrupamos piedritas, hojas y semillas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo contar y agrupar elementos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Agrupamos elementos por cantidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuántos grupos formamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con orden.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el conteo y la agrupación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta y agrupa elementos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'La tecnología y herramientas productivas a partir de nuestro contexto'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Exploramos herramientas de la comunidad como la chakitaclla o la pala.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la tecnología y herramientas de nuestro contexto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos herramientas de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué herramienta usa nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora la tecnología de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce herramientas productivas de su contexto.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora herramientas de juguete.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Las madres buscan a sus cachorros'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a que las madres buscan a sus cachorros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Dialogamos sobre cómo cuidan las madres a sus crías.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Unimos animales madres con sus crías.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué cría nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora a los animales silvestres.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce a los animales y sus crías.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Relaciona madres y crías.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Aprendemos el numeral 8'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos abejas y flores hasta 8.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Dialogamos sobre las abejas y el numeral 8.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 8 con lana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a ocho.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 8.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 8.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'La tecnología en la cotidianidad en la comunidad y la escuela'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos con objetos tecnológicos del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la tecnología en la comunidad y la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un mural de tecnología en la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué tecnología usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con cuidado la tecnología.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la tecnología cotidiana.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un mural de tecnología.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Artefactos tecnológicos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos imágenes de artefactos tecnológicos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cuáles son y para qué sirven.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos artefactos de la casa y de la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué artefacto usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con cuidado los artefactos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce artefactos tecnológicos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica artefactos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Aprendemos el numeral 9'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos los nueve departamentos de Bolivia en un mapa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 9.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 9 con pintura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a nueve.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora su país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 9.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 9.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Contamos hasta el numeral 10'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos los dedos de nuestras manos hasta 10.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 10.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos una tira de números del 1 al 10.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos hasta 10 en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por contar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 10.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta hasta 10.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Herramientas productivas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a plantar árboles con herramientas de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Dialogamos sobre las herramientas para plantar árboles.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos una pala de cartón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué herramienta usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con cuidado las herramientas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce herramientas productivas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora una herramienta.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Recordemos los numerales del 1 al 10'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Cantamos y contamos del 1 al 10.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Recordamos los numerales que aprendimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Relacionamos cantidades con numerales del 1 al 10.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué numeral nos gusta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta contando.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce los numerales del 1 al 10.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Relaciona cantidades con numerales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Acercamiento y familiarización en el uso de la tecnología'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Exploramos con ayuda una tableta o computadora.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo usar la tecnología con cuidado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Dibujamos en una tableta o en papel lo que vimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué aprendimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa la tecnología con cuidado.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce usos de la tecnología.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Usa la tecnología con supervisión.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Espacialidad en relación a sus experiencias vividas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a ubicarnos según nuestras experiencias: encima, debajo, entre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las posiciones en lugares que conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Ubicamos objetos según consignas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos dónde estuvimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Colabora en los juegos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones espaciales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ubica objetos según consignas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Estimación y comparación de medidas de longitud, peso, volumen, tiempo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Comparamos objetos por longitud, peso, volumen y tiempo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo estimar medidas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Medimos con objetos del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto fue más largo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce medidas de longitud, peso, volumen y tiempo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Compara objetos por su medida.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Objetos de la vida cotidiana y del contexto (forma, color, tamaño y textura) características'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Clasificamos objetos por forma, color, tamaño y textura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las características de los objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un mural de objetos clasificados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cómo clasificamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con orden.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce características de los objetos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica objetos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Jugamos a las escondidas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a las escondidas usando arriba, abajo, detrás y delante.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Describimos la imagen del juego.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Dibujamos dónde nos escondimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos dónde nos escondimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Respeta las reglas del juego.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones espaciales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Describe ubicaciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Materiales de aseo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos materiales de aseo y decimos para qué sirven.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre sus características y utilidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos materiales de aseo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué material usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa sus materiales de aseo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce materiales de aseo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica materiales de aseo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendemos el numeral 11'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos árboles hasta 11.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 11.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Coloreamos 11 árboles y trazamos el número.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a once.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 11.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta y traza el numeral 11.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendemos el numeral 12'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos flores de manzanilla hasta 12.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 12.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Coloreamos 12 flores y trazamos el número.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a doce.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 12.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta y traza el numeral 12.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendemos el numeral 13'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos animales hasta 13 según su hábitat.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 13.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Coloreamos 13 animales y trazamos el número.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a trece.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 13.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta y traza el numeral 13.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendamos el numeral 15'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos objetos de a 15 y escuchamos la radio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 15.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Coloreamos 15 objetos y trazamos el número.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a quince.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 15.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta y traza el numeral 15.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Figuras geométricas en la vida cotidiana y en el entorno'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Buscamos figuras geométricas en el entorno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las figuras en la vida cotidiana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un dibujo con figuras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué figura vimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Observa con atención.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce figuras geométricas del entorno.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Crea un dibujo con figuras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Longitud, peso, volumen y temperatura en las actividades familiares, escolares y comunitarias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Medimos y pesamos productos de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la longitud, el peso, el volumen y la temperatura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Comparamos objetos en una balanza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué pesó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce medidas en actividades cotidianas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Compara objetos por su peso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = '¡Dialogamos sobre el círculo!'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Buscamos objetos redondos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Dialogamos sobre el círculo y cómo es.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un dibujo con círculos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto redondo vimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta buscando formas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el círculo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Dibuja con círculos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendemos el numeral 1'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos productos de aseo de a uno y usamos la seña del 1.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 1.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Dibujamos un objeto y trazamos el 1.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay uno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 1.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 1.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendemos las unidades de medida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Medimos con vasos, pasos y una balanza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Dialogamos sobre medidas de volumen, longitud y peso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Registramos lo que medimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué medimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce unidades de medida.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Mide con medidas no convencionales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Nociones de tiempo día-noche; ayer-hoy-mañana; antes-después; tiempo de comer, tiempo de descansar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Ordenamos imágenes del día: comer, jugar, descansar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre día y noche, ayer, hoy y mañana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un reloj de rutinas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué haremos mañana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Organiza su tiempo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones de tiempo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena actividades en el tiempo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Números cardinales, su uso y utilidad en actividades de la vida cotidiana (relación cantidad…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos objetos y los relacionamos con su número.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los números en la vida diaria.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Relacionamos cantidades con números.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos dónde vemos números.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce números cardinales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Relaciona cantidad y número.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Uso de cuantificadores en situaciones de juego (correspondencia, mucho-poco, más que-menos que'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a comparar grupos: más que, menos que.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre mucho, poco, más y menos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Comparamos grupos de objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué grupo tenía más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con orden.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce cuantificadores.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Compara cantidades.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendemos el numeral 2'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos partes del cuerpo de a dos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 2.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 2.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué tenemos de a dos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 2.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 2.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Las actividades del día y de la noche'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Representamos actividades del día y de la noche.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos cómo sabemos si es de día o de noche.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos actividades del día y de la noche.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hacemos de noche.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Organiza sus actividades.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Diferencia el día y la noche.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica actividades.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Actividades de secuencia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Ordenamos imágenes de una actividad en secuencia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Describimos las acciones de cada imagen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos una secuencia de tres pasos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hicimos primero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Persevera al ordenar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce secuencias.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena acciones en secuencia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendemos el numeral 3'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Saltamos tres veces y formamos grupos de tres.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 3.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 3.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a tres.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con entusiasmo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 3.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 3.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = '¡Dialogamos sobre el triángulo!'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Buscamos objetos triangulares en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Dialogamos sobre el triángulo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un dibujo con triángulos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto triangular vimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta buscando formas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el triángulo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Dibuja con triángulos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Herramientas y materiales de trabajo utilizadas en las actividades productivas de las familias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos con herramientas de juguete de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las herramientas que usan las familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos herramientas con cartón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué herramienta usa nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora el trabajo de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce herramientas de trabajo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora herramientas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Materiales, herramientas y tecnologías utilizadas para obtener información, crear'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Usamos libros, láminas y una tableta para buscar información.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los materiales y tecnologías para informarnos y crear.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un dibujo con lo que aprendimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué información encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con cuidado los materiales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce materiales y tecnologías para informarse.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Crea un dibujo con información.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendemos el numeral'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Saltamos cuatro veces y formamos grupos de cuatro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 4.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 4.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a cuatro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con entusiasmo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 4.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 4.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = '¡Dialogamos sobre el cuadrado!'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Buscamos objetos cuadrados en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el cuadrado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un dibujo con cuadrados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto cuadrado vimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta buscando formas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el cuadrado.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Dibuja con cuadrados.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Aprendemos el numeral 5'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos y descontamos hasta 5 formando grupos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 5.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 5.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos hacia atrás desde 5.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 5.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta y descuenta hasta 5.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Verduras para cada niña y niño'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Repartimos verduras para cada niña y niño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los números cardinales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Contamos verduras y unimos con el número.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos si alcanzó para todos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Comparte con equidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce números cardinales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Relaciona cantidades con números.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Materiales y herramientas de nuestra comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos a los trabajadores de la comunidad y sus herramientas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los materiales y herramientas de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Relacionamos trabajadores con sus herramientas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué herramienta conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora el trabajo de la comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce herramientas de la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Relaciona trabajadores y herramientas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Correspondencia, clasificación y seriación con objetos según su forma, color, tamaño, longitud'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Clasificamos y ordenamos objetos por forma, color, tamaño y longitud.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la correspondencia y la seriación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos una seriación de objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cómo ordenamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Persevera al ordenar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la clasificación y la seriación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena objetos en serie.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Estimaciones matemáticas, noción de tiempo y su aplicación en las actividades familiares'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Estimamos cuánto tardamos en hacer una tarea.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el tiempo en las actividades de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Registramos el tiempo de actividades con un reloj de arena.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué tarea fue más larga.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Organiza su tiempo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce estimaciones y nociones de tiempo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Estima el tiempo de actividades.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Figuras geométricas y cuerpos geométricos en la vida cotidiana y en el entorno'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Buscamos figuras y cuerpos geométricos como pelotas y cajas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre figuras y cuerpos geométricos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Construimos con cajas y tubos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué cuerpo usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta construyendo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce figuras y cuerpos geométricos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Construye con cuerpos geométricos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Orientación espacial de ubicación, dirección, distancia, y posición en relación a objetos, personas y lugares'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a orientarnos: cerca, lejos, a la derecha, a la izquierda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la ubicación, dirección y distancia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Seguimos un recorrido con indicaciones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos hacia dónde fuimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Colabora en los juegos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce orientación espacial.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Se orienta según consignas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Contamos hasta el numeral 6'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos velas hasta 6 para el cumpleaños de Omar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 6.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 6.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a seis.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 6.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 6.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Jugamos a ser detectives'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a ser detectives buscando figuras escondidas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los nombres de las figuras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Encontramos y coloreamos figuras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuántas encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Observa con atención.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce figuras geométricas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Encuentra figuras.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = '¡A seleccionar!'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Completamos series de objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre qué falta en cada serie.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Coloreamos las imágenes que faltan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué serie completamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Persevera al completar series.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce series.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Completa series.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Nociones de tiempo en actividades de la familia y la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Conversamos sobre lo que hacemos en la mañana, la tarde y la noche.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el tiempo en las actividades de la familia y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un reloj de actividades de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hacemos en la tarde.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Organiza su tiempo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones de tiempo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena actividades de la familia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Secuencia de números en conteos y desconteos simples con objetos (antecesor y sucesor)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a contar y descontar objetos y decir qué número va antes y después.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el antecesor y el sucesor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Completamos números que faltan en una tira.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué número va después del 5.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el antecesor y el sucesor.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta y descuenta con objetos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Contamos hasta el numeral 7'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos y descontamos hasta 7 formando grupos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 7.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 7.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a siete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 7.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta y descuenta hasta 7.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Artefactos, herramientas y su utilidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Exploramos materiales y herramientas del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre su utilidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos herramientas por su uso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué herramienta usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con cuidado las herramientas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce artefactos y herramientas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica herramientas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Uso responsable de aparatos tecnológicos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Conversamos sobre la computadora de casa y la usamos con ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el uso responsable de aparatos tecnológicos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un cartel de uso responsable.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuánto tiempo usamos pantallas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa la tecnología con responsabilidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el uso responsable de la tecnología.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un cartel de uso responsable.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Artefactos, herramientas su utilidad, precaución y su uso adecuado en la vida cotidiana'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos herramientas y decimos cómo usarlas con cuidado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la precaución al usar artefactos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos artefactos seguros y peligrosos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué artefacto usamos con cuidado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con precaución los artefactos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el uso adecuado de artefactos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica artefactos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Números ordinales y cardinales y su uso en actividades cotidianas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Formamos una fila y decimos quién es primero, segundo y tercero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre números ordinales y cardinales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Ordenamos objetos y decimos su posición.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos en qué lugar quedamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Respeta su lugar en la fila.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce números ordinales y cardinales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena objetos por su posición.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Aprendemos hasta el numeral 8'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos imágenes de fuego y otros fenómenos hasta 8.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 8.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 8.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a ocho.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por los números.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el numeral 8.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza el numeral 8.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Elementos de la naturaleza'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos al veo veo buscando elementos de la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los elementos de la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos tarjetas de los elementos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué elemento encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce elementos de la naturaleza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora tarjetas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Tecnología en la familia, sus características y precauciones en su utilización'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos aparatos tecnológicos de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre sus características y precauciones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un cartel de precauciones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué aparato usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con precaución la tecnología.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la tecnología en la familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un cartel de precauciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Uso responsable de los aparatos tecnológicos digitales con supervisión de los adultos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Usamos con ayuda un aparato digital para ver un cuento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el uso supervisado de aparatos digitales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos acuerdos de uso de pantallas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos con quién usamos la tecnología.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa la tecnología con supervisión.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el uso responsable de aparatos digitales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora acuerdos de uso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Conociendo la importancia y el uso del reloj'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos un reloj y jugamos a moverle las agujas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo el reloj mide el tiempo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un reloj de cartón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos a qué hora llegamos a la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Organiza su tiempo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el uso del reloj.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un reloj de cartón.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Contamos hasta el numeral 10'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos escarapelas hasta 10.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Recordamos los números antes del 10.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Completamos una tira del 1 al 10.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos hasta 10.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta contando.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce los números hasta el 10.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta hasta 10.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Correspondencia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos los símbolos patrios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la correspondencia entre cantidad y número.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Unimos símbolos con su numeral.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuántos símbolos patrios hay.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Respeta los símbolos patrios.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la correspondencia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Une cantidades con numerales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'El sistema monetario en actividades productivas desarrolladas en el entorno cotidiano (pago de servicios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a la tienda pagando con monedas y billetes de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el dinero en las actividades de la familia y el pago de servicios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos monedas y billetes de papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué compramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con responsabilidad el dinero.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el sistema monetario.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Usa monedas en el juego de la tienda.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'La cultura tributaria y su aplicación en las actividades productivas de la familia y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a la tienda entregando un comprobante al vender.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre por qué se pagan impuestos y se pide factura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos facturas de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos para qué sirve la factura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora la responsabilidad tributaria.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la cultura tributaria.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora facturas de juguete.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Contando lo que vemos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos una imagen y contamos lo que vemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Describimos colores y elementos de la imagen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Registramos cuántos elementos hay.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué contamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Observa con atención.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce cantidades en imágenes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta elementos en imágenes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Nociones de orden y correspondencia en situaciones cotidianas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Repartimos materiales en orden a cada compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el orden y la correspondencia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Unimos objetos con su pareja.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos si alcanzó para todos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Comparte con orden.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el orden y la correspondencia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Relaciona objetos en correspondencia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Solución de problemas matemáticos adición (agregar) y sustracción (quitar)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a agregar y quitar objetos de una canasta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre sumar y restar en situaciones cotidianas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Resolvemos problemas con objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuántos quedaron.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Persevera al resolver problemas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la adición y la sustracción.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Resuelve problemas de agregar y quitar.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Sistema monetario en actividades productivas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a vender plantas alimenticias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo llegan los alimentos y cuánto cuestan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos precios para la tienda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuánto pagamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con responsabilidad el dinero.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el sistema monetario.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Usa dinero de juguete.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Es momento de medir'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Medimos plantas con una tira de papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre qué objetos podemos medir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Registramos cuánto miden las plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué planta es más alta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la medición.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Mide plantas con una tira de papel.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Artefactos tecnológicos y sus cambios en el tiempo: antes, ahora, después'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos un teléfono antiguo y uno actual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los cambios de los artefactos en el tiempo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Ordenamos imágenes de antes, ahora y después.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué artefacto cambió.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora los avances tecnológicos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce cambios en los artefactos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena imágenes en el tiempo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Números para identificar, contar, descontar, clasificar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos con números para contar, clasificar y ordenar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los usos de los números.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos tarjetas de números.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos dónde usamos números.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce usos de los números.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Usa números para contar y clasificar.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Animales de nuestra región'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos animales de nuestra región.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los animales que vemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Coloreamos un cuadro por cada animal.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuántos animales hay.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora a los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce cantidades.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Registra cantidades.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = '¡Aprendamos a sumar!'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos imágenes y juntamos grupos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre sumar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Resolvemos sumas con objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuánto sumamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Persevera al sumar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la suma.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Resuelve sumas sencillas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Cambios que ocurren en objetos y materiales, cuando se desplazan, se mojan, se disuelven, se mezclan'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Experimentamos mojando, mezclando y disolviendo materiales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los cambios en los objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Registramos los cambios con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué cambio vimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra curiosidad al experimentar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce cambios en los materiales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Registra cambios en materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Diversidad de objetos, medios tecnológicos y su uso con responsabilidad en la vida cotidiana'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos objetos y medios tecnológicos del entorno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre su uso responsable.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un cartel de uso responsable.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué medio usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con responsabilidad la tecnología.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce medios tecnológicos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un cartel.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Cambios que ocurren en los objetos y materiales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos cómo cambia el hielo, el papel mojado y la plastilina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Comentamos los cambios que vemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Registramos los cambios en una lámina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué cambió.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra curiosidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce cambios en los objetos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Registra cambios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Jugamos a sumar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos objetos del aula y los sumamos con ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo sumar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Resolvemos sumas con objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos el resultado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Persevera al sumar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la suma.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Resuelve sumas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Los cambios de la tecnología a lo largo del tiempo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos cómo cambió la tecnología con el tiempo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Comentamos los cambios de la tecnología.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Ordenamos imágenes de la tecnología.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué cambio nos sorprendió.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora los avances tecnológicos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce cambios en la tecnología.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena imágenes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Jugamos a la sustracción'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Resolvemos problemas de quitar con objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la sustracción.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Resolvemos restas con ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuántos quedaron.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Persevera al restar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la sustracción.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Resuelve restas sencillas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;

DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Los sentidos su cuidado, protección e higiene'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a adivinar objetos con cada sentido.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo proteger y mantener limpios los ojos, los oídos y la nariz.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un dado de los sentidos con sus cuidados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué cuidado practicamos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica la higiene de sus sentidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el cuidado e higiene de los sentidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un dado de los sentidos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Materiales y hábitos de higiene personal'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos el lavado de manos, el cepillado de dientes y revisamos nuestras uñas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los materiales y hábitos de higiene personal.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un calendario de hábitos de higiene.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hábito cumplimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica hábitos de higiene personal.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce materiales y hábitos de higiene.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un calendario de hábitos de higiene.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Importancia de las frutas y verduras en la alimentación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos al mercado vendiendo y comprando frutas y verduras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las frutas y verduras que venden en el mercado y por qué son importantes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una brocheta de frutas con ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué fruta comeremos mañana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Consume frutas y verduras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce frutas y verduras de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Prepara una brocheta de frutas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Cada día me alimento y voy creciendo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Nos medimos con una cinta y comparamos con los compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo los alimentos nos ayudan a crecer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una tira de crecimiento con nuestra estatura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué comemos para crecer sanos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Muestra interés por su crecimiento.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce que la alimentación ayuda a crecer.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Registra su estatura en una tira.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Producción de alimentos naturales (frutas y verduras) de acuerdo con el ciclo agrícola en la comunidad y…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Sembramos semillas de verduras en vasitos y las regamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo se producen frutas y verduras según las épocas del año en la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un calendario sencillo de siembra y cosecha.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué se cosecha en nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora la producción de alimentos de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el ciclo de producción de frutas y verduras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Siembra semillas y registra su crecimiento.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'El agua es un derecho y es un deber cuidar los ríos y lagos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de ríos y lagos y jugamos a limpiar un río de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre el derecho al agua y el deber de cuidar los ríos y lagos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel con nuestro compromiso de cuidar el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos para cuidar los ríos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el agua de ríos y lagos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el agua como derecho y su cuidado como deber.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de compromiso con el agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Actividades productivas en la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a sembrar, regar y cosechar como los agricultores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Observamos la imagen y conversamos sobre el trabajo de los agricultores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos con plastilina productos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué producen en nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora el trabajo de los agricultores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce actividades productivas de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora productos de la comunidad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Respetamos a la Madre Tierra para vivir en armonía'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a saludar a la Madre Tierra y agradecerle por lo que nos da.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre los buenos hábitos para vivir en armonía con la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un mural de agradecimiento a la Madre Tierra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos para respetar la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Respeta a la Madre Tierra.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce buenos hábitos para vivir en armonía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Participa en un mural de agradecimiento.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Aseo y orden en la vivienda de la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a ordenar la casita del aula y limpiar los rincones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el aseo y el orden en la casa, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cuadro de tareas de orden con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué ordenamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Mantiene el orden en sus espacios.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia del aseo y el orden.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Realiza tareas de aseo y orden.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Depósito de residuos sólidos en los contenedores diferenciados por colores en la familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a depositar residuos en contenedores de colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre qué residuo va en cada contenedor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos contenedores de colores con cajas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo separamos los residuos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Deposita los residuos en su lugar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los contenedores por colores.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica residuos en contenedores.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Higiene y orden en la vivienda, escuela, comunidad y prevención de enfermedades'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a limpiar y ordenar el aula para que no haya microbios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo la higiene y el orden previenen enfermedades.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de higiene para el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hicimos para mantener limpio el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica la higiene y el orden.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la relación entre higiene y salud.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de higiene.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Uso adecuado del inodoro, letrina o pozo séptico en la vivienda, la escuela y la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos el baño de la escuela y practicamos su uso correcto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el uso adecuado del inodoro, la letrina y el lavado de manos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos con dibujos los pasos para usar bien el baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo usamos el baño hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Usa adecuadamente los servicios sanitarios.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el uso correcto del inodoro o la letrina.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa los pasos para usar el baño.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'La familia vive en una casa'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a la casita representando a quienes viven en ella.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre la casa donde vivimos y cómo ayudamos a mantenerla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una casa con cajas y dibujamos a nuestra familia dentro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué nos gusta de nuestra casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida y ordena su casa con la familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la casa como lugar de la familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una casa con cajas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Uso adecuado de artefactos sanitarios donde vivimos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de un niño usando el lavamanos y el inodoro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el uso adecuado de los artefactos sanitarios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de buen uso del baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidamos el baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida los artefactos sanitarios.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el uso de los artefactos sanitarios.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de buen uso del baño.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Elementos de la naturaleza y los fenómenos naturales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Salimos al patio a sentir el viento, el sol y observar las nubes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el agua, el aire, la tierra y los fenómenos como la lluvia y el viento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un molinete para jugar con el viento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué fenómeno vimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Muestra curiosidad por la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce elementos y fenómenos naturales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un molinete de viento.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Uso eficiente y cuidado del agua potable en la vida cotidiana'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a llenar vasos de agua sin derramarla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo usar el agua potable sin desperdiciarla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de cuidado del agua potable.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo ahorramos agua hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Usa el agua potable con responsabilidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce formas de cuidar el agua potable.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de ahorro de agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Juntos cuidamos el lugar donde vivimos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Hacemos una campaña de limpieza en el patio con la familia o el curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre la importancia de cuidar y proteger el lugar donde vivimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos carteles para cuidar nuestro barrio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hicimos para cuidar el lugar donde vivimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el lugar donde vive.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce acciones para cuidar su entorno.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Participa en una campaña de limpieza.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Cosecha de agua de lluvias y sus beneficios en los sistemas de vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Recogemos agua de lluvia en baldes y la usamos para regar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo cosechar agua de lluvia y sus beneficios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un recipiente para recoger agua de lluvia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos para qué usaremos el agua de lluvia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora el agua de lluvia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los beneficios de cosechar agua de lluvia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un recolector de agua de lluvia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Elementos de la naturaleza: agua, aire, tierra y fuego como parte de los sistemas de vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a tocar tierra, soplar aire, sentir agua y ver el sol.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el agua, el aire, la tierra y el fuego como parte de la vida.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos tarjetas de los cuatro elementos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos por qué los necesitamos para vivir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora los elementos de la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los cuatro elementos de la naturaleza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora tarjetas de los elementos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Atención a los desastres'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos un simulacro de sismo: nos agachamos, nos cubrimos y salimos en orden.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos qué son los desastres y qué hacer cuando ocurren.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos la mochila de emergencia con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos si hay un desastre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Actúa con calma ante emergencias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce qué hacer ante un desastre.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Participa en un simulacro de emergencia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Los residuos sólidos en su lugar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a separar residuos en la familia y la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre la importancia de seleccionar los residuos sólidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos contenedores para el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo separamos los residuos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Deposita los residuos en su lugar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la selección de residuos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica residuos sólidos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Características de agua limpia y agua residual'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos agua limpia y agua sucia en dos frascos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las características del agua limpia y del agua residual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Clasificamos imágenes de agua limpia y agua usada.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué agua podemos beber.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el agua limpia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Diferencia agua limpia de agua residual.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica imágenes de agua limpia y residual.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Características de los fenómenos naturales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos el cielo y jugamos a imitar la lluvia, el viento y el granizo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las características de los fenómenos naturales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un calendario del tiempo con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué tiempo hizo hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Muestra curiosidad por los fenómenos naturales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce las características de la lluvia, el viento y el granizo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Registra el tiempo en un calendario.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Los instrumentos necesitan aire para emitir sonidos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Soplamos silbatos, flautas y botellas para producir sonidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre la importancia del aire para los instrumentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un instrumento de viento sencillo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué instrumento sonó mejor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Disfruta experimentando con el aire.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce que el aire produce sonidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un instrumento de viento.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Evitamos la contaminación acústica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Escuchamos sonidos fuertes y suaves y decimos cuáles molestan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la contaminación acústica.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de «Silencio, por favor».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo evitaremos ruidos fuertes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Evita producir ruidos molestos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la contaminación acústica.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel contra el ruido.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Cuidar el agua es responsabilidad de las personas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a ser guardianes del agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre quiénes son responsables de cuidar el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una insignia de guardián del agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidamos el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Asume la responsabilidad de cuidar el agua.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce su responsabilidad en el cuidado del agua.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una insignia de guardián del agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Uso eficiente del agua potable en las actividades diarias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos cerrar el grifo mientras nos lavamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre por qué cuidar el agua y qué acciones ayudan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de ahorro de agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo ahorramos agua en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Usa el agua con responsabilidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce acciones para usar el agua eficientemente.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de ahorro de agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'El agua es un recurso que se puede cosechar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Recogemos agua de lluvia y la usamos para regar plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Observamos por qué es importante cosechar el agua de lluvia y para qué sirve.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un recolector sencillo de agua de lluvia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos para qué usamos el agua cosechada.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora el agua como recurso.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce que el agua de lluvia se puede cosechar.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un recolector de agua de lluvia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Características, cuidado y protección de los animales (fauna) y las plantas (flora) como parte del sistema de…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Salimos al patio a observar plantas y animales y anotamos con dibujos lo que vemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las características de los animales y las plantas y cómo protegerlos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un álbum de flora y fauna de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué animal o planta cuidaremos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida a los animales y las plantas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce características de la flora y la fauna.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un álbum de flora y fauna.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Crecimiento, necesidades y protección de los seres vivos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos el crecimiento de una planta y una mascota del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre lo que necesitan los seres vivos para crecer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una secuencia de crecimiento con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué necesita un ser vivo para crecer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Protege a los seres vivos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce las necesidades de los seres vivos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Ordena la secuencia de crecimiento de un ser vivo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Protección de la flora y fauna de nuestra comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Recorremos el entorno de la escuela buscando plantas y animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo proteger la flora y la fauna de nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos carteles para proteger plantas y animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué planta o animal protegeremos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Protege la flora y la fauna.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce plantas y animales de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora carteles de protección.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Comprendemos el cuento'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Recordamos el cuento de la oruga investigadora.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Respondemos qué le encantaba a la oruga y qué seres vivos descubrió.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Dibujamos a la oruga y los seres vivos que encontró.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué parte del cuento nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Escucha con atención los cuentos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Comprende las ideas principales de un cuento.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa un cuento en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'El ciclo de vida de las personas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos fotografías de bebés, niños, adultos y abuelos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el ciclo de vida: nacer, crecer y envejecer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Ordenamos imágenes del ciclo de vida de las personas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos en qué etapa estamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora a las personas en todas las etapas de la vida.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el ciclo de vida de las personas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Ordena las etapas del ciclo de vida.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Todas y todos somos importantes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a cuidar plantas, animales y personas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre lo que necesitan los seres vivos para vivir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Encerramos en un círculo a los seres vivos de una lámina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos por qué todos son importantes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Respeta a todos los seres vivos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce las necesidades de los seres vivos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Identifica seres vivos en una lámina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Tierra fértil'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Tocamos y observamos tierra fértil y tierra seca.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre cómo abonar la tierra para producir alimentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Preparamos una maceta con tierra abonada y sembramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué sembramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida la tierra.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia de la tierra fértil.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Prepara una maceta con tierra abonada.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Animales silvestres, domésticos y de campo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a clasificar animales en silvestres, domésticos y de campo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre dónde viven y cómo se relacionan con las personas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un mural con los tres grupos de animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué animal tenemos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Respeta a los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Diferencia animales silvestres, domésticos y de campo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica animales en un mural.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'La planta y cuidados para su crecimiento'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Sembramos una semilla y la regamos cada día.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre lo que necesita una planta para crecer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un registro con dibujos del crecimiento de la planta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo está nuestra planta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida las plantas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los cuidados de una planta.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Registra el crecimiento de una planta.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Las plantas: clasificación por su utilidad: alimenticias, medicinales y sus beneficios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Olemos y tocamos plantas alimenticias y medicinales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo clasificamos las plantas según su utilidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Clasificamos plantas en alimenticias y medicinales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué planta útil hay en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora la utilidad de las plantas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Clasifica plantas por su utilidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica plantas alimenticias y medicinales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Las plantas maravillosas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos plantas de la comunidad y decimos su nombre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las plantas que conocemos y para qué sirven.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Unimos con líneas cada planta con su uso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué planta conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora las plantas de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce plantas de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Relaciona plantas con su uso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Visitamos el mercado de la comunidad o del barrio'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Visitamos el mercado o jugamos a la feria con plantas útiles.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las plantas que se venden en el mercado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una lista con dibujos de lo que compramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué compramos en el mercado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora el trabajo de los vendedores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce plantas útiles del mercado.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una lista de compras con dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Las plantas alimenticias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Probamos alimentos que vienen de plantas: papa, maíz, zanahoria.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las plantas alimenticias y cómo nos nutren.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una ensalada sencilla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué planta alimenticia comimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Consume plantas alimenticias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce plantas alimenticias.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Prepara una ensalada sencilla.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Las plantas son fuente de vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos respirar profundo junto a las plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre por qué las plantas son fuente de vida.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Sembramos una planta para el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué planta tenemos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida las plantas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia de las plantas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Siembra una planta.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Cuidado y protección de la Madre Tierra en actividades diarias de la familia y la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a recoger basura, regar plantas y ahorrar agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo cuidar la Madre Tierra en las actividades diarias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un compromiso familiar de cuidado de la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hicimos para cuidar la Madre Tierra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida la Madre Tierra.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce acciones de cuidado de la Madre Tierra.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un compromiso familiar.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Forestación y reforestación, beneficios que brinda a los sistemas de vida frente al cambio climático'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Plantamos un arbolito en la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo los árboles nos protegen del calor y limpian el aire.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de forestación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidaremos el árbol.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida los árboles.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los beneficios de la forestación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Participa en la plantación de un árbol.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Uso adecuado de la energía eléctrica en la comunidad y la escuela'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a apagar luces cuando no las usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el uso adecuado de la energía eléctrica.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de «Apaga la luz».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo ahorramos energía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Ahorra energía eléctrica.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el uso adecuado de la energía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de ahorro de energía.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Los animales de granja'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Imitamos los sonidos y movimientos de animales de granja.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre los animales de granja y cómo se crían.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos con plastilina animales de granja.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué animal de granja conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida a los animales de granja.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce animales de granja.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Modela animales de granja.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Cuidemos nuestra fauna en Bolivia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de animales de nuestra región.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre las características de los animales y las plantas de nuestra región.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un mural de la fauna de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué animal de Bolivia nos gusta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Protege la fauna de Bolivia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce animales de su región.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Participa en un mural de la fauna.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Abonos orgánicos y sus beneficios en la fertilidad de la tierra'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Preparamos abono con restos de frutas y verduras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo los abonos orgánicos hacen fértil la tierra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una compostera sencilla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué restos podemos usar como abono.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora el uso de abonos orgánicos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los beneficios del abono orgánico.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una compostera sencilla.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Energías limpias que no contaminan: energía solar, energía eólica y energía hidráulica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos con molinetes al viento y observamos el sol.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la energía del sol, del viento y del agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un molinete de viento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué energía limpia conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora las energías limpias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce energías limpias.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un molinete de viento.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Ahorramos energía eléctrica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a apagar aparatos que no usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre quiénes deben ahorrar energía y cómo hacerlo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de ahorro de energía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo ahorramos energía en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Ahorra energía eléctrica.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce formas de ahorrar energía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de ahorro.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Energía limpia que no contamina'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de molinos de viento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre qué es la energía eólica y para qué sirve.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un molino de viento de papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué movimos con el viento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora las energías limpias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la energía eólica.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un molino de viento.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Energía verde sin contaminación al medio ambiente'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos paneles solares en imágenes y sentimos el calor del sol.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la energía solar y la energía que no contamina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un horno solar sencillo con ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué calentamos con el sol.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora la energía solar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la energía solar.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Experimenta con la energía solar.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Los árboles son fuente de vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Abrazamos un árbol y observamos sus partes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre cómo cuidar los árboles.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un árbol con material natural.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidaremos los árboles.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida los árboles.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los árboles como fuente de vida.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un árbol con material natural.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Aprendemos a forestar y reforestar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Participamos en una campaña de plantación de árboles.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre forestar y reforestar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de la campaña de forestación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué árbol plantamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Participa en la forestación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la forestación y la reforestación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Participa en una campaña de forestación.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Cuerpo humano, características, funciones'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a «Simón dice» tocando las partes del cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las características y funciones del cuerpo y su cuidado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Dibujamos nuestra silueta y nombramos sus partes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidaremos nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce características y funciones del cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Dibuja su silueta con sus partes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Cuerpo humano, sus características físicas, funciones y cuidados'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Nos comparamos con un compañero: altura, cabello, ojos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las características físicas del cuerpo y sus cuidados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una ficha con nuestras características.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué nos hace únicos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora su cuerpo y el de los demás.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce las características físicas del cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una ficha de sus características.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Salud integral: alimentación, actividad física, buen descanso, salud emocional expresada por el cuerpo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos, comemos sano y descansamos en un circuito de bienestar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la alimentación, la actividad física, el descanso y las emociones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de hábitos saludables.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hicimos hoy para estar sanos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su salud integral.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce hábitos de salud integral.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de hábitos saludables.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Mi cuerpo, como el tuyo, es necesario cuidarlo y protegerlo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Nos observamos en el espejo y nombramos las partes del cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo cuidar y proteger nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un muñeco articulado de papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué parte del cuerpo protegemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida y protege su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce las partes del cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un muñeco articulado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Hábitos de higiene'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos el lavado de manos y de dientes con una canción.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cuántas veces al día debemos asearnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un registro de hábitos de higiene.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hábito cumplimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica hábitos de higiene.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia de los hábitos de higiene.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Registra sus hábitos de higiene.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Funcionamiento, cuidado e higiene de los sentidos durante las actividades cotidianas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Exploramos con los sentidos objetos del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo funcionan y se cuidan los sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un libro de los sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué sentido usamos más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida sus sentidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el funcionamiento de los sentidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un libro de los sentidos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Hábitos de higiene personal'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos el aseo del cuerpo, el cepillado y el lavado de manos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los hábitos de higiene personal.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un kit de aseo con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hábito practicamos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica hábitos de higiene personal.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce hábitos de higiene personal.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un kit de aseo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Prevención de enfermedades e infecciones contagiosas y virales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a cubrirnos la boca al toser y a lavarnos las manos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo prevenir enfermedades contagiosas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de prevención de enfermedades.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos para no enfermarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica medidas de prevención.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce formas de prevenir enfermedades.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de prevención.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Cuidamos nuestra salud integral'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a ser doctores y revisamos a un muñeco.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la importancia de la prevención de enfermedades.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un botiquín de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidamos nuestra salud en familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su salud.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la prevención de enfermedades.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un botiquín de juguete.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Cuidamos nuestra salud y prevenimos enfermedades'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos lavarnos los dientes y comer alimentos sanos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cuántas veces al día lavarnos los dientes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un calendario de cepillado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cuántas veces nos cepillamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su salud.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce hábitos para prevenir enfermedades.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Registra su cepillado diario.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Alimentación saludable de acuerdo con el arco de la alimentación y precaución en el consumo de alimentos…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Armamos el arco de la alimentación con imágenes de alimentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la alimentación saludable y la precaución con alimentos procesados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un plato saludable según el arco de la alimentación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué alimento comeremos menos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Elige alimentos saludables.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el arco de la alimentación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un plato saludable.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Alimentos nutritivos que permiten el desarrollo físico y cognitivo (prevención de la desnutrición'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Probamos alimentos nutritivos como huevo, quinua y frutas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los alimentos que nos ayudan a crecer y pensar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una lonchera nutritiva con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué alimento nutritivo comimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Consume alimentos nutritivos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce alimentos nutritivos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una lonchera nutritiva.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Producción, higiene y consumo de alimentos naturales (frutas y verduras) de acuerdo con el ciclo agrícola en…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Lavamos frutas y verduras antes de comerlas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la producción y la higiene de los alimentos naturales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Preparamos una ensalada de frutas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo lavamos los alimentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Practica la higiene de los alimentos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la higiene de los alimentos naturales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Prepara una ensalada de frutas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Prevenimos enfermedades'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos lavarnos las manos antes de comer y después del baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo evitar enfermarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de lavado de manos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cuándo nos lavamos las manos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Previene enfermedades.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce formas de prevenir enfermedades.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de lavado de manos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Descubro con mis sentidos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a percibir aromas, sabores, colores, sonidos y texturas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo percibimos el mundo con los sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una caja sensorial.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué descubrimos con los sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Muestra curiosidad al explorar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce cómo funcionan los sentidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Explora con sus sentidos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Cuidamos nuestros sentidos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a protegernos los ojos y los oídos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el cuidado de los sentidos para evitar accidentes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de cuidado de los sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidaremos nuestros sentidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida sus sentidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce cuidados de los sentidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de cuidado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Alimentos procesados, consumo adecuado y equilibrado en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Comparamos un alimento natural y uno procesado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el consumo adecuado de alimentos procesados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Clasificamos alimentos en naturales y procesados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué alimento comeremos menos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Elige con cuidado sus alimentos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Diferencia alimentos naturales y procesados.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica alimentos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Cuidado y protección del agua de los ríos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos fotografías de ríos y lagos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el cuidado del agua dulce.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel para proteger los ríos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos para cuidar el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el agua de ríos y lagos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia del agua dulce.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de protección.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Alimentos naturales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Conversamos sobre lo que desayunamos y probamos alimentos naturales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los alimentos naturales que comemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un desayuno saludable con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué alimento natural comimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Consume alimentos naturales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce alimentos naturales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un desayuno saludable con dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Las verduras en mi comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Recordamos la historia de «Los alimentos mágicos».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Respondemos preguntas sobre las verduras de nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un huerto pequeño en una maceta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué verdura comeremos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Consume verduras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce verduras de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Siembra verduras en una maceta.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Consumo alimentos procesados con mucho cuidado'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Comparamos alimentos procesados con naturales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre el derecho a alimentarnos y el consumo adecuado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de alimentos que debemos comer poco.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué alimento comeremos menos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Consume alimentos procesados con moderación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el consumo adecuado de alimentos procesados.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de alimentación.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Mis derechos y deberes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a elegir alimentos saludables.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre el derecho a una alimentación saludable.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de derechos y deberes de alimentación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué derecho tenemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cumple sus deberes.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce su derecho a una buena alimentación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de derechos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Características de los espacios urbanos y rurales y el cuidado del medio ambiente'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de la ciudad y del campo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las características de los espacios urbanos y rurales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un mural de la ciudad y el campo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos dónde vivimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el medio ambiente.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Diferencia espacios urbanos y rurales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un mural comparativo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Contaminación de los espacios urbanos, rurales y sus efectos (acústicos, industriales y otros)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de espacios contaminados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la contaminación y sus efectos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel contra la contaminación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos para no contaminar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce tipos de contaminación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel contra la contaminación.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Destino de las aguas residuales y residuos generados en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos a dónde va el agua del lavamanos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el destino de las aguas residuales y los residuos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un dibujo del recorrido del agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidamos el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el agua que usa en casa.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el destino de las aguas residuales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa el recorrido del agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Cuidamos los equipos y elementos del baño'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Recordamos la historia de Omar y su hermanita.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo cuidar los equipos del baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de cuidado del baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidamos el baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida los equipos del baño.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el cuidado de los equipos del baño.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de cuidado del baño.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'El viaje del agua limpia y el agua residual'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos cómo usamos el agua en la cocina y el baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el viaje del agua limpia y del agua usada.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un dibujo del viaje del agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo usamos el agua en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el agua limpia que usa.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Diferencia agua limpia y residual.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa el viaje del agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Clasificación de residuos sólidos y su disposición adecuada'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a separar residuos sólidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la clasificación de residuos y su disposición.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos contenedores para el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo separamos los residuos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Deposita los residuos en su lugar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la clasificación de residuos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica residuos sólidos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Elementos de la naturaleza: agua, aire, tierra y fuego como parte de los sistemas de vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos con agua, tierra, aire y el sol.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los cuatro elementos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos tarjetas de los elementos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos por qué son importantes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora los elementos de la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los cuatro elementos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora tarjetas de los elementos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Uso adecuado de los artefactos sanitarios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos el uso correcto del lavamanos y el inodoro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el uso adecuado de los artefactos sanitarios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de buen uso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo usamos el baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Usa adecuadamente los artefactos sanitarios.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el uso de los artefactos sanitarios.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de buen uso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Contaminación de los espacios urbanos y rurales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de acciones que contaminan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre qué acciones contaminan y cómo evitarlas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de cuidado del entorno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos para no contaminar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce acciones que contaminan.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de cuidado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Manejo adecuado de residuos sólidos en mi comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a recoger y separar los residuos del patio en bolsas de colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la responsabilidad de todos en el manejo de residuos en la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un juguete o un macetero con residuos reutilizados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué residuo reutilizamos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Asume responsabilidad en el manejo de residuos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el manejo adecuado de residuos sólidos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Reutiliza residuos para crear un objeto útil.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Ciclo del agua, sus estados y purificación. (Método Sódis, entre otros)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Ponemos agua en una botella al sol como en el método SODIS y observamos hielo derretirse.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el ciclo del agua, sus estados y cómo purificarla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un dibujo del ciclo del agua con algodón y papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo tomamos agua segura en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el agua que consume.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el ciclo del agua, sus estados y su purificación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa el ciclo del agua con materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Cosecha de agua de lluvias, sus beneficios en los sistemas de vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Colocamos recipientes para recoger agua de lluvia en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los beneficios de cosechar agua de lluvia para plantas y animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Usamos el agua recogida para regar el huerto escolar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos para qué más sirve el agua de lluvia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora el agua de lluvia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los beneficios de cosechar agua de lluvia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Usa agua de lluvia para regar plantas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Cuidado y uso eficiente del agua, prevención y atención de desastres en la escuela y la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos un simulacro y cerramos bien los grifos de la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo usar bien el agua y qué hacer ante un desastre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de cuidado del agua y de prevención.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos en una emergencia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Actúa con responsabilidad ante el agua y las emergencias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el uso eficiente del agua y la prevención de desastres.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de prevención.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'El ciclo del agua'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos cómo el agua caliente se evapora y se forman gotitas en una tapa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la evaporación, la condensación y la precipitación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una rueda del ciclo del agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo llega la lluvia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Muestra curiosidad por la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce las etapas del ciclo del agua.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una rueda del ciclo del agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Conocemos los estados del agua'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Experimentamos con hielo, agua y vapor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los estados sólido, líquido y gaseoso del agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Clasificamos imágenes según el estado del agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos dónde vemos hielo en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Muestra interés al experimentar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los tres estados del agua.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica imágenes por el estado del agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Bioindicadores de fenómenos naturales y atención de desastres'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos señales de la naturaleza como las hormigas o el canto de aves antes de la lluvia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los bioindicadores que usan los abuelos para anunciar el tiempo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un calendario con señales de la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué señal conocemos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora los saberes de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce bioindicadores de fenómenos naturales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Registra señales de la naturaleza.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Uso eficiente y cuidado del agua potable en la vida cotidiana'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos cerrar el grifo al lavarnos y al cepillarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el uso eficiente del agua potable.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un compromiso de ahorro de agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo ahorramos agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Usa el agua con responsabilidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce formas de cuidar el agua potable.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un compromiso de ahorro de agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Almacenar agua de lluvia aumenta su disponibilidad para diversos usos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Recogemos agua de lluvia y la guardamos en un recipiente tapado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo almacenar agua para distintos usos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un tanque de agua de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos para qué usamos el agua guardada.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora el almacenamiento del agua.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia de almacenar agua de lluvia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un tanque de agua de juguete.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Cuidar el agua es trabajo de todas y de todos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Recorremos la escuela para ver por dónde llega el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Dialogamos sobre cómo llega el agua a la casa y por qué todos la cuidamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un dibujo del recorrido del agua hasta la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidamos el agua en familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida el agua junto a su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce cómo llega el agua a su casa.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa el recorrido del agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Los bioindicadores'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de animales y plantas que anuncian el tiempo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Escuchamos la explicación sobre los bioindicadores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos tarjetas de bioindicadores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué bioindicador conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora los saberes ancestrales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce bioindicadores.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora tarjetas de bioindicadores.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Fenómenos naturales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a imitar la lluvia, el viento y el granizo con el cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los fenómenos naturales de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un móvil de fenómenos naturales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué fenómeno vimos esta semana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Muestra curiosidad por los fenómenos naturales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce fenómenos naturales de Bolivia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un móvil de fenómenos naturales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Atención a los desastres'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Practicamos un simulacro de evacuación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre qué desastres hay y a quiénes afectan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos la mochila de emergencia del curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos ante un desastre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Actúa con calma en emergencias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce desastres y sus efectos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Participa en un simulacro.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Ciclo vital de las personas, animales y plantas; nacen, crecen se reproducen y mueren'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos fotografías de personas, animales y plantas en distintas etapas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el ciclo vital: nacer, crecer, reproducirse y morir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Ordenamos imágenes del ciclo vital de un ser vivo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos en qué etapa estamos nosotros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Respeta a todos los seres vivos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el ciclo vital de los seres vivos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Ordena imágenes del ciclo vital.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'El ciclo vital de los seres vivos, características de los animales según su hábitat y según su contexto…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a llevar animales de juguete a su hábitat.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el ciclo vital y el hábitat de los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una maqueta de hábitats.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué animal vive cerca de casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Respeta el hábitat de los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el ciclo vital y el hábitat de los animales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una maqueta de hábitats.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Mitigación del cambio climático a través de la forestación y reforestación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Plantamos un arbolito y lo regamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo los árboles ayudan a frenar el cambio climático.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de forestación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidaremos el árbol.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida los árboles.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la forestación como forma de cuidar el clima.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Participa en una forestación.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Sistemas del cuerpo humano (respiratorio, circulatorio, digestivo y óseo)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a respirar, sentir el corazón y tocar los huesos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los sistemas respiratorio, circulatorio, digestivo y óseo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una silueta con los sistemas del cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué sistema descubrimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los sistemas del cuerpo humano.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una silueta con los sistemas del cuerpo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'El ciclo de vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de un bebé, un niño, un adulto y un abuelo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre qué pasa con las personas al crecer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Ordenamos las etapas de la vida.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo éramos de bebés.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora a las personas en todas sus etapas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el ciclo de vida.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Ordena las etapas de la vida.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'El ciclo de vida de las plantas y animales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos una semilla, una planta y un pollito.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el ciclo de vida de plantas y animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una secuencia del ciclo de vida.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué animal vimos crecer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida a plantas y animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el ciclo de vida de plantas y animales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una secuencia del ciclo de vida.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Mi planta ya creció'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos la planta que sembramos y medimos cuánto creció.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Recordamos el ciclo vital de las plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Registramos con dibujos cómo creció nuestra planta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo cuidamos nuestra planta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su planta con responsabilidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el ciclo vital de las plantas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Registra el crecimiento de una planta.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'La planta, sus partes y cuidados para su crecimiento'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos una planta y señalamos raíz, tallo, hojas y flor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las partes de la planta y sus cuidados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una planta con partes recortadas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué necesita una planta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida las plantas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce las partes de la planta.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una planta con sus partes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Plantas de nuestro contexto: alimenticias, medicinales, ornamentales, industriales y sus beneficios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Olemos y tocamos plantas alimenticias, medicinales y ornamentales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los beneficios de las plantas de nuestro contexto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Clasificamos plantas según su uso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué planta tenemos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora las plantas de su contexto.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Clasifica plantas por su utilidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica plantas según su uso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Plantas terrestres, acuáticas y aéreas y sus beneficios en los sistemas de vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos plantas de tierra, de agua y colgantes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las plantas terrestres, acuáticas y aéreas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un mural de plantas por su lugar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué planta vimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida las plantas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce plantas terrestres, acuáticas y aéreas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un mural de plantas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Plantas de nuestro contexto'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Recorremos el barrio y contamos los tipos de plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las plantas que hay en nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un herbario sencillo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cuántas plantas encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora las plantas de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce plantas de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un herbario sencillo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Plantas terrestres, aéreas y acuáticas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos nuestro entorno y buscamos plantas en el suelo, el agua y los árboles.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las plantas terrestres, aéreas y acuáticas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Clasificamos imágenes de plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué planta nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida las plantas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Diferencia plantas terrestres, aéreas y acuáticas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica plantas por su lugar.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Ahorro de energía eléctrica en la vivienda y la escuela'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a apagar las luces del aula cuando salimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el ahorro de energía en la casa y la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de «Apaga la luz».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo ahorramos energía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Ahorra energía eléctrica.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce formas de ahorrar energía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de ahorro.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Animales según su hábitat (terrestres, aéreos, acuáticos) y según su desplazamiento (camina, repta, salta'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Imitamos animales que caminan, reptan, saltan, vuelan y nadan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los animales según su hábitat y su forma de moverse.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Clasificamos animales en terrestres, aéreos y acuáticos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué animal imitamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Respeta a los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Clasifica animales por su hábitat y desplazamiento.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Clasifica animales por su hábitat.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Cuidado, protección y defensa de la Madre Tierra y los sistemas de vida'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a ser guardianes de la Madre Tierra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo defender la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un compromiso de cuidado de la Madre Tierra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué haremos para cuidarla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Defiende la Madre Tierra.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce acciones de cuidado de la Madre Tierra.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un compromiso de cuidado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Donde viven los animales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Mencionamos animales del barrio y decimos dónde viven.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los lugares donde viven los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una maqueta de los hogares de los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué animal vive cerca.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Respeta el hogar de los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce dónde viven los animales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una maqueta de hábitats.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Animales de nuestra región'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Imitamos los movimientos del mono, el conejo y la mariposa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los animales de nuestra región.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una máscara de un animal de la región.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué animal nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora la fauna de su región.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce animales de su región.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora una máscara de un animal.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Los animales nos proporcionan alimento'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos leche, huevo y queso y decimos de qué animal vienen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre los alimentos que nos dan los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Relacionamos alimentos con los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué alimento de origen animal comimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora a los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce alimentos que nos dan los animales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Relaciona alimentos con animales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Abonos orgánicos sus características, beneficios y elaboración'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Preparamos abono con cáscaras de frutas y hojas secas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las características y beneficios del abono orgánico.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos una compostera en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué usamos para el abono.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora el abono orgánico.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce los beneficios del abono orgánico.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora abono orgánico.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Energías limpias que no contaminan: energía solar, energía eólica, y energía hidráulica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos con molinetes al viento y ruedas en el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre la energía solar, eólica e hidráulica.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un molinete o una rueda de agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué energía limpia conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora las energías limpias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce energías limpias.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un molinete.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'El sistema respiratorio'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Inflamos y desinflamos globos y sentimos nuestra respiración.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el sistema respiratorio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos unos pulmones con globos y una botella.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo respiramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su sistema respiratorio.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el sistema respiratorio.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un modelo de pulmones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'El esqueleto sostiene mi cuerpo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Tocamos nuestros huesos de brazos, piernas y cabeza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre cómo el esqueleto sostiene nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un esqueleto con hisopos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué hueso encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia del sistema óseo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un esqueleto con hisopos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'El sistema circulatorio'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Sentimos los latidos del corazón antes y después de correr.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el sistema circulatorio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un corazón de papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo late el corazón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su sistema circulatorio.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el sistema circulatorio.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un corazón de papel.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'El sistema digestivo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Comemos un alimento y explicamos por dónde viaja.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las partes del sistema digestivo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un dibujo del viaje del alimento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué alimento comimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Cuida su sistema digestivo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el sistema digestivo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa el recorrido del alimento.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Plantemos árboles'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Plantamos árboles con la familia o el curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre quiénes son responsables de forestar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de forestación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué árbol plantamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Participa en la forestación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce la importancia de plantar árboles.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Planta un árbol.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Abono orgánico'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Preparamos abono orgánico con restos de cocina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos qué es el abono orgánico y cómo se elabora.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos abono en una caja.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos para qué sirve el abono.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora el abono orgánico.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce cómo se elabora el abono orgánico.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora abono orgánico.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Las fuentes de energía eléctrica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Observamos imágenes de paneles solares y molinos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre las fuentes de energía que no contaminan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un dibujo de fuentes de energía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos qué fuente de energía conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Valora las energías limpias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce fuentes de energía eléctrica.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Representa fuentes de energía.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Vida Tierra Territorio' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Ahorro y cuidado de la energía eléctrica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'Práctica', 'Jugamos a apagar aparatos que no usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Teoría', 'Conversamos sobre el ahorro de energía eléctrica.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Producción', 'Elaboramos un cartel de ahorro de energía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'Valoración', 'Contamos cómo ahorramos energía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Vida Tierra Territorio', 'SER', 'Ahorra energía eléctrica.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'SABER', 'Reconoce el cuidado de la energía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Vida Tierra Territorio', 'HACER', 'Elabora un cartel de ahorro.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Espacialidad en relación con su cuerpo y objetos de su entorno'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a ponernos arriba, abajo, dentro, fuera, delante y detrás de una caja grande.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las posiciones en relación con nuestro cuerpo y los objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Ubicamos objetos según consignas en una lámina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos dónde quedó cada objeto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Colabora en los juegos de ubicación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones espaciales con su cuerpo y objetos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ubica objetos según consignas espaciales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Estimación y comparación de medidas de longitud, peso, volumen'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Comparamos objetos: cuál es más largo, más pesado o tiene más agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo estimar y comparar medidas en casa y la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Medimos objetos con pasos, manos y vasos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto fue más largo o pesado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés en la medición.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce medidas de longitud, peso y volumen.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Compara objetos por su medida.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Delante – detrás'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a ponernos delante y detrás de un compañero en una fila.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Observamos imágenes y conversamos quién está delante y quién detrás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Coloreamos la imagen que está delante y la que está detrás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos quién estaba delante de nosotros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Respeta su lugar en la fila.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce las nociones delante y detrás.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ubica objetos delante y detrás.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Arriba – abajo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a subir las manos arriba y bajarlas abajo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Observamos imágenes de objetos arriba y abajo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Encerramos en un círculo lo que está arriba y lo que está abajo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué estaba arriba.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa en los juegos de ubicación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce las nociones arriba y abajo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ubica objetos arriba y abajo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Dentro y fuera'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a entrar y salir de un aro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Observamos quiénes están dentro y fuera de la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Colocamos objetos dentro y fuera de una caja.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué quedó dentro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta de los juegos de ubicación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce las nociones dentro y fuera.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ubica objetos dentro y fuera.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Características de objetos y elementos del entorno según su tamaño, forma, color y textura'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a clasificar objetos por tamaño, forma, color y textura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las características de los objetos del entorno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un mural con objetos agrupados por color.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cómo agrupamos los objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con orden en la clasificación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce características de los objetos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica objetos según sus características.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Peso, longitud, volumen y temperatura en actividades cotidianas y productivas de las familias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a la tiendita pesando, midiendo y comparando productos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo la familia usa el peso, la longitud y la temperatura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Medimos con una balanza de juguete productos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué producto pesó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora las actividades productivas de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones de peso, longitud y temperatura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Compara el peso de productos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'La alegría de jugar entre compañeras y compañeros'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos con la pelota y decimos quién está cerca y quién lejos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Observamos imágenes de compañeros cerca y lejos de la pelota.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Colocamos objetos cerca y lejos de un punto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos quién estaba más lejos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta jugando con sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce las nociones cerca y lejos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ubica objetos cerca y lejos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Grande, mediano y pequeño'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Ordenamos objetos de grande a pequeño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Identificamos los tamaños grande, mediano y pequeño en imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos una familia de osos de tres tamaños.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto era el más grande.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés en la seriación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce los tamaños grande, mediano y pequeño.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena objetos por su tamaño.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Herramientas y materiales de trabajo utilizadas en las actividades productivas de las familias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos con herramientas de juguete como pala, martillo y escoba.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las herramientas que usan las familias en su trabajo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos herramientas con cartón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué herramienta usa nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora el trabajo de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce herramientas y materiales de trabajo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora herramientas con cartón.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Nociones de tiempo en actividades cotidianas relación de sucesos, antes -ahora-después, día y noche'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Ordenamos imágenes de lo que hacemos antes, ahora y después.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el día y la noche y el orden de nuestras actividades.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un reloj de actividades del día.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hicimos antes de venir a la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Organiza sus actividades en el tiempo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones de tiempo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena sucesos en el tiempo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Cuidamos nuestra alimentación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Visitamos el mercado o jugamos a la feria con alimentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los alimentos que venden y cuáles son saludables.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos una canasta de alimentos sanos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué compramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Elige alimentos saludables.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce alimentos del mercado.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora una canasta de alimentos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Buscamos las formas geométricas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Buscamos círculos, cuadrados y triángulos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Observamos imágenes con formas geométricas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un dibujo con figuras geométricas recortadas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué figura encontramos más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta buscando formas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el círculo, el cuadrado y el triángulo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Crea un dibujo con figuras geométricas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Encontramos las diferencias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Comparamos frutas y verduras por tamaño, color y forma.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las diferencias de los alimentos de la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Encontramos diferencias entre dos imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué diferencias encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Observa con atención.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce diferencias entre objetos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Encuentra diferencias entre imágenes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'El encantador color rojo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Buscamos objetos y alimentos rojos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Observamos de qué color son el tomate y otros alimentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Pintamos con rojo un dibujo de alimentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué alimento rojo comemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta explorando colores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el color rojo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Pinta con el color rojo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Descripción de diversos materiales, herramientas y uso adecuado en la vida cotidiana'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Exploramos materiales como papel, madera, plástico y tela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las herramientas y su uso adecuado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un objeto con materiales del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué material usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con cuidado los materiales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce materiales y herramientas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un objeto con materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Derecho a la alimentación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Probamos frutas de colores y decimos su color.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el derecho a la alimentación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un plato de frutas de colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué fruta comimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora su alimentación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el derecho a la alimentación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un plato de frutas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Descubrimos las texturas de los objetos en nuestro contexto'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Tocamos objetos lisos, ásperos, suaves y duros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Observamos y dialogamos sobre las texturas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un cuadro de texturas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué textura nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra curiosidad al explorar texturas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce texturas de objetos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un cuadro de texturas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'El color azul en la naturaleza'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Buscamos el color azul en el cielo, el agua y la ropa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el azul como color primario.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Pintamos con azul un paisaje.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos dónde vimos el azul.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta explorando colores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el color azul.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Pinta con el color azul.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Los colores primarios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a encontrar objetos rojos, amarillos y azules.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Recordamos los colores primarios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Identificamos y coloreamos imágenes con colores primarios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué color nos gusta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Disfruta de los colores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce los colores primarios.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Identifica los colores primarios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Cumplimos nuestros deberes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a cumplir deberes del aula por turnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Recordamos los deberes de la vida diaria.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el camino de cada niño hacia su deber.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué deber cumplimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Cumple sus deberes.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce sus deberes diarios.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Traza caminos en una lámina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Trabajadores de la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a adivinar trabajadores de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los trabajadores que existen en la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Dramatizamos oficios de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos en qué trabaja nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora a los trabajadores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce trabajadores de la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Dramatiza oficios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'El día y la noche en la naturaleza'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos imágenes del día y la noche.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo sabemos que es de día o de noche.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un dibujo del día y otro de la noche.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hacemos de noche.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Muestra interés por la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Diferencia el día de la noche.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Representa el día y la noche.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Antes-ahora-después'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Ordenamos imágenes de aseo antes de dormir y al despertar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre antes, ahora y después.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos una secuencia de tres imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hacemos antes de dormir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Organiza sus actividades.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce las nociones antes, ahora y después.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena sucesos en secuencia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Todas y todos atentos, para aprender'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Medimos, pesamos y sentimos si algo está frío o caliente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Dialogamos sobre la longitud, el peso y la temperatura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos objetos fríos y calientes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto estaba caliente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con atención.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce longitud, peso y temperatura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica objetos por su temperatura.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Aprendemos a medir'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Medimos la mesa con las manos y el aula con pasos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cómo podemos medir objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Registramos cuántas manos mide la mesa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué medimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés en medir.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce formas de medir.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Mide objetos con medidas no convencionales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Manejo adecuado de materiales y herramientas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Usamos tijeras de punta redonda y pegamento con cuidado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el manejo adecuado de herramientas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un trabajo usando herramientas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cómo usamos las herramientas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con cuidado las herramientas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el manejo adecuado de herramientas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Usa herramientas con cuidado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Manejamos adecuadamente las herramientas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos herramientas y decimos cuáles son peligrosas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre qué herramientas manejar con cuidado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos herramientas en peligrosas y seguras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué herramienta usamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Maneja con cuidado las herramientas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce herramientas peligrosas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica herramientas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Correspondencia, clasificación y seriaciones de objetos del contexto, según sus características de forma'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a emparejar, clasificar y ordenar objetos por forma.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la correspondencia, la clasificación y la seriación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un collar con una serie de formas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cómo ordenamos las formas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con orden.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce correspondencias y seriaciones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora una seriación.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Espacialidad en relación con sus experiencias vividas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a ponernos encima, debajo, entre objetos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las posiciones en nuestras experiencias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Ubicamos objetos según consignas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos dónde estuvimos en el juego.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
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
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Nociones de objeto, espacio, formas geométricas, conteo y desconteo en el entorno familiar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos y descontamos objetos de la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre formas, espacios y números en la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un dibujo con objetos contados.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuántos objetos hay.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés en el conteo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce nociones de conteo y desconteo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Cuenta y descuenta objetos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Seleccionamos los materiales de limpieza'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a limpiar con materiales de limpieza de juguete.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Dialogamos sobre qué materiales se necesitan para limpiar la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos materiales de limpieza a la izquierda y derecha.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué material usamos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Colabora en la limpieza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce materiales de limpieza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica materiales de limpieza.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Aprendemos el numeral 1'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos personas y objetos que hay de a uno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 1.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 1 con plastilina.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay uno en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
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
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Agrupación de elementos del entorno en situaciones de juego (mucho-poco, todos-algunos-ninguno)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos a agrupar mucho y poco, todos, algunos y ninguno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre cuándo hay mucho o poco.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Agrupamos objetos según consignas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué grupo tenía más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con orden.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce mucho, poco, todos, algunos y ninguno.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Agrupa objetos según cantidad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Diferencias y semejanzas de figuras geométricas en objetos del entorno'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Buscamos figuras geométricas en objetos del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre las diferencias y semejanzas de las figuras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos objetos por su figura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué figura vimos más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Observa con atención.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce diferencias y semejanzas de figuras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica objetos por su figura.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Nuestra bandera boliviana'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Observamos la bandera y decimos su forma.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la forma y el tamaño de la bandera.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos la bandera con papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué forma tiene la bandera.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Respeta la bandera.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la forma rectangular de la bandera.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora la bandera.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Productos naturales, tecnológicos y herramientas del contexto'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Exploramos productos naturales y objetos tecnológicos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre productos naturales y herramientas del contexto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos objetos naturales y tecnológicos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto tecnológico usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa con cuidado los objetos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Diferencia productos naturales y tecnológicos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica objetos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Sucesión de números en actividades de la vida cotidiana'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos escalones, pasos y objetos en orden.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre la sucesión de números.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Ordenamos tarjetas de números.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos hasta donde sabemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Participa con interés.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce la sucesión de números.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Ordena números.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Aprendemos el numeral 2'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Contamos objetos de a dos, como los zapatos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el numeral 2.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Trazamos el numeral 2 con lana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué hay de a dos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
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
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Algunas cosas son pesadas y otras livianas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Comparamos residuos pesados y livianos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre los residuos de la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Clasificamos objetos pesados y livianos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto pesó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Separa los residuos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Diferencia objetos pesados y livianos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Clasifica objetos por su peso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Acceso y uso responsable de objetos tecnológicos en los entornos digitales con supervisión de los adultos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Jugamos con una tableta o un celular de juguete con reglas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre el uso responsable de la tecnología con ayuda de adultos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un reloj de tiempo de pantalla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos cuánto tiempo usamos la tecnología.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Usa la tecnología con responsabilidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce el uso responsable de la tecnología.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un reloj de tiempo de pantalla.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Ciencia Tecnología y Producción' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Objetos naturales, tecnológicos y herramientas de uso cotidiano en prácticas productivas de la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', 'Exploramos objetos naturales y tecnológicos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', 'Conversamos sobre su uso en el trabajo de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', 'Elaboramos un mural de objetos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', 'Contamos qué objeto usa nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Ciencia Tecnología y Producción', 'SER', 'Valora los objetos de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'SABER', 'Reconoce objetos naturales y tecnológicos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Ciencia Tecnología y Producción', 'HACER', 'Elabora un mural de objetos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;

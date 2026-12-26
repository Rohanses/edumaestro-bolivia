-- Actividades propias por MÓDULO de BTH (generado por scripts/bth-modulos/generar.py).
-- Cada momento lleva «{tema}»: el PDC pone ahí el tema de la semana.
-- Idempotente: sólo inserta en módulos que aún no tienen momentos propios.
-- Revertir: DELETE de cat_momentos_formativos y cat_criterios_evaluacion WHERE notas = 'Ampliación 2026-12: actividades propias del módulo de BTH'.

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Conversamos con egresados o maestros de {carrera} sobre cómo eligieron su modalidad y qué les pidieron en {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Analizamos {tema}: requisitos, etapas y productos de cada modalidad de graduación del Bachillerato Técnico Humanístico','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Redactamos un borrador de perfil de grado de {carrera} con lo trabajado en {tema}: problema, objetivo y producto','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos qué modalidad se ajusta mejor a nuestros intereses y a las necesidades productivas de la comunidad','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Asume con responsabilidad la elección de su modalidad de graduación.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Describe las modalidades de graduación del BTH y sus requisitos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Elabora el borrador de su perfil de grado en la carrera.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'DEFENSA DE GRADO'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Ensayamos en parejas la presentación de nuestro trabajo de grado de {carrera}, cronometrando y anotando las preguntas que surgen sobre {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Revisamos {tema}: estructura de la defensa, tiempo, apoyos visuales y cómo responder al tribunal con argumentos técnicos','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Presentamos ante el curso la defensa de nuestro producto de grado, con su informe y sus evidencias de {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos la defensa con una rúbrica compartida y anotamos qué mejorar antes de presentarla al tribunal','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Demuestra seguridad y respeto al defender su trabajo ante otros.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica con fundamento técnico las decisiones de su trabajo de grado.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Defiende su producto de grado con claridad, evidencias y en el tiempo previsto.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Recorremos negocios de la zona ligados a {carrera} y anotamos qué necesidad cubren y qué podría mejorarse, pensando en {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: de la idea a la oportunidad, perfil del emprendedor y herramientas como el estudio de mercado y el modelo de negocio','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos en equipo la propuesta de un emprendimiento de {carrera} aplicando {tema}, con su modelo de negocio en una lámina','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos qué riesgos y qué beneficios tiene nuestro emprendimiento para nuestras familias y la comunidad','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Valora la iniciativa propia y el trabajo en equipo para emprender.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las etapas de un emprendimiento, desde la idea hasta el plan de negocio.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Elabora la propuesta de un emprendimiento de su carrera con su modelo de negocio.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'CREATIVIDAD, INNOVACIÓN Y EMPRENDEDURISMO'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Recorremos negocios de la zona ligados a {carrera} y anotamos qué necesidad cubren y qué podría mejorarse, pensando en {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: de la idea a la oportunidad, perfil del emprendedor y herramientas como el estudio de mercado y el modelo de negocio','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos en equipo la propuesta de un emprendimiento de {carrera} aplicando {tema}, con su modelo de negocio en una lámina','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos qué riesgos y qué beneficios tiene nuestro emprendimiento para nuestras familias y la comunidad','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Valora la iniciativa propia y el trabajo en equipo para emprender.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las etapas de un emprendimiento, desde la idea hasta el plan de negocio.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Elabora la propuesta de un emprendimiento de su carrera con su modelo de negocio.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PRIMEROS AUXILIOS'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Simulamos en el aula o el taller de {carrera} un accidente frecuente del oficio y practicamos la primera respuesta según {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: principios de actuación, signos vitales, botiquín y qué no hacer ante una emergencia','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Armamos un botiquín básico y una ficha de actuación ante emergencias para el taller, con lo aprendido en {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la importancia de actuar con calma y de prevenir accidentes en el trabajo y en la familia','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Actúa con responsabilidad y solidaridad ante una emergencia.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica los principios básicos de los primeros auxilios y los signos vitales.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Aplica técnicas básicas de primeros auxilios en situaciones simuladas.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'DERECHO LABORAL'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Entrevistamos a trabajadores de {carrera} de la zona sobre su contrato, horario y beneficios, y lo comparamos con {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Analizamos {tema}: derechos y obligaciones del trabajador y del empleador según la Ley General del Trabajo','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos una cartilla ilustrada sobre {tema} para orientar a jóvenes que empiezan a trabajar en {carrera}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre situaciones de abuso laboral y cómo defender nuestros derechos con respeto a la norma','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Valora el trabajo digno y el respeto a los derechos laborales.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Identifica derechos y obligaciones laborales de la Ley General del Trabajo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Elabora material de orientación sobre derechos laborales para su carrera.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Hacemos un recorrido por el taller de {carrera} y registramos el consumo de agua, energía y los residuos que genera, mirando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: qué pide la norma ISO 14001 y cómo se aplica al uso responsable de recursos y residuos','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Proponemos un plan sencillo de ahorro de agua y energía y de manejo de residuos para el taller, según {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre nuestro compromiso con la Madre Tierra en cada tarea del oficio','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Asume prácticas de cuidado ambiental en el taller y la comunidad.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Describe los requisitos básicos de un sistema de gestión ambiental ISO 14001.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Propone medidas de ahorro y manejo de residuos para su espacio de trabajo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'SEGURIDAD Y SALUD OCUPACIONAL'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Identificamos en el taller de {carrera} los riesgos de cada puesto y señalizamos las zonas, aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: normas de seguridad, ISO 45001, equipos de protección personal y bioseguridad','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un mapa de riesgos del taller y un reglamento de seguridad ilustrado basado en {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre por qué cuidar nuestra salud y la de nuestros compañeros es parte del trabajo bien hecho','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Cumple las normas de seguridad y cuida su integridad y la de los demás.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las normas de seguridad y el uso de los equipos de protección personal.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Elabora el mapa de riesgos y la señalización del taller.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Identificamos en el taller de {carrera} los riesgos de cada puesto y los residuos que se generan, aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: normas de seguridad, equipos de protección personal y cuidado del medioambiente en el oficio','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un mapa de riesgos y un plan de manejo de residuos del taller basado en {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre por qué cuidar nuestra salud y el ambiente es parte del trabajo bien hecho','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Cumple las normas de seguridad y cuida el medioambiente en el taller.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las normas de seguridad ocupacional y ambiental del oficio.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Elabora el mapa de riesgos y el plan de residuos del taller.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Recorremos el taller de {carrera} nombrando en inglés máquinas, herramientas y partes, con tarjetas de vocabulario de {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: vocabulario técnico, estructuras para describir funciones y leer instrucciones en inglés','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un glosario ilustrado bilingüe y la descripción en inglés de una máquina del taller usando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre cómo el inglés técnico nos ayuda a leer manuales y acceder a más información del oficio','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Muestra interés por comunicarse en otra lengua en contextos técnicos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Reconoce vocabulario y estructuras en inglés para describir máquinas y equipos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Describe en inglés una máquina o equipo de su especialidad.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INGLÉS TÉCNICO'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Leemos en inglés etiquetas, manuales o fichas de productos de {carrera} y subrayamos las palabras que se repiten, vinculadas a {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: vocabulario de la especialidad y estructuras gramaticales para comprender textos técnicos','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un glosario bilingüe y un texto breve en inglés sobre un proceso de la carrera aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre el valor del inglés técnico para nuestra formación y futuro laboral','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Muestra interés por comunicarse en otra lengua en contextos técnicos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Comprende vocabulario y estructuras en inglés propias de su especialidad.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Redacta textos breves en inglés sobre procesos de su carrera.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INGLÉS COMERCIAL'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Dramatizamos en inglés una atención a clientes o una reunión de trabajo de {carrera} usando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: vocabulario de empresas, reuniones y marketing, y verbos y expresiones frecuentes','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un diálogo comercial y una presentación breve en inglés de un producto de la carrera con {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre cómo el inglés abre oportunidades de comercio para los emprendimientos de la comunidad','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Muestra seguridad y respeto al comunicarse en inglés.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Reconoce vocabulario y expresiones del inglés comercial.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Presenta en inglés un producto o servicio en una situación comercial simulada.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PROYECTO TRIMESTRAL'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Identificamos en la comunidad una necesidad que {carrera} puede atender y planificamos el proyecto del trimestre a partir de {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Revisamos {tema}: etapas del proyecto, objetivos, cronograma, recursos y cómo registrar el avance','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Ejecutamos el proyecto trimestral y registramos su avance con fotos, mediciones y una bitácora de {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos en equipo el resultado del proyecto, lo que aprendimos y su aporte a la comunidad','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Trabaja en equipo con responsabilidad y compromiso con la comunidad.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las etapas de un proyecto técnico productivo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Ejecuta el proyecto trimestral y presenta sus resultados.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'NORMATIVAS DE REGULACIÓN Y CONTROL DE LA CONTAMINACIÓN ACÚSTICA'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Medimos con una aplicación de celular el ruido en el taller de {carrera} y en la calle, y lo comparamos con lo que dice {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: límites permitidos de ruido, efectos en la salud y medidas de control','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un mapa de ruido del entorno y propuestas para reducirlo, según {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre cómo el ruido afecta nuestra salud y la convivencia en la comunidad','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Respeta la convivencia evitando ruidos que dañan a otros.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la normativa sobre contaminación acústica y sus efectos en la salud.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Mide niveles de ruido y propone medidas de control.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'OFIMÁTICA APLICADA'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Revisamos en la computadora documentos reales de {carrera} —informes, cotizaciones, inventarios— y vemos cómo se hacen con {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: procesador de textos, hoja de cálculo y presentaciones aplicados a la carrera','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un documento, una planilla y una presentación de un trabajo de la carrera aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre el uso responsable de la tecnología y el cuidado de la información','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Usa la tecnología con responsabilidad y orden.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Reconoce las herramientas de ofimática útiles para su especialidad.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Elabora documentos, planillas y presentaciones de su carrera.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'MATEMÁTICA APLICADA'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Medimos y calculamos en el taller de {carrera} cantidades reales —materiales, costos, tiempos— vinculadas a {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: operaciones, unidades de medida y fórmulas que usa el oficio','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Resolvemos una guía de problemas del taller y elaboramos un formulario de cálculos de la carrera con {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la importancia de calcular bien para no desperdiciar material ni dinero','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Valora la precisión y el orden en el trabajo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Aplica operaciones y unidades de medida al cálculo técnico de su especialidad.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Resuelve problemas reales del taller con cálculos matemáticos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'TALLER DE MODALIDAD DE GRADUACIÓN'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Revisamos en grupos el avance de nuestro trabajo de grado de {carrera} y anotamos lo que falta según {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: estructura del informe, cronograma y cómo documentar el producto de grado','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Avanzamos el informe y el producto de grado con lo trabajado en {tema}, y lo presentamos al maestro para su revisión','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos nuestro avance con una lista de cotejo y fijamos metas para la siguiente semana','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Asume con responsabilidad el avance de su trabajo de grado.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la estructura y los requisitos del trabajo de grado.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Avanza su informe y producto de grado según el cronograma.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '4°' AND trimestre = 2
     AND titulo = 'NORMAS APA Y VANCOUVER' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Revisamos informes y trabajos reales de la carrera y marcamos cómo citan sus fuentes, fijándonos en {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: cómo citar libros, páginas web y revistas según las normas APA y Vancouver','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Corregimos la bibliografía de un trabajo propio aplicando {tema} y la presentamos en limpio','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre la honestidad intelectual y el respeto al trabajo de otros autores','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Respeta la autoría de las ideas ajenas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica las reglas de citación de las normas APA y Vancouver.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Cita y referencia fuentes en sus trabajos según la norma.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '4°' AND trimestre = 2
     AND titulo = 'ESTADÍSTICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Aplicamos una encuesta breve a negocios del barrio y organizamos las respuestas pensando en {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: población, muestra, tipos de datos y su organización en tablas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Elaboramos tablas y gráficos con los datos de la encuesta y una conclusión para los negocios, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre cómo los datos ayudan a tomar mejores decisiones en una empresa','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Valora la información veraz para tomar decisiones.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Organiza datos cualitativos y cuantitativos en tablas y gráficos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Interpreta los resultados de una encuesta aplicada a negocios locales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '4°' AND trimestre = 3
     AND titulo = 'FUNDAMENTOS DE LA ADMINISTRACIÓN I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Visitamos una empresa o tienda de la zona y observamos cómo se organiza el trabajo, relacionándolo con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: qué es administrar, la evolución de la teoría administrativa y la empresa como organización','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Elaboramos el organigrama y la descripción de la cultura organizacional de la empresa visitada, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre el papel de la buena administración en el bienestar de los trabajadores','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Valora el trabajo organizado y cooperativo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica los fundamentos y la evolución de la administración.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Describe la organización de una empresa local con su organigrama.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '4°' AND trimestre = 3
     AND titulo = 'CONTABILIDAD GENERAL PARA ADMINISTRADORES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Simulamos la creación de una pequeña empresa del curso y registramos su capital inicial, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: constitución de empresas, plan de cuentas, ecuación contable y balance de apertura','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Registramos en el libro diario las primeras operaciones de la empresa simulada según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre la transparencia y la honestidad en el manejo de las cuentas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Actúa con honestidad en el registro de operaciones.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica la ecuación contable y el plan de cuentas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Registra operaciones y elabora el balance de apertura.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '5°' AND trimestre = 1
     AND titulo = 'FUNDAMENTOS DE LA ADMINISTRACIÓN II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Analizamos un caso real de una empresa boliviana y ubicamos las etapas del proceso administrativo, mirando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: planeación, organización, dirección y control dentro del proceso administrativo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Diseñamos el plan de una actividad del colegio aplicando las cuatro etapas del proceso administrativo y {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre el liderazgo responsable y la toma de decisiones en equipo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Ejerce un liderazgo responsable y participativo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica las etapas del proceso administrativo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Planifica una actividad aplicando el proceso administrativo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '5°' AND trimestre = 1
     AND titulo = 'CONTABILIDAD GENERAL PARA ADMINISTRADORES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Continuamos la contabilidad de la empresa simulada pasando las operaciones al mayor, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: libro mayor, balance de comprobación, hoja de trabajo, ajustes y estados financieros','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Elaboramos el balance de comprobación y los estados financieros de la empresa simulada con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre la importancia de la información contable veraz para la empresa y el Estado','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Actúa con honestidad y precisión en la información contable.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica el libro mayor, el balance de comprobación y los estados financieros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Elabora estados financieros básicos de una empresa simulada.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '5°' AND trimestre = 1
     AND titulo = 'DERECHO LABORAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Analizamos casos de conflictos laborales reales y ubicamos qué norma se aplica, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: principios del derecho laboral, beneficios sociales y autoridades en materia laboral','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Calculamos los beneficios sociales de un trabajador en un caso simulado y elaboramos su liquidación, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre la justicia en las relaciones de trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Valora la justicia en las relaciones laborales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica los principios del derecho laboral y los beneficios sociales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Calcula beneficios sociales en casos simulados.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '5°' AND trimestre = 2
     AND titulo = 'DOCUMENTOS MERCANTILES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Reunimos facturas, recibos y vales de compras familiares y los clasificamos, observando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: pagaré, cheque, recibo, factura, vale, tarjetas de control y pólizas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Llenamos correctamente un juego de documentos mercantiles de una operación simulada con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre la responsabilidad de emitir y exigir documentos en toda compra y venta','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Actúa con responsabilidad en las operaciones comerciales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Identifica los documentos mercantiles y su uso.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Llena documentos mercantiles de operaciones simuladas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '5°' AND trimestre = 2
     AND titulo = 'TRIBUTARIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Revisamos facturas de compras de la familia y calculamos el impuesto que contienen, relacionándolo con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: impuestos vigentes, tipos de impuestos y el Código Tributario boliviano','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Llenamos los formularios 200, 400 y 500 de un caso simulado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre cómo los impuestos financian servicios para toda la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Valora el cumplimiento tributario como responsabilidad ciudadana.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica los impuestos vigentes y el Código Tributario.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Llena formularios tributarios en casos simulados.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MATEMÁTICA FINANCIERA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Calculamos precios, descuentos y repartos de ganancias de un negocio del curso a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: regla de tres, porcentaje, reparto proporcional, regla de compañía e interés simple','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Resolvemos una guía de problemas financieros de negocios locales aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre el uso responsable del dinero y del crédito','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Administra con responsabilidad los recursos económicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Aplica porcentajes, repartos e interés simple.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Resuelve problemas financieros de negocios locales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '5°' AND trimestre = 3
     AND titulo = 'DERECHO DE COMERCIO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Analizamos el caso de un comerciante de la zona y ubicamos sus obligaciones legales según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: el comerciante, los actos de comercio, los libros contables y el registro de comercio','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Elaboramos la ruta de trámites para registrar un negocio del curso, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre la importancia de un comercio formal y honesto','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Actúa con honestidad en la actividad comercial.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica los actos de comercio y las obligaciones del comerciante.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Describe los pasos para registrar un negocio.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '5°' AND trimestre = 3
     AND titulo = 'MICRO Y MACRO ECONOMÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Observamos los precios de productos en el mercado durante la semana y anotamos cómo cambian, pensando en {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: oferta, demanda, elasticidad y decisiones del consumidor','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Graficamos la oferta y la demanda de un producto local y explicamos sus cambios con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre cómo la economía afecta la vida de nuestras familias','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Valora el consumo responsable.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica la oferta, la demanda y la elasticidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Grafica e interpreta la oferta y la demanda de un producto local.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '6°' AND trimestre = 1
     AND titulo = 'MATEMÁTICA FINANCIERA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Comparamos préstamos y ahorros que ofrecen las entidades financieras de la zona según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: descuento comercial y racional, interés compuesto y anualidades','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Elaboramos una tabla comparativa de créditos y un plan de ahorro aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre el endeudamiento responsable de las familias','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Administra con responsabilidad el ahorro y el crédito.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Aplica el interés compuesto y las anualidades.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Compara opciones de crédito y ahorro con cálculos financieros.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '6°' AND trimestre = 2
     AND titulo = 'APLICACIÓN DEL REGISTRO Y APERTURA DE UNIDADES PRODUCTIVAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Averiguamos qué requisitos piden las instituciones para abrir un negocio en el municipio, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: formalización de emprendimientos, registros, licencias y trámites en línea','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Elaboramos la carpeta de formalización de un emprendimiento del curso con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre las ventajas de formalizar un emprendimiento','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Valora la formalidad en la actividad productiva.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica los pasos para formalizar una unidad productiva.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Elabora la carpeta de registro de un emprendimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Administración de Empresas' AND grado = '6°' AND trimestre = 3
     AND titulo = 'MARKETING DIGITAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'Práctica','Analizamos las redes sociales de negocios locales y anotamos qué publicaciones atraen más, mirando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Teoría','Estudiamos {tema}: herramientas del marketing digital para emprendimientos productivos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Producción','Diseñamos una campaña digital para un emprendimiento del curso aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'Valoración','Reflexionamos sobre el uso ético de las redes y la publicidad honesta','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Administración de Empresas',c,'SER','Usa las redes sociales con ética y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'SABER','Explica herramientas del marketing digital.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Administración de Empresas',c,'HACER','Diseña una campaña digital para un emprendimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '4°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A LA GESTIÓN AMBIENTAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Recorremos el barrio e identificamos problemas ambientales visibles, anotándolos según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: importancia y campos de intervención de la gestión ambiental','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos un diagnóstico ambiental del barrio con fotos y un mapa, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre nuestra relación con la naturaleza y la Madre Tierra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Asume compromiso con el cuidado del medioambiente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica la importancia y los campos de la gestión ambiental.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora un diagnóstico ambiental de su entorno.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ECOLOGÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Salimos a un espacio verde cercano y registramos factores bióticos y abióticos, observando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: ecología, bioindicadores y factores bióticos y abióticos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos una ficha ecológica del lugar visitado con lo trabajado en {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre el equilibrio de los ecosistemas de nuestra región','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Valora la biodiversidad de su región.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica los factores bióticos y abióticos y los bioindicadores.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Registra y describe un ecosistema local.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ÁREAS PROTEGIDAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Ubicamos en el mapa las áreas protegidas de Bolivia y de nuestro departamento, relacionándolas con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: tipos de áreas protegidas, parques nacionales y reservas de vida silvestre','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos una ficha informativa de un área protegida cercana aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre por qué proteger estos espacios para las futuras generaciones','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Valora el patrimonio natural del país.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica los tipos de áreas protegidas de Bolivia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora una ficha informativa de un área protegida.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '5°' AND trimestre = 1
     AND titulo = 'GESTIÓN DE LA CALIDAD DEL AIRE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Observamos fuentes de contaminación del aire en la zona y registramos su frecuencia, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: atmósfera, contaminantes, impactos y medidas de control','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Realizamos una práctica sencilla de calidad del aire y un informe con propuestas, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre cómo el aire contaminado afecta la salud de la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Asume prácticas que cuidan la calidad del aire.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica los contaminantes del aire y sus impactos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Realiza una práctica de medición y propone medidas de control.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '5°' AND trimestre = 1
     AND titulo = 'GESTIÓN DE LA CALIDAD DEL AGUA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Tomamos muestras de agua de distintas fuentes siguiendo un protocolo y las comparamos, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: agua potable y residual, contaminación, impactos y análisis de calidad','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos el informe del análisis de agua con conclusiones para la comunidad, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre el uso y cuidado del agua en nuestras familias','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Valora el agua como derecho y bien común.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica la contaminación del agua y los parámetros de calidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Analiza muestras de agua siguiendo un protocolo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '5°' AND trimestre = 2
     AND titulo = 'GESTIÓN DE CALIDAD DE LOS SUELOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Tomamos muestras de suelo de un huerto y de un terreno degradado y las comparamos, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: suelos, contaminación, impactos y protocolos de muestreo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos el informe de calidad de suelos con propuestas de tratamiento, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre el suelo como base de la vida y de la producción','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Valora el suelo como recurso para la vida.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica la contaminación del suelo y los protocolos de muestreo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Analiza muestras de suelo y propone tratamientos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ÁREAS PROTEGIDAS Y ECOTURISMO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Identificamos bioindicadores en un área natural del municipio y su potencial turístico, mirando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: tipificación de áreas protegidas, bioindicadores y ecoturismo responsable','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Diseñamos una ruta de ecoturismo responsable para el municipio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre el turismo que cuida la naturaleza y beneficia a la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Promueve un turismo respetuoso con la naturaleza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica bioindicadores y principios del ecoturismo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Diseña una ruta de ecoturismo para su municipio.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ELABORACIÓN DE PERFILES DE PROYECTOS AMBIENTALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Elegimos en equipo un problema ambiental del barrio para trabajarlo como proyecto, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: fundamentación, objetivos, metas, metodología, cronograma y recursos de un proyecto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Redactamos el perfil de proyecto ambiental del equipo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre el aporte de nuestro proyecto a la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Trabaja en equipo con compromiso comunitario.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica la estructura de un perfil de proyecto ambiental.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora el perfil de un proyecto ambiental.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '5°' AND trimestre = 3
     AND titulo = 'NORMATIVA AMBIENTAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Analizamos un caso ambiental de las noticias y buscamos qué norma se aplica, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: Constitución, Ley 1333, Ley de la Madre Tierra, Ley 755 y convenios internacionales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos una cartilla de normativa ambiental para la comunidad aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre nuestra responsabilidad ciudadana en el cumplimiento de la norma ambiental','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Respeta la normativa ambiental vigente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica las principales normas ambientales de Bolivia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora una cartilla de normativa ambiental.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '5°' AND trimestre = 3
     AND titulo = 'SIG I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Ubicamos con el celular puntos de interés ambiental del barrio y los registramos, como base de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: qué es un sistema de información geográfica y cómo representa factores ambientales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos un mapa temático sencillo del barrio con datos ambientales aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre cómo los mapas ayudan a tomar decisiones ambientales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Usa la tecnología al servicio de la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica qué es un SIG y sus usos ambientales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora un mapa temático ambiental sencillo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '6°' AND trimestre = 1
     AND titulo = 'SIG II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Recolectamos datos de campo de un problema ambiental del municipio para analizarlos con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: capas, análisis espacial y representación de factores ambientales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos un mapa de análisis ambiental del municipio con capas, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre el uso de la información geográfica para proteger el territorio','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Usa la información geográfica con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica el análisis espacial con capas en un SIG.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora un mapa de análisis ambiental con varias capas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '6°' AND trimestre = 1
     AND titulo = 'GESTIÓN INTEGRAL DE RESIDUOS SÓLIDOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Caracterizamos los residuos que genera el colegio durante un día, clasificándolos según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: clasificación de residuos, aprovechamiento y evaluación de impactos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Diseñamos un plan de gestión de residuos para el colegio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre nuestros hábitos de consumo y la basura que generamos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Asume hábitos de reducción, reúso y reciclaje.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica la clasificación y el manejo integral de residuos sólidos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Diseña un plan de gestión de residuos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '6°' AND trimestre = 2
     AND titulo = 'CAMBIO CLIMÁTICO GESTIÓN DE RIESGOS Y DESASTRES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Recogemos testimonios de familias sobre sequías, heladas o inundaciones recientes, relacionándolos con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: cambio climático, efecto invernadero, mitigación, resiliencia y gestión de riesgos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos un plan de contingencia ante un riesgo local aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre cómo prepararnos como comunidad ante el cambio climático','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Asume compromiso con la prevención de riesgos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica el cambio climático y la gestión de riesgos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora un plan de contingencia ante un riesgo local.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '6°' AND trimestre = 2
     AND titulo = 'PROBLEMÁTICAS AMBIENTALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Identificamos con la comunidad la problemática ambiental más urgente del municipio, mirando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: contaminación del agua y del aire, residuos y pérdida de bosques en el municipio','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos una propuesta de intervención ante una problemática ambiental aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre el papel de los jóvenes en la solución de los problemas ambientales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Participa activamente en la solución de problemas ambientales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica las principales problemáticas ambientales del municipio.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora una propuesta de intervención ambiental.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '6°' AND trimestre = 3
     AND titulo = 'ELABORACIÓN DE POA SECTORIAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Revisamos el POA de una institución o del municipio y ubicamos sus partes, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: planificación estratégica y estructura del POA sectorial','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos un POA ambiental sencillo para el colegio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre la planificación como herramienta para cumplir metas comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Valora la planificación participativa.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica la estructura de un POA sectorial.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora un POA ambiental sencillo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '6°' AND trimestre = 3
     AND titulo = 'SERVICIOS AMBIENTALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Simulamos una inspección ambiental a un negocio o taller de la zona con una lista de control de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: inspecciones y controles ambientales en aire, suelo y agua','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Elaboramos el informe de la inspección simulada con observaciones y recomendaciones, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre la ética y la responsabilidad del técnico ambiental','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Actúa con ética en el control ambiental.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica los procedimientos de inspección y control ambiental.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Elabora un informe de inspección ambiental.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gestión Ambiental' AND grado = '6°' AND trimestre = 3
     AND titulo = 'ECONOMÍA CIRCULAR Y EMPRENDIMIENTOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'Práctica','Identificamos en el barrio residuos que podrían convertirse en productos, pensando en {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Teoría','Estudiamos {tema}: economía circular, emprendimientos de triple impacto y modelo Canvas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Producción','Diseñamos el modelo Canvas de un emprendimiento circular aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'Valoración','Reflexionamos sobre cómo producir sin dañar el ambiente y generando ingresos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gestión Ambiental',c,'SER','Valora los emprendimientos que cuidan el ambiente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'SABER','Explica la economía circular y el modelo Canvas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gestión Ambiental',c,'HACER','Diseña un emprendimiento de economía circular.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

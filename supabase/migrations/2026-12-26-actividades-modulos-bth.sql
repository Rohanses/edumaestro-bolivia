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

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MAQUINARIA AGRÍCOLA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Organizamos el taller y reconocemos las herramientas y máquinas agrícolas de la unidad educativa, con la guía de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: evolución, clasificación y uso seguro de la maquinaria agrícola','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un inventario ilustrado de herramientas y máquinas con su uso y mantenimiento según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el uso responsable de la maquinaria para no dañar el suelo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Cuida las herramientas y el espacio de trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Clasifica la maquinaria agrícola según su función.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Elabora el inventario y la ficha de mantenimiento de herramientas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 2
     AND titulo = 'FISIOLOGÍA VEGETAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Realizamos experimentos sencillos de ósmosis y transpiración con plantas del huerto para observar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: difusión, ósmosis, absorción y conducción del agua y fotosíntesis','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Registramos en un informe con dibujos los resultados de los experimentos sobre {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre cómo el cuidado del agua influye en la vida de las plantas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora la vida de las plantas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica los procesos fisiológicos de las plantas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Realiza y registra experimentos de fisiología vegetal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN AL ESTUDIO DE SUELOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Abrimos un perfil de suelo en el terreno escolar y observamos sus horizontes, relacionándolo con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: edafología, factores de formación, perfil y componentes del suelo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos una maqueta o lámina del perfil del suelo observado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el suelo como ser vivo que debemos cuidar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora el suelo como base de la producción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica la formación y el perfil del suelo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Describe el perfil de un suelo local.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 2
     AND titulo = 'IMPLEMENTOS AGRÍCOLAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Observamos en una parcela cómo se usan y regulan los arados y las rastras, vinculándolo con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: clases de arados, rastras, subsoladores, niveladoras y su regulación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos fichas técnicas de los implementos con su uso adecuado según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la labranza que conserva el suelo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Cuida el suelo al usar implementos agrícolas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica las clases de implementos agrícolas y su regulación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Elabora fichas técnicas de implementos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A BOTÁNICA GENERAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Recolectamos plantas del entorno y las agrupamos por sus características, iniciando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: definición y divisiones de la botánica pura y aplicada','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Armamos un pequeño herbario escolar con fichas, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el valor de las plantas en la vida de la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora la diversidad vegetal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica las divisiones de la botánica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Elabora un herbario con fichas botánicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 2
     AND titulo = 'ORGANOLOGÍA VEGETAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Disecamos plantas completas y separamos raíz, tallo, hoja, flor y fruto para estudiar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: estructura del cormo, morfología y órganos reproductivos de las plantas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos láminas con los órganos vegetales rotulados según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre cómo cada órgano cumple una función para la vida','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora la vida de las plantas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Describe los órganos vegetales y sus funciones.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Elabora láminas de organografía vegetal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ASPECTOS BÁSICOS DEL FUNCIONAMIENTO DE LOS AGRO ECOSISTEMAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Recorremos una chacra y registramos los seres vivos que conviven en ella, mirando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: el agroecosistema, su biodiversidad y su evolución','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos el esquema del agroecosistema visitado con sus relaciones, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la biodiversidad como aliada de la producción','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora la biodiversidad en la producción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica el funcionamiento de un agroecosistema.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Representa las relaciones de un agroecosistema local.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 3
     AND titulo = 'PROPIEDADES FÍSICAS DEL SUELO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Determinamos la textura de muestras de suelo con la prueba del tacto y del frasco, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: textura, clases texturales, densidad y estructura del suelo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos el informe de laboratorio de textura de los suelos analizados con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre cómo conocer el suelo mejora la siembra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Trabaja con orden y precisión en el laboratorio.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica las propiedades físicas del suelo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Determina la textura de muestras de suelo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 3
     AND titulo = 'PROPIEDADES QUÍMICAS DEL SUELO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Medimos el pH de muestras de suelo con tiras o indicadores caseros, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: pH, conductividad, coloides y capacidad de intercambio del suelo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un cuadro comparativo de pH de los suelos y su recomendación de manejo según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el uso de abonos que no dañen el suelo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Cuida el equilibrio químico del suelo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica las propiedades químicas del suelo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Mide e interpreta el pH de muestras de suelo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 3
     AND titulo = 'BASES ECOLÓGICO PARA EL MANEJO SUSTENTABLES DE AGRO ECOSISTEMAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Identificamos plagas y malezas de la parcela y sus enemigos naturales, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: principios del manejo ecológico de plagas, malezas y enfermedades','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Preparamos un biopreparado o plan de control ecológico para la parcela aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre los daños de los agroquímicos en la salud y el ambiente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Asume prácticas de producción sin agroquímicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica los principios del manejo ecológico de plagas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Elabora un plan de control ecológico.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 3
     AND titulo = 'AGUA Y AIRE DEL SUELO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Medimos la infiltración del agua en distintos suelos con un cilindro sencillo, observando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: comportamiento y movimiento del agua y del aire en el suelo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un informe comparativo de infiltración con recomendaciones de riego según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el uso eficiente del agua en la agricultura','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Usa el agua con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica el movimiento del agua y el aire en el suelo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Mide la infiltración y propone un manejo del riego.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '4°' AND trimestre = 3
     AND titulo = 'BASES CONCEPTUALES DE LA AGROECOLOGÍA Y LA AGRICULTURA SUSTENTABLE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Comparamos una parcela convencional y una agroecológica de la zona, guiándonos por {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: agroecología, agricultura de altos insumos y sustentabilidad','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un cuadro comparativo de ambos modelos de producción con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el modelo de producción que conviene a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora la producción sustentable.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica los fundamentos de la agroecología.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Compara modelos de producción agrícola.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 1
     AND titulo = 'PRECIPITACIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Construimos un pluviómetro casero y registramos la lluvia durante la semana para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: clases y medida de la precipitación, isoyetas y régimen pluviométrico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un gráfico de precipitación con los datos registrados aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la importancia de la lluvia para el calendario agrícola','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora el saber local sobre el clima.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica las clases y la medida de la precipitación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Registra y grafica datos de precipitación.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 1
     AND titulo = 'BOTÁNICA SISTEMÁTICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Clasificamos muestras de plantas, hongos y algas del entorno según sus características para iniciar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: clasificaciones antiguas y modernas y los organismos inferiores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un cuadro de clasificación con ejemplos locales según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la diversidad de vida de nuestra región','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora la diversidad de los seres vivos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica los sistemas de clasificación botánica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Clasifica organismos del entorno.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 1
     AND titulo = 'CLASIFICACIÓN DE BOTÁNICA SISTEMÁTICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Comparamos semillas y hojas de monocotiledóneas y dicotiledóneas de cultivos locales, observando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: clases, órdenes y familias de monocotiledóneas y dicotiledóneas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un catálogo de cultivos locales por familia botánica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la riqueza de especies cultivadas en Bolivia','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora las especies nativas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Diferencia monocotiledóneas y dicotiledóneas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Elabora un catálogo de cultivos por familia.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 1
     AND titulo = 'INTRODUCCIÓN A LA AGRO CLIMATOLOGÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Observamos y anotamos el estado del tiempo cada día de la semana, como base de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: atmósfera, tiempo y clima y su aplicación a la agricultura','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un registro meteorológico semanal con conclusiones agrícolas según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre los indicadores naturales del clima que usan nuestros abuelos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora los saberes ancestrales sobre el clima.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Diferencia tiempo y clima y su relación con la agricultura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Registra datos meteorológicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 1
     AND titulo = 'TEMPERATURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Medimos la temperatura del aire y del suelo a distintas horas con termómetro, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: distribución y variación de la temperatura y su efecto en los cultivos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Graficamos las temperaturas registradas y su relación con los cultivos según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre cómo proteger los cultivos de los cambios de temperatura','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Cuida los cultivos ante el clima.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica la variación de la temperatura y su efecto en los cultivos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Mide y grafica la temperatura.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ELEMENTOS Y FACTORES DEL CLIMA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Armamos una pequeña estación meteorológica con veleta y medidor de humedad para estudiar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: radiación, viento, evaporación, presión, humedad y heladas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un informe del clima local con medidas de protección ante heladas según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre las prácticas ancestrales contra las heladas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora las prácticas locales frente al clima.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica los elementos y factores del clima.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Registra elementos del clima y propone medidas de protección.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ABONOS ORGÁNICOS EN LA PRODUCCIÓN AGROECOLÓGICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Preparamos compost o bocashi con residuos del colegio y de la casa, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: tipos de abonos orgánicos, su importancia y su preparación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos una ficha técnica del abono preparado con su registro de temperatura según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el aprovechamiento de los residuos orgánicos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Asume el aprovechamiento de residuos orgánicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica los tipos de abonos orgánicos y su elaboración.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Prepara un abono orgánico siguiendo un procedimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 2
     AND titulo = 'BASES CONCEPTUALES DE LA AGROECOLOGÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Entrevistamos a un productor agroecológico de la zona sobre sus prácticas, relacionándolas con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: desarrollo de la agroecología, sustentabilidad y agricultura de altos insumos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un mural sobre los principios agroecológicos aplicados en la comunidad con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la soberanía alimentaria de nuestras familias','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora la soberanía alimentaria.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica los principios de la agroecología.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Presenta prácticas agroecológicas de su comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ECOLOGÍA DE CULTIVOS AGRÍCOLAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Observamos y registramos las fases fenológicas de un cultivo del huerto, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: fases fenológicas, observaciones e índices bioclimáticos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos la ficha fenológica del cultivo observado con sus registros según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la paciencia y la observación en el trabajo agrícola','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Muestra constancia en la observación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica las fases fenológicas de los cultivos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Registra las fases fenológicas de un cultivo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '5°' AND trimestre = 3
     AND titulo = 'INFRAESTRUCTURA AGROECOLÓGICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Visitamos depósitos y silos de la comunidad y vemos cómo conservan la cosecha, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: depósitos, silos y almacenes agroecológicos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Diseñamos en maqueta una infraestructura de almacenamiento para la cosecha escolar con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre cómo evitar la pérdida de alimentos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Cuida los alimentos y evita su desperdicio.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica los tipos de infraestructura agroecológica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Diseña una infraestructura de almacenamiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 1
     AND titulo = 'HORTICULTURA GENERAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Preparamos almácigos y trasplantamos hortalizas en el huerto escolar, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: multiplicación, implantación y labores culturales de las hortalizas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos el calendario hortícola del huerto escolar aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el consumo de hortalizas sanas en la familia','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora la alimentación saludable.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica la multiplicación y las labores de las hortalizas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Implanta y maneja cultivos hortícolas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 1
     AND titulo = 'FLORICULTURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Cultivamos flores de corte en macetas o canteros del colegio, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: tipos de flores, flores de corte y diseño de parques y jardines','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Diseñamos un jardín para el colegio con las especies estudiadas según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el valor estético y económico de las flores','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora el cuidado de los espacios verdes.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica el cultivo de flores de corte.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Diseña un jardín con especies florales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 1
     AND titulo = 'LA FRUTICULTURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Recorremos huertos frutales de la zona y registramos especies y cuidados, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: importancia económica y alimentaria de la fruticultura','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un mapa de frutales de la comunidad aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el potencial frutícola de nuestra región','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora la producción frutícola local.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica la importancia de la fruticultura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Elabora un mapa de frutales locales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 1
     AND titulo = 'CULTIVO DE CÍTRICOS (LIMA, LIMÓN, NARANJA Y MANDARINA)' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Seleccionamos semillas y preparamos porta injertos de cítricos en el vivero, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: selección de semillas, porta injertos, clima, suelo y prácticas culturales de los cítricos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos la ficha técnica del cultivo de un cítrico aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el cuidado paciente que requieren los frutales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Muestra constancia en el cuidado de los frutales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica el manejo del cultivo de cítricos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Prepara porta injertos y elabora fichas técnicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 2
     AND titulo = 'EL CULTIVO DE LAS DIVERSAS FRUTAS DEL CONTEXTO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Practicamos injertos en plantas del vivero escolar, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: características botánicas, variedades, injertación y cuidado de frutales locales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un registro de los injertos realizados y su prendimiento según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la recuperación de variedades frutales nativas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora las variedades frutales nativas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica las técnicas de injertación de frutales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Realiza injertos y registra su avance.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 2
     AND titulo = 'DASONOMÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Visitamos un bosque o plantación cercana y observamos su estructura, guiados por {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: dasonomía, silvicultura, densidad y características del bosque','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos una ficha descriptiva del bosque visitado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la deforestación y su impacto en la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Asume el cuidado de los bosques.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica la dasonomía y la silvicultura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Describe la estructura de un bosque local.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 3
     AND titulo = 'DASOMETRÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Medimos altura y diámetro de árboles del colegio con instrumentos sencillos, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: medición de árboles y cálculo de volumen de madera','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos una planilla con las medidas y el volumen calculado de los árboles aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre el aprovechamiento forestal sostenible','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora el aprovechamiento sostenible del bosque.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica la medición forestal y el cálculo de volumen.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Mide árboles y calcula su volumen.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 3
     AND titulo = 'VIVERO FORESTAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Preparamos bolsas y sustrato y sembramos especies forestales en el vivero escolar, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: factores, instalaciones y manejo de un vivero forestal','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos el plan de manejo del vivero con su calendario de riego según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la reforestación como compromiso con la Madre Tierra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Asume compromiso con la reforestación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica la instalación y el manejo de un vivero forestal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Produce plantines forestales en vivero.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 3
     AND titulo = 'AGROFORESTERÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Identificamos en la comunidad parcelas donde conviven árboles, cultivos y animales, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: sistemas agrosilvícola, silvopastoril y agrosilvopastoril','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Diseñamos un sistema agroforestal para una parcela local aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre la producción integrada que cuida el suelo y el agua','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Valora los sistemas productivos integrados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica los sistemas agroforestales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Diseña un sistema agroforestal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agroecología' AND grado = '6°' AND trimestre = 3
     AND titulo = 'GESTIÓN AMBIENTAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agroecología',c,'Práctica','Identificamos los impactos ambientales de la producción agrícola de la zona, mirando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Teoría','Estudiamos {tema}: ecología, administración ambiental y desarrollo sostenible','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Producción','Elaboramos un plan de gestión ambiental para la unidad productiva escolar con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'Valoración','Reflexionamos sobre producir sin dañar la Madre Tierra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agroecología',c,'SER','Asume prácticas de producción sostenible.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'SABER','Explica la gestión ambiental y el desarrollo sostenible.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agroecología',c,'HACER','Elabora un plan de gestión ambiental.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '4°' AND trimestre = 1
     AND titulo = 'SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Recorremos la unidad productiva identificando riesgos y el estado del ecosistema, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: ecosistema regional, conservación, mitigación y normas de seguridad en el trabajo agropecuario','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos un mapa de riesgos y de cuidados ambientales de la unidad productiva con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre trabajar seguros y en armonía con la naturaleza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Cumple normas de seguridad y cuida el ambiente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica los riesgos del trabajo agropecuario y su prevención.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Elabora el mapa de riesgos de la unidad productiva.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '4°' AND trimestre = 1
     AND titulo = 'BOTÁNICA Y FISIOLOGÍA VEGETAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Observamos células vegetales al microscopio o con lupa y dibujamos sus partes, para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: célula y tejido vegetal, morfología y funciones de la planta','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos láminas de la célula y los tejidos vegetales aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre la vida que sostienen las plantas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Valora la vida vegetal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica la célula y los tejidos vegetales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Representa estructuras vegetales observadas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '4°' AND trimestre = 2
     AND titulo = 'HERRAMIENTAS Y TALLER DE MAQUINARIA AGRÍCOLA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Organizamos el taller con su croquis y ubicamos herramientas y máquinas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: organización del taller, herramientas y maquinaria agrícola','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos el croquis del taller y el inventario de herramientas con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre el orden y el cuidado de los bienes comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Cuida las herramientas comunes.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica la organización del taller y el uso de herramientas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Organiza el taller y su inventario.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '4°' AND trimestre = 3
     AND titulo = 'INTRODUCCIÓN A LA ECOLOGÍA Y AGRO CLIMATOLOGÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Registramos factores del ecosistema local y el estado del tiempo durante la semana para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: historia y división de la ecología, ecosistemas y clima','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos un informe ecológico y climático de la comunidad aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre el equilibrio entre producción y naturaleza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Valora el equilibrio ecológico.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica los ecosistemas y su relación con el clima.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Elabora un informe ecológico local.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '5°' AND trimestre = 1
     AND titulo = 'EDAFOLOGÍA Y CONSERVACIÓN DE SUELOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Observamos un perfil de suelo y señales de erosión en la zona, relacionándolos con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: formación del suelo, perfil, erosión y prácticas de conservación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Construimos una práctica de conservación (terraza, zanja de infiltración o barrera viva) según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre el suelo que heredaremos a nuestros hijos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Asume la conservación del suelo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica la formación y la conservación del suelo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Aplica una práctica de conservación de suelos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '5°' AND trimestre = 1
     AND titulo = 'AGUA Y RIEGOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Medimos el caudal de una fuente de agua y probamos un riego por goteo sencillo, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: el suelo como reservorio de agua y los sistemas de riego','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Diseñamos un sistema de riego para el huerto escolar con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre el uso justo del agua en la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Usa el agua de manera responsable y solidaria.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica los sistemas de riego y la retención de agua del suelo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Diseña un sistema de riego sencillo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '5°' AND trimestre = 2
     AND titulo = 'PRODUCCIÓN AGRÍCOLA Y BIOINSUMOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Preparamos un bioinsumo (biol o caldo) y lo aplicamos a un cultivo del huerto, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: importancia económica de los cultivos y elaboración de bioinsumos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos la ficha técnica del bioinsumo y su registro de aplicación según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre producir alimentos sanos sin químicos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Valora la producción de alimentos sanos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica la producción agrícola con bioinsumos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Prepara y aplica bioinsumos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '5°' AND trimestre = 3
     AND titulo = 'SISTEMAS COMPUTACIONALES Y REDACCIÓN TÉCNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Registramos en la computadora los datos de producción del huerto escolar, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: procesador de textos, hoja de cálculo y redacción de informes técnicos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos el informe técnico de producción con tablas y gráficos usando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre la importancia de registrar y comunicar bien el trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Trabaja con orden y claridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica la estructura de un informe técnico.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Elabora informes técnicos con herramientas digitales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '5°' AND trimestre = 3
     AND titulo = 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Identificamos oportunidades de negocio con productos agropecuarios de la zona, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: creatividad, innovación, emprendimiento y plan de negocio','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos la propuesta de un emprendimiento agropecuario aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre el valor de emprender en nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Valora la iniciativa emprendedora.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica las etapas de un emprendimiento.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Elabora la propuesta de un emprendimiento agropecuario.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ANATOMÍA Y FISIOLOGÍA ANIMAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Observamos animales de la granja y ubicamos sus órganos con láminas y modelos, estudiando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: terminología anatómica y funcionamiento de los órganos de las especies de producción','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos láminas comparativas de los sistemas de distintas especies con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre el trato digno a los animales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Trata con respeto a los animales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica la anatomía y la fisiología de los animales de producción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Elabora láminas comparativas de anatomía animal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '6°' AND trimestre = 1
     AND titulo = 'PRODUCCIÓN PECUARIA Y NUTRICIÓN ANIMAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Preparamos una ración balanceada con insumos locales para animales de la granja, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: producción pecuaria, razas y requerimientos nutricionales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos la ficha de una ración balanceada y su costo según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre la alimentación adecuada de los animales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Cuida el bienestar de los animales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica los requerimientos nutricionales de los animales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Formula raciones con insumos locales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '6°' AND trimestre = 1
     AND titulo = 'SANIDAD ANIMAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Revisamos el estado de salud de animales de la granja con una ficha de observación de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: salud, enfermedad y prevención en los animales de producción','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos un calendario sanitario de vacunas y desparasitación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre la relación entre la salud animal y la salud humana','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Asume el cuidado sanitario de los animales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica la prevención de enfermedades animales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Elabora un calendario sanitario.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '6°' AND trimestre = 2
     AND titulo = 'TRANSFORMACIÓN DE PRODUCTOS AGROPECUARIOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Elaboramos un producto transformado (queso, mermelada o harina) con materia prima local, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: naturaleza, funciones y conservación de los alimentos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos la ficha de proceso y el etiquetado del producto transformado según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre el valor agregado de nuestros productos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Valora la producción local.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica los procesos de transformación de alimentos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Elabora productos transformados con higiene.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ESTADÍSTICA APLICADA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Recogemos datos de producción de familias de la comunidad y los organizamos, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: razones, proporciones, regla de tres y estadística descriptiva','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Elaboramos tablas y gráficos de la producción comunal con conclusiones según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Reflexionamos sobre el uso de los datos para planificar la producción','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Valora la información veraz.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Aplica la estadística a datos de producción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Elabora tablas y gráficos de producción.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Agropecuaria' AND grado = '6°' AND trimestre = 3
     AND titulo = 'TALLER MODALIDAD DE GRADUACIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'Práctica','Revisamos en grupos el avance del trabajo de grado agropecuario, guiándonos por {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Teoría','Estudiamos {tema}: ejecución de la modalidad de graduación y preparación de la defensa','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Producción','Presentamos el producto de grado y su informe ante el curso aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'Valoración','Evaluamos nuestra preparación para la defensa con una rúbrica','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Agropecuaria',c,'SER','Asume con responsabilidad su trabajo de grado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'SABER','Explica la estructura de su trabajo de grado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Agropecuaria',c,'HACER','Presenta y defiende su producto de grado.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gastronomía' AND grado = '3°' AND trimestre = 2
     AND titulo = 'LA MERIENDA ESCOLAR COMO PRIMER SERVICIO DE COCINA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gastronomía',c,'Práctica','Costeamos una merienda para veinte estudiantes y compramos en la feria con una lista, trabajando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'Teoría','Estudiamos {tema}: costeo, compra, recepción de insumos y servicio de una merienda','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'Producción','Preparamos y servimos la merienda escolar con su ficha de costos según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'Valoración','Reflexionamos sobre la alimentación sana y el trabajo en equipo en la cocina','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gastronomía',c,'SER','Trabaja en equipo con higiene y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'SABER','Explica el costeo y la organización de un servicio de cocina.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'HACER','Prepara y sirve una merienda costeada.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Gastronomía' AND grado = '5°' AND trimestre = 3
     AND titulo = 'TALLER DE MODALIDAD DE GRADUACIÓN Y DESARROLLO DE LA CREATIVIDAD' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Gastronomía',c,'Práctica','Identificamos ideas de emprendimiento gastronómico de la zona y elegimos una para el trabajo de grado, con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'Teoría','Estudiamos {tema}: creatividad, innovación, emprendimiento y modalidades de graduación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'Producción','Elaboramos el perfil de un emprendimiento gastronómico como trabajo de grado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'Valoración','Reflexionamos sobre el aporte de la gastronomía local a la economía familiar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Gastronomía',c,'SER','Valora la gastronomía local.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'SABER','Explica las etapas del emprendimiento y la modalidad de graduación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Gastronomía',c,'HACER','Elabora el perfil de su emprendimiento gastronómico.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Automotriz' AND grado = '5°' AND trimestre = 3
     AND titulo = 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Automotriz',c,'Práctica','Visitamos talleres mecánicos de la zona e identificamos servicios que faltan, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Automotriz',c,'Teoría','Estudiamos {tema}: creatividad, innovación, emprendimiento y plan de negocio','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Automotriz',c,'Producción','Elaboramos la propuesta de un emprendimiento de servicio automotriz aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Automotriz',c,'Valoración','Reflexionamos sobre el servicio honesto al cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Automotriz',c,'SER','Actúa con honestidad en el servicio.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Automotriz',c,'SABER','Explica las etapas de un emprendimiento.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Automotriz',c,'HACER','Elabora la propuesta de un emprendimiento automotriz.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '4°' AND trimestre = 2
     AND titulo = 'VETERINARIA Y ZOOTÉCNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Visitamos una granja o veterinaria de la zona y observamos el trabajo del técnico, iniciando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: veterinaria, principios de la zootecnia y ámbitos laborales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos un cuadro de animales mayores y menores de la región y su manejo con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la responsabilidad de cuidar la vida animal','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Trata con respeto a los animales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica los principios de la veterinaria y la zootecnia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Describe el manejo de animales de la región.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MICROBIOLOGÍA GENERAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Observamos al microscopio muestras de yogur, agua estancada o pan con moho para iniciar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: microorganismos, taxonomía y microscopía','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos un informe con dibujos de los microorganismos observados según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la higiene en el trabajo con animales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Practica normas de higiene y bioseguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica los tipos de microorganismos y el uso del microscopio.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Observa y registra microorganismos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '4°' AND trimestre = 2
     AND titulo = 'BIOQUÍMICA VETERINARIA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Identificamos carbohidratos, lípidos y proteínas en alimentos para animales con pruebas sencillas, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: carbohidratos, lípidos, proteínas, enzimas y vitaminas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos un cuadro de nutrientes de los alimentos para animales con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la alimentación adecuada de los animales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Cuida la alimentación de los animales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica las biomoléculas y su función.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Identifica nutrientes en alimentos para animales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ANATOMÍA Y FISIOLOGÍA VETERINARIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Ubicamos huesos, músculos y órganos en láminas, modelos o piezas de animales, estudiando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: sistemas óseo, muscular, circulatorio, respiratorio y digestivo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos láminas o maquetas de un sistema del cuerpo animal aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre el trato digno a los animales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Trata con respeto a los animales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica los sistemas del cuerpo animal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Representa un sistema del cuerpo animal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '4°' AND trimestre = 3
     AND titulo = 'INTRODUCCIÓN A SANIDAD ANIMAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Entrevistamos a criadores de la zona sobre las enfermedades más comunes de sus animales, mirando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: principales enfermedades de animales mayores y menores y programas de salud','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos una cartilla de prevención de enfermedades para criadores con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la prevención como mejor cuidado','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Asume la prevención en el cuidado animal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica las principales enfermedades animales de la región.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Elabora material de prevención sanitaria.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '5°' AND trimestre = 1
     AND titulo = 'BIOQUÍMICA VETERINARIA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Analizamos casos de animales con problemas de alimentación y su relación con el metabolismo, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: metabolismo de carbohidratos, lípidos y proteínas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos esquemas de las rutas metabólicas básicas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la alimentación equilibrada de los animales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Cuida el bienestar nutricional animal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica el metabolismo celular.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Representa rutas metabólicas básicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MICROBIOLOGÍA VETERINARIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Observamos muestras preparadas de parásitos y hongos frecuentes en animales, para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: virología, bacteriología, micología y parasitología','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos un catálogo de agentes patógenos y sus enfermedades con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la bioseguridad para proteger a animales y personas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Practica normas de bioseguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica los agentes patógenos de los animales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Elabora un catálogo de patógenos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '5°' AND trimestre = 1
     AND titulo = 'SANIDAD ANIMAL, FARMACOLOGÍA Y BIENESTAR ANIMAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Practicamos con instrumentos veterinarios la dosificación en casos simulados, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: instrumentos, enfermedades, fármacos y bienestar animal','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos un protocolo de tratamiento y bienestar para un caso simulado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre el uso responsable de los medicamentos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Usa los fármacos con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica el uso de fármacos y el bienestar animal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Elabora protocolos de tratamiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CRIANZA, MANEJO Y CIRUGÍA ANIMAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Observamos el comportamiento de animales de granja y registramos su conducta, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: semiología, etología y principios de la cirugía animal','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos una ficha clínica de examen de un animal con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre el respeto al animal durante el manejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Maneja a los animales con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica la semiología y la etología animal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Realiza el examen clínico básico de un animal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '5°' AND trimestre = 2
     AND titulo = 'GENÉTICA Y MEJORAMIENTO ANIMAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Comparamos características de animales de distintas razas de la zona, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: Leyes de Mendel, genotipo, fenotipo y mejoramiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Resolvemos cruces genéticos y proponemos un plan de mejoramiento según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la conservación de razas nativas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Valora las razas nativas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica las Leyes de Mendel y el mejoramiento animal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Resuelve cruces genéticos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '5°' AND trimestre = 3
     AND titulo = 'HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN VETERINARIA Y ZOOTECNIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Revisamos y limpiamos los equipos veterinarios del taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: mantenimiento preventivo y correctivo del instrumental veterinario','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos fichas de uso y mantenimiento de cada equipo con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre el cuidado del instrumental común','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Cuida el instrumental de trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica el uso y mantenimiento de los equipos veterinarios.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Realiza el mantenimiento de equipos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ZOOTECNIA DE ANIMALES MENORES E INFRAESTRUCTURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Visitamos una crianza de cuyes, conejos o aves y medimos sus instalaciones, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: cunicultura, avicultura, piscicultura e infraestructura','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Diseñamos en maqueta la infraestructura para una crianza de animales menores con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la crianza familiar como fuente de alimento e ingresos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Valora la crianza familiar.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica el manejo de animales menores.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Diseña infraestructura para animales menores.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '6°' AND trimestre = 1
     AND titulo = 'COSTOS DE PRODUCCIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Registramos los gastos de una crianza escolar o familiar durante la semana para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: costos directos e indirectos, mano de obra y costos de inversión','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Calculamos el costo de producción y el precio de venta de un producto pecuario con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la importancia de llevar cuentas claras','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Actúa con honestidad en las cuentas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica los costos de producción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Calcula costos y precios de venta.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '6°' AND trimestre = 1
     AND titulo = 'REGISTRO Y APERTURA DE UNIDADES PRODUCTIVAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Averiguamos los requisitos para registrar una granja en el municipio, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: normativas nacionales y municipales para unidades productivas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos la carpeta de registro de una granja con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre las ventajas de formalizar la producción','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Valora la formalidad productiva.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica los requisitos para registrar una granja.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Elabora la carpeta de registro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ANATOMÍA Y FISIOLOGÍA DE LA REPRODUCCIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Observamos con láminas o modelos el aparato reproductor de distintas especies, estudiando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: aparatos reproductores, gestación, parto y patologías','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos un calendario reproductivo de una especie de la zona con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre el cuidado de la hembra gestante','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Cuida el bienestar reproductivo animal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica la reproducción animal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Elabora un calendario reproductivo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '6°' AND trimestre = 2
     AND titulo = 'CONSTRUCCIONES RURALES Y DISEÑO DE INFRAESTRUCTURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Medimos un terreno y lo ubicamos en un croquis topográfico sencillo, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: topografía, ubicación, diseño y materiales para construcciones rurales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Diseñamos el plano de una construcción rural para animales con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre el uso de materiales locales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Valora los materiales locales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica el diseño de construcciones rurales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Diseña el plano de una construcción rural.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ZOOTECNIA DE ANIMALES MAYORES E INFRAESTRUCTURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Visitamos establos, cobertizos o apriscos de la zona y evaluamos su estado, según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: manejo de bovinos, camélidos, caprinos, porcinos y ovinos y su infraestructura','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos un plan de manejo de una especie mayor con su infraestructura aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre la ganadería sostenible','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Valora la ganadería sostenible.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica el manejo de animales mayores.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Elabora un plan de manejo ganadero.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Veterinaria y Zootecnia' AND grado = '6°' AND trimestre = 3
     AND titulo = 'ECOLOGÍA Y MEDIOAMBIENTE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'Práctica','Identificamos los impactos de la crianza de animales en el ambiente local, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Teoría','Estudiamos {tema}: características medioambientales, producción animal regional y cambio climático','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Producción','Elaboramos propuestas de crianza amigable con el ambiente con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'Valoración','Reflexionamos sobre producir cuidando la Madre Tierra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Veterinaria y Zootecnia',c,'SER','Asume prácticas pecuarias sostenibles.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'SABER','Explica la relación entre producción animal y ambiente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Veterinaria y Zootecnia',c,'HACER','Propone prácticas de crianza sostenible.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '4°' AND trimestre = 1
     AND titulo = 'CALIDAD, SEGURIDAD LABORAL Y MEDIOAMBIENTE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Recorremos el viñedo o la bodega identificando riesgos y residuos, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: seguridad y salud ocupacional, ISO 45001 y cuidado ambiental en la vitivinicultura','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos un mapa de riesgos y de manejo de residuos del viñedo con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre trabajar seguros y cuidando el ambiente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Cumple las normas de seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica las normas de seguridad y calidad en vitivinicultura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Elabora un mapa de riesgos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '4°' AND trimestre = 2
     AND titulo = 'BOTÁNICA Y FISIOLOGÍA VITÍCOLA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Observamos hojas, sarmientos y raíces de la vid y sus células con lupa, estudiando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: célula vegetal, mitosis, meiosis y anatomía de la vid','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos láminas de la anatomía de la vid aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre la vid como patrimonio productivo de nuestra región','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Valora el patrimonio vitícola.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica la botánica y la fisiología de la vid.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Representa la anatomía de la vid.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '4°' AND trimestre = 3
     AND titulo = 'HISTORIA DE LA VITICULTURA Y LA ENOLOGÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Entrevistamos a productores antiguos de la zona sobre la historia de sus viñedos, para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: origen histórico de la vitivinicultura en Bolivia y en el mundo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos una línea de tiempo de la vitivinicultura boliviana con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre el valor de la tradición vitivinícola familiar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Valora la tradición productiva local.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica la historia de la vitivinicultura en Bolivia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Elabora una línea de tiempo histórica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MICROBIOLOGÍA VITIVINÍCOLA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Observamos levaduras en un mosto o en masa fermentada para iniciar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: historia, morfología y estructura de los microorganismos del vino','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos un informe de la observación de levaduras con dibujos según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre la higiene en la elaboración del vino','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Practica normas de higiene.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica los microorganismos de la vitivinicultura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Observa y registra levaduras.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '5°' AND trimestre = 1
     AND titulo = 'EDAFOLOGÍA VITÍCOLA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Tomamos muestras de suelo del viñedo y describimos su perfil, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: suelo agrícola, perfil y características del suelo vitícola','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos un informe del suelo del viñedo con recomendaciones de manejo según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre el cuidado del suelo del viñedo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Cuida el suelo productivo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica las características del suelo vitícola.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Describe y analiza el suelo del viñedo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '5°' AND trimestre = 2
     AND titulo = 'VITICULTURA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Identificamos en la planta las zonas radicular y aérea y sus órganos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: organografía de la vid y sus zonas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos un esquema rotulado de la vid y su ciclo según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre el cuidado paciente del viñedo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Muestra constancia en el trabajo del viñedo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica la organografía de la vid.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Representa los órganos de la vid.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '5°' AND trimestre = 3
     AND titulo = 'TALLER DE MODALIDAD DE GRADUACIÓN Y DESARROLLO DE LA CREATIVIDAD' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Identificamos ideas de emprendimiento vitivinícola de la zona para el trabajo de grado, con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: creatividad, innovación, emprendimiento y modalidades de graduación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos el perfil de un emprendimiento vitivinícola aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre el aporte de la vitivinicultura a la economía local','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Valora la producción local.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica las etapas del emprendimiento y la modalidad de graduación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Elabora el perfil de su emprendimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '6°' AND trimestre = 1
     AND titulo = 'LABORES VITÍCOLAS Y MAQUINARIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Producimos plantines francos e injertados de vid en el vivero, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: producción de plantines, labores culturales y maquinaria vitícola','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos un calendario de labores del viñedo con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre el trabajo cuidadoso en el viñedo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Muestra responsabilidad en las labores.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica las labores vitícolas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Produce plantines de vid.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ENOLOGÍA BÁSICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Analizamos la calidad de uvas y mostos con pruebas sencillas de azúcar y acidez, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: desarrollo de la enología, control de calidad y tipos de vino','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos un esquema del proceso de elaboración del vino con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre el consumo responsable y la calidad del producto','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Promueve el consumo responsable.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica el proceso enológico básico.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Analiza la calidad de uvas y mostos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ENOLOGÍA BÁSICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Controlamos un mosto en fermentación y registramos su temperatura y densidad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: fenómenos prefermentativos, corrección de vendimias y transformaciones enzimáticas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos la ficha de seguimiento de la fermentación con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre el rigor y la higiene en la bodega','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Trabaja con rigor e higiene.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica los fenómenos prefermentativos y fermentativos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Registra el seguimiento de una fermentación.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '6°' AND trimestre = 2
     AND titulo = 'TÉCNICAS ENOLÓGICAS Y MAQUINARIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Visitamos una bodega y reconocemos sus locales y equipos, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: ubicación, locales y maquinaria de la bodega','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Diseñamos el plano de una bodega pequeña con su equipamiento según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre la organización del espacio de trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Cuida el orden en la bodega.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica la organización y los equipos de una bodega.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Diseña el plano de una bodega.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Viticultura y Enología' AND grado = '6°' AND trimestre = 3
     AND titulo = 'QUÍMICA APLICADA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'Práctica','Medimos acidez y pH de vinos y mostos en el laboratorio, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Teoría','Estudiamos {tema}: conceptos químicos fundamentales en viticultura y enología','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Producción','Elaboramos el informe de análisis químico de las muestras con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'Valoración','Reflexionamos sobre la importancia de la química para la calidad del vino','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Viticultura y Enología',c,'SER','Trabaja con precisión en el laboratorio.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'SABER','Explica los conceptos químicos aplicados a la enología.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Viticultura y Enología',c,'HACER','Realiza análisis químicos básicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

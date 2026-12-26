-- Actividades propias por MÓDULO de BTH (generado por scripts/bth-modulos/generar.py).
-- Cada momento lleva «{tema}»: el PDC pone ahí el tema de la semana.
-- Idempotente: sólo inserta en módulos que aún no tienen momentos propios.
-- Revertir: DELETE de cat_momentos_formativos y cat_criterios_evaluacion WHERE notas = 'Ampliación 2026-12: actividades propias del módulo de BTH'.

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'LENGUAJE MUSICAL INICIAL I'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Salimos a escuchar el paisaje sonoro del colegio y del barrio y registramos sus sonidos, para iniciar {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: el entorno natural, urbano y social como paisaje sonoro','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Creamos una pieza breve con sonidos del entorno aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre el silencio y el ruido en nuestra vida diaria','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Escucha con atención y respeto.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica el paisaje sonoro y sus elementos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Crea piezas breves con sonidos del entorno.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTO DE ESPECIALIDAD I'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Practicamos la postura correcta con el instrumento y ejercicios de pulso y ritmo, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: postura instrumental, pulsación y ritmo','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Interpretamos un ejercicio rítmico sencillo con el instrumento aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la disciplina diaria que exige el instrumento','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Practica con disciplina.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la postura y la pulsación en su instrumento.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Ejecuta ejercicios rítmicos con buena postura.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'LENGUAJE MUSICAL INICIAL II'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Exploramos objetos sonoros e instrumentos con distintos modos de acción, para trabajar {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: exploración de instrumentos y objetos sonoros','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un instrumento con material reciclado y lo presentamos aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la creatividad para hacer música con lo que tenemos','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Expresa su creatividad musical.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica los modos de producir sonido.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Construye y toca un objeto sonoro.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTOS DE ESPECIALIDAD II'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Practicamos recursos técnicos básicos del instrumento con ejercicios graduados, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: recursos técnicos propios de cada instrumento','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Interpretamos un estudio corto con el instrumento aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos nuestro avance técnico con una grabación','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Practica con constancia.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica los recursos técnicos de su instrumento.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Interpreta estudios técnicos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PRÁCTICA CORAL'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Realizamos vocalizaciones y cantamos a dos voces una canción boliviana, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: vocalización, nociones de canto y trabajo musical en grupo','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Presentamos una canción coral al curso aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre escuchar a los demás para sonar juntos','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Trabaja en armonía con el grupo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las nociones básicas del canto.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Canta en coro con afinación.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'LENGUAJE MUSICAL INICIAL III'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Identificamos melodía, textura y forma en canciones conocidas, aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: melodía, textura, forma, voz, articulación y dinámica','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un mapa auditivo de una canción con {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre lo que sentimos al escuchar música','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Escucha con atención.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica los elementos del lenguaje musical.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Analiza canciones por sus elementos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTO DE ESPECIALIDAD III'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Practicamos escalas y ejercicios técnicos de mayor dificultad en el instrumento, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: recursos técnicos del instrumento y su estudio diario','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Interpretamos una pieza breve del repertorio aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos nuestra interpretación con ayuda de los compañeros','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Acepta las sugerencias con respeto.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la técnica de su instrumento.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Interpreta piezas breves.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PRÁCTICA COLECTIVA I'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Ensayamos en pequeños grupos una pieza sencilla, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: capacidades para tocar en ensamble','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Presentamos la pieza ensayada en grupo aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la responsabilidad de cada integrante del ensamble','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Cumple su parte en el grupo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica cómo se toca en ensamble.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Toca en ensamble.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'LENGUAJE MUSICAL BÁSICO I'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Reconocemos altura, intensidad, duración y timbre con ejercicios de audición, para {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: cualidades del sonido y de la música','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos un cuadro de las cualidades del sonido con ejemplos tocados aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la escucha atenta','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Escucha con atención.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las cualidades del sonido.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Reconoce auditivamente las cualidades del sonido.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTO DE ESPECIALIDAD IV'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Practicamos recursos técnicos y analíticos con estudios del instrumento, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: recursos técnicos y analíticos según el instrumento','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Analizamos e interpretamos un estudio aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos nuestro progreso con una grabación','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Practica con disciplina.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica los recursos analíticos de su instrumento.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Analiza e interpreta estudios.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PRÁCTICA COLECTIVA II'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Ensayamos en orquesta siguiendo los gestos del director, aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: capacidades orquestales y lectura de los gestos del director','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Presentamos una obra orquestal sencilla según {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la atención al director y al grupo','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Respeta la dirección del grupo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica los gestos de dirección.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Toca en orquesta siguiendo al director.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'LENGUAJE MUSICAL BÁSICO II'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Leemos y entonamos intervalos, escalas y matices de expresión, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: intervalos, alteraciones, escalas, forma y matices','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Escribimos y tocamos una melodía corta con matices aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la expresión como parte de la música','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Expresa emociones con respeto.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica intervalos, escalas y matices.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Escribe y toca melodías con matices.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTO DE ESPECIALIDAD V'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Estudiamos piezas de distintos estilos y épocas en el instrumento, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: repertorio de diferentes estilos y épocas','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Interpretamos dos piezas de épocas distintas aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la diversidad de estilos musicales','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Valora la diversidad musical.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Diferencia estilos y épocas del repertorio.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Interpreta repertorio de distintas épocas.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PRÁCTICA COLECTIVA III'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Ensayamos repertorio universal y nacional en conjunto, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: repertorio universal y nacional y cultura orquestal','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Presentamos un repertorio mixto en un acto del colegio aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre el valor de la música boliviana','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Valora la música boliviana.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la cultura orquestal.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Interpreta repertorio en conjunto.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'LENGUAJE MUSICAL BÁSICO III'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Leemos y tocamos ritmos con signos de prolongación, expresión y repetición, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: figuras rítmicas y signos de prolongación, expresión y repetición','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Escribimos una partitura corta con esos signos aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la precisión en la lectura musical','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Trabaja con precisión.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica figuras y signos musicales.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Escribe y lee partituras con signos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTO DE ESPECIALIDAD VI'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Practicamos diferentes articulaciones en el instrumento, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: articulaciones e interpretación según el instrumento','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Interpretamos una pieza con articulaciones variadas aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos la claridad de nuestra interpretación','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Practica con constancia.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las articulaciones de su instrumento.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Interpreta con articulaciones variadas.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PRÁCTICA COLECTIVA IV'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Preparamos en conjunto el repertorio para una presentación, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: preparación y montaje del repertorio de conjunto','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Presentamos el repertorio en público aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre el trabajo colectivo en la presentación','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Asume su responsabilidad en el grupo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica el montaje de un repertorio.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Presenta repertorio en público.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'LENGUAJE MUSICAL INTERMEDIO I'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Construimos escalas e intervalos, enarmonías e inversiones, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: escalas, intervalos, enarmonía e inversión','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Resolvemos una ficha de construcción de intervalos y la tocamos con {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la teoría como apoyo de la práctica','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Trabaja con orden.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica escalas, intervalos e inversiones.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Construye y toca intervalos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTO DE ESPECIALIDAD VII'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Practicamos recursos técnicos avanzados del instrumento, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: recursos técnicos avanzados según el instrumento','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Interpretamos un estudio de mayor dificultad aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos nuestro avance técnico','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Practica con disciplina.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica los recursos técnicos avanzados.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Interpreta estudios avanzados.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PRÁCTICA DE CONJUNTOS I'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Ensayamos en conjunto atendiendo afinación y balance, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: capacidades orquestales en conjunto','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Presentamos una obra de conjunto aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre el respeto al grupo','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Respeta al grupo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las capacidades orquestales.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Toca en conjunto con afinación y balance.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'HISTORIA DE LA MÚSICA I'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Escuchamos ejemplos de música antigua y canto gregoriano, para {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: la música en la antigüedad y el canto gregoriano','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos una línea de tiempo con audiciones de cada época aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre cómo la música refleja a cada sociedad','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Valora la historia de la música.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la música antigua y medieval.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Elabora una línea de tiempo musical.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTO COMPLEMENTARIO'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Reconocemos las partes de un instrumento complementario y tocamos notas básicas, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: nomenclatura del instrumento y notas en el pentagrama','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Tocamos una melodía sencilla en el instrumento complementario aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre aprender un nuevo instrumento','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Muestra disposición para aprender.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la nomenclatura del instrumento.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Toca melodías sencillas.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'LENGUAJE MUSICAL INTERMEDIO II'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Construimos acordes y leemos barras y signos de repetición, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: acordes, construcción y signos de repetición','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Escribimos y tocamos una progresión de acordes con {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la armonía como trabajo conjunto','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Trabaja con orden.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la construcción de acordes.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Construye y toca acordes.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTO DE ESPECIALIDAD VIII'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Analizamos una obra del repertorio y su estructura antes de tocarla, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: recursos analíticos según el instrumento','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Interpretamos la obra analizada aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos nuestra interpretación con la partitura','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Practica con disciplina.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica el análisis de obras.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Interpreta obras analizadas.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PRÁCTICA DE CONJUNTOS II'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Ensayamos repertorio nacional y universal siguiendo al director, aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: gestos del director y repertorio universal y nacional','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Presentamos un concierto de conjunto según {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la escucha mutua en el conjunto','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Escucha y respeta al grupo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica el repertorio de conjunto.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Toca en conjunto siguiendo al director.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'HISTORIA DE LA MÚSICA II'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Escuchamos obras del renacimiento, barroco y clasicismo, para {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: la música del renacimiento, el barroco y el clasicismo','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos fichas de audición de obras de cada período con {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la permanencia de la música en el tiempo','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Valora la historia de la música.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Diferencia los períodos musicales.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Elabora fichas de audición.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'LENGUAJE MUSICAL INTERMEDIO III'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Practicamos entonación, audición y lectura coordinada, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: entonación, audición y lectura coordinada','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Realizamos una lectura a primera vista evaluada aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos nuestro avance en la lectura musical','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Practica con constancia.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la lectura coordinada.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Lee y entona a primera vista.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'INSTRUMENTO DE ESPECIALIDAD IX'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Preparamos la obra de cierre con recursos técnico mecánicos del instrumento, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: recursos técnico mecánicos y estudio de obras','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Interpretamos la obra de cierre ante el curso aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Evaluamos nuestro proceso formativo en el instrumento','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Asume su formación con responsabilidad.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica los recursos técnico mecánicos.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Interpreta su obra de cierre.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'PRÁCTICA DE CONJUNTOS III'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Preparamos el concierto final del conjunto, siguiendo {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: cultura orquestal y repertorio de conjunto','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Presentamos el concierto final aplicando {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre lo aprendido tocando en grupo','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Valora el trabajo colectivo.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica la cultura orquestal.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Presenta un concierto de conjunto.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = 'HISTORIA DE LA MÚSICA III'
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH',r.area,c,'Práctica',replace('Escuchamos música del siglo XX y vanguardias, para {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Teoría',replace('Estudiamos {tema}: la «Nueva Música», las vanguardias y la sociología de la música del siglo XX','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Producción',replace('Elaboramos una exposición sobre un compositor del siglo XX con {tema}','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'Valoración',replace('Reflexionamos sobre la música como reflejo de su tiempo','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH',r.area,c,'SER',replace('Respeta las distintas expresiones musicales.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'SABER',replace('Explica las vanguardias musicales del siglo XX.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH',r.area,c,'HACER',replace('Expone sobre la música del siglo XX.','{carrera}',r.area),'Ampliación 2026-12: actividades propias del módulo de BTH');
  END LOOP;
END $do$;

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

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '4°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A ARTE Y ARTESANÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Observamos piezas de arte y de artesanía de la comunidad y comparamos su origen y uso, para iniciar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: concepto de arte, de artesanía y leyes de la composición','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Elaboramos una composición sencilla aplicando las leyes estudiadas en {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el valor del trabajo artesanal de nuestras familias','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Valora el trabajo artesanal de su comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Diferencia arte y artesanía y explica las leyes de composición.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Elabora una composición aplicando leyes del arte.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '4°' AND trimestre = 2
     AND titulo = 'HISTORIA DEL ARTE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Observamos imágenes de arte rupestre, griego, romano y de culturas bolivianas para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: el arte desde la prehistoria hasta las culturas de Bolivia','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Elaboramos una línea de tiempo ilustrada del arte aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre la herencia artística de nuestros pueblos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Valora la herencia artística de los pueblos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las etapas de la historia del arte.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Elabora una línea de tiempo del arte.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '4°' AND trimestre = 2
     AND titulo = 'HISTORIA DE LA PINTURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Analizamos obras de pintores bolivianos y sus técnicas sobre tela, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: historia de la pintura en Bolivia y características de la pintura sobre tela','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Elaboramos una ficha de análisis de una obra pictórica boliviana con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el aporte de los pintores bolivianos a nuestra identidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Valora el arte pictórico boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica la historia y las características de la pintura en tela.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Analiza obras pictóricas bolivianas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '4°' AND trimestre = 2
     AND titulo = 'OFIMÁTICA Y TARJETERÍA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Diseñamos en la computadora una tarjeta de invitación con texto e imágenes, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: herramientas de Word, Excel y PowerPoint para el diseño de tarjetas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Producimos e imprimimos un juego de tarjetas para un evento escolar según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el uso creativo y responsable de la tecnología','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Usa la tecnología con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las herramientas ofimáticas para tarjetería.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Diseña tarjetas con herramientas ofimáticas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '4°' AND trimestre = 3
     AND titulo = 'COSTOS DE PRODUCCIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Registramos los materiales y el tiempo usados para elaborar una artesanía, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: materiales, mano de obra, costos directos e indirectos e inversión','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Calculamos el costo y el precio de venta de una artesanía con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el precio justo del trabajo artesanal','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Valora el precio justo del trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica los costos de producción artesanal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Calcula costos y precios de una artesanía.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ELABORACIÓN Y GESTIÓN DE PROYECTOS SOCIOPRODUCTIVOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Identificamos con la comunidad una necesidad que el arte y la artesanía puedan atender, a partir de {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: organización comunitaria y estructura de un proyecto productivo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Elaboramos el perfil de un proyecto artesanal para la comunidad con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el trabajo comunitario y la responsabilidad compartida','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Trabaja en comunidad con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica la estructura de un proyecto productivo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Elabora el perfil de un proyecto artesanal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ARTE DEL TEJIDO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Reconocemos fibras de origen animal y vegetal y tejidos de pueblos indígenas, para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: tejidos de los pueblos indígenas y tipos de fibras','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Tejemos una muestra sencilla con fibras del lugar aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el significado de los tejidos en nuestras culturas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Valora los tejidos de los pueblos indígenas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica los tipos de fibras y tejidos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Teje una muestra con fibras locales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 1
     AND titulo = 'PINTURA DE TELA 1' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Seleccionamos telas y pinturas y probamos combinaciones de color, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: materiales y combinación de colores para pintar sobre tela','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Pintamos un diseño sencillo sobre tela aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre la paciencia y el cuidado del detalle','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Muestra paciencia y cuidado en su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica la selección de materiales y colores para tela.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Pinta diseños sobre tela.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 1
     AND titulo = 'TÉCNICAS DE PINTADO EN TELA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Probamos estampado, estarcido, cinta adhesiva y batik en retazos de tela, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: técnicas de estampado, estarcido, reserva y batik','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Elaboramos un muestrario de técnicas de pintado en tela con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre cuál técnica se adapta mejor a cada producto','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Cuida los materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Diferencia las técnicas de pintado en tela.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Elabora un muestrario de técnicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ARTE MANUAL SOBRE PAPEL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Elaboramos manualidades con papel y material reciclado del colegio, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: historia de las manualidades y técnicas con papel','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Producimos un objeto decorativo de papel reciclado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el reciclaje como cuidado de la Madre Tierra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Asume el reciclaje en su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas de manualidades en papel.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Produce objetos con papel reciclado.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ARTE DEL BORDADO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Practicamos puntos básicos de bordado en un bastidor, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: arte decorativo y técnicas artísticas del bordado','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Bordamos un motivo de nuestra cultura en tela aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el bordado como saber transmitido en la familia','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Valora los saberes artesanales familiares.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas del bordado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Borda motivos culturales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 2
     AND titulo = 'OFIMÁTICA Y TARJETERÍA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Diseñamos tarjetas y etiquetas para nuestros productos artesanales en la computadora, con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: programas de ofimática y diseño para tarjetería','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Producimos etiquetas y tarjetas de presentación para un emprendimiento según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre la buena presentación de nuestros productos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Cuida la presentación de su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica el uso de programas para tarjetería.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Diseña etiquetas y tarjetas de presentación.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MUÑEQUERÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Cortamos y cosemos piezas de tela para una muñeca, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: muñequería en tela, artesanal y soft','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Confeccionamos una muñeca con vestimenta de nuestra región aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre la identidad cultural expresada en la muñequería','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Valora la identidad cultural.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas de muñequería.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Confecciona una muñeca artesanal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 2
     AND titulo = 'TÉCNICAS DE FALSO ACABADO Y TEXTURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Probamos resina, craquelado y alto relieve sobre piezas de prueba, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: técnicas de resina, craquelado y alto relieve','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Decoramos un objeto con una técnica de falso acabado según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el uso seguro de resinas y pinturas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Usa los materiales con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas de falso acabado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Aplica falsos acabados en objetos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 2
     AND titulo = 'SERIGRAFÍA (VARIEDADES)' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Preparamos un marco y estampamos un diseño sencillo en tela o papel, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: historia, tipos e instrumentos de la serigrafía','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Estampamos un lote de poleras o bolsas con un diseño propio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre la serigrafía como oportunidad de emprendimiento','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Trabaja con orden y limpieza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica los tipos e instrumentos de la serigrafía.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Estampa diseños con serigrafía.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 2
     AND titulo = 'TÉCNICAS EN GOMA EVA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Practicamos difuminado, termoformado y pirograbado en goma eva, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: técnicas de difuminado, aguada, termoformado y estampado en goma eva','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Elaboramos un objeto decorativo de goma eva aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el uso seguro del calor y las herramientas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Trabaja con cuidado y seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas en goma eva.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Elabora objetos en goma eva.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 3
     AND titulo = 'PINTURA EN TELA 2' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Pintamos un cuadro decorativo en tela usando auxiliares de pintura, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: pintura en tela para cuadros y auxiliares de la pintura decorativa','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Terminamos un cuadro en tela listo para exponer según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre nuestro avance en la técnica pictórica','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Muestra perseverancia en su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas de pintura decorativa en tela.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Pinta un cuadro decorativo en tela.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '5°' AND trimestre = 3
     AND titulo = 'COSTOS Y PRESUPUESTO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Registramos ingresos y egresos de una venta de artesanías del curso, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: control de ingresos y egresos, estadística y compra de material','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Elaboramos el presupuesto de una producción artesanal con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre la honestidad en el manejo del dinero','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Actúa con honestidad en las cuentas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica el control de ingresos y egresos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Elabora un presupuesto de producción.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '6°' AND trimestre = 1
     AND titulo = 'TÉCNICAS EN CINTA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Elaboramos flores de cinta raso con distintas técnicas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: flores de cinta, rosa de cinta raso y sus variedades','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Producimos un arreglo decorativo con flores de cinta aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre la precisión y el gusto estético en el trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Cuida el acabado de su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas de flores en cinta.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Produce arreglos con flores de cinta.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '6°' AND trimestre = 1
     AND titulo = 'TÉCNICAS EN BISUTERÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Practicamos insertado, engarzado y tejido de bisutería con mostacillas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: técnicas de insertado, engarzado, tejido, cadena y mixto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Elaboramos un juego de bisutería con diseño propio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre la bisutería como fuente de ingresos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Valora el trabajo creativo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas de bisutería.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Elabora piezas de bisutería.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '6°' AND trimestre = 2
     AND titulo = 'TALLER DE ARTE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Modelamos y tallamos piezas pequeñas en cera, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: arte manual en cera, tallado y modelado','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Producimos una pieza tallada o modelada para exponer aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre nuestra creatividad y estilo propio','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Expresa su creatividad con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas de tallado y modelado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Produce piezas talladas o modeladas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '6°' AND trimestre = 2
     AND titulo = 'DECORACIÓN DE EVENTOS SOCIALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Diseñamos la decoración de un evento escolar con globos, telas y luces, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: decoración con globos, telas, luces, piñatería y cotillón','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Decoramos un espacio del colegio para un acto según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el trabajo en equipo en la organización de eventos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Trabaja en equipo con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas de decoración de eventos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Decora espacios para eventos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '6°' AND trimestre = 3
     AND titulo = 'PINTURAS ARTÍSTICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Observamos obras realistas, expresionistas, abstractas y pop y elegimos un estilo, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: realismo, fotorrealismo, expresionismo, abstracto, arte pop y óleo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Pintamos una obra en el estilo elegido aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre cómo cada estilo expresa una forma de ver el mundo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Respeta las distintas expresiones artísticas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Diferencia los estilos pictóricos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Pinta una obra en un estilo artístico.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Arte y Artesanía' AND grado = '6°' AND trimestre = 3
     AND titulo = 'TÉCNICAS EN VIDRIO MIXTA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'Práctica','Decoramos vasos y platos de vidrio con pintura y relieve, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Teoría','Estudiamos {tema}: técnicas mixtas de decoración sobre vidrio','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Producción','Producimos un juego de vasos o platos decorados aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'Valoración','Reflexionamos sobre el manejo seguro del vidrio','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Arte y Artesanía',c,'SER','Trabaja con cuidado y seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'SABER','Explica las técnicas de decoración en vidrio.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Arte y Artesanía',c,'HACER','Decora objetos de vidrio.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '4°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A LA BELLEZA INTEGRAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Conversamos sobre el cuidado personal y visitamos un salón de belleza de la zona, para iniciar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: fundamentos de la belleza integral y ámbitos de trabajo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos un cuadro de servicios de belleza y sus cuidados con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la belleza como salud y respeto por uno mismo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Valora el cuidado personal y el respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica los fundamentos de la belleza integral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Describe los servicios de belleza.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '4°' AND trimestre = 2
     AND titulo = 'PELUQUERÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Observamos con lupa distintos tipos de cabello y cuero cabelludo entre compañeros, para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: anatomía, estructura y características del cabello y cuero cabelludo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos una ficha de diagnóstico capilar aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre el trato respetuoso al cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Trata con respeto al cliente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica la anatomía del cabello.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Realiza un diagnóstico capilar.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '4°' AND trimestre = 2
     AND titulo = 'CUIDADO CAPILAR' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Practicamos el lavado técnico y el masaje capilar con un compañero, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: sistema técnico de lavado y nutrición capilar','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos el protocolo de lavado y nutrición capilar con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la higiene en el trabajo de belleza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Practica normas de higiene.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica el lavado y la nutrición capilar.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Aplica el lavado técnico y el masaje capilar.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '4°' AND trimestre = 3
     AND titulo = 'COSMETOLOGÍA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Identificamos tipos de piel y leemos etiquetas de cosméticos, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: fundamentos de la cosmetología, estructura de la piel y tipos de cosméticos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos una ficha de cuidado de la piel según su tipo con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre el uso responsable de los cosméticos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Usa los cosméticos con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica la estructura de la piel y los cosméticos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Elabora fichas de cuidado de la piel.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '4°' AND trimestre = 3
     AND titulo = 'PEINADOS BÁSICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Practicamos trenzas y sus transformaciones en maniquí, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: herramientas, trenzas, armados y embotellados','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Realizamos un peinado básico completo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la paciencia y la precisión en el peinado','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Muestra paciencia en su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica las técnicas de peinados básicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Realiza peinados básicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '5°' AND trimestre = 1
     AND titulo = 'PEINADOS DE SALÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Analizamos rostros con visagismo y elegimos el peinado que favorece, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: visagismo, imagen personal y técnicas del peinado de salón','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Realizamos un peinado de salón para un evento simulado según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la imagen personal y la autoestima','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Valora la imagen personal con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica el visagismo y las técnicas de peinado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Realiza peinados de salón.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '5°' AND trimestre = 1
     AND titulo = 'CORTES DE CABELLO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Practicamos secciones y ángulos de corte en maniquí, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: herramientas, métodos, técnicas y ángulos de corte','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Realizamos un corte de cabello completo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre el cuidado de las herramientas de corte','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Cuida las herramientas de trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica las técnicas y ángulos de corte.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Realiza cortes de cabello.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '5°' AND trimestre = 1
     AND titulo = 'COSMETOLOGÍA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Preparamos la estación de depilación con asepsia y practicamos la técnica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: técnicas de depilación, materiales y asepsia','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos el protocolo de depilación con sus cuidados con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la bioseguridad en el trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Practica normas de bioseguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica las técnicas de depilación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Aplica técnicas de depilación con asepsia.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '5°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A LA MANICURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Reconocemos y desinfectamos los instrumentos de manicura, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: instrumentos, asepsia y patologías de las uñas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos un cuadro de patologías de las uñas y cuándo derivar con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la higiene para cuidar la salud del cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Practica normas de higiene.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica los instrumentos y las patologías de las uñas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Desinfecta instrumentos de manicura.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MANICURA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Practicamos una manicura básica tradicional con un compañero, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: manicura básica, materiales, asepsia e instrumental','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Realizamos una manicura completa aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la atención amable al cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Atiende con amabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica la manicura básica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Realiza manicuras básicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '5°' AND trimestre = 2
     AND titulo = 'PEDICURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Practicamos una pedicura básica con asepsia, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: pedicura básica y enfermedades de pies y uñas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos el protocolo de pedicura con sus cuidados con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre el cuidado de los pies como salud','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Practica normas de higiene.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica la pedicura y las enfermedades de los pies.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Realiza pedicuras básicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ALISADO Y PERMAMENTACIÓN DEL CABELLO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Observamos una demostración de alisado y permanente y su química, para trabajar {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: química aplicada a la peluquería y técnicas de alisado y permanente','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos la ficha técnica del procedimiento con precauciones según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre el manejo seguro de productos químicos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Usa productos químicos con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica la química del alisado y la permanente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Elabora fichas técnicas de procedimientos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '6°' AND trimestre = 1
     AND titulo = 'COSMETOLOGÍA CIENTÍFICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Realizamos un diagnóstico de piel y una limpieza de cutis entre compañeros, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: diagnóstico de la piel, limpieza profunda y asepsia','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos una ficha de diagnóstico y tratamiento facial con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la ética en el trato al cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Actúa con ética profesional.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica el diagnóstico y la limpieza de cutis.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Realiza limpiezas de cutis.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '6°' AND trimestre = 1
     AND titulo = 'TÉCNICAS DE EMBELLECIMIENTO FACIAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Practicamos un maquillaje de día con colorimetría de rostro, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: maquillaje, colorimetría y tipos de cosméticos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Realizamos un maquillaje social completo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la belleza natural y la autoestima','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Valora la belleza natural.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica la colorimetría aplicada al maquillaje.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Realiza maquillajes sociales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '6°' AND trimestre = 2
     AND titulo = 'MANICURA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Diseñamos y decoramos uñas cortas y largas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: diseño, decoración y aplicación de uñas postizas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos un muestrario de diseños de uñas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la creatividad en nuestro servicio','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Expresa creatividad en su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica las técnicas de diseño de uñas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Diseña y decora uñas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '6°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A LA COLORIMETRÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Trabajamos con la rueda cromática y mezclamos colores en papel, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: teoría del color y manejo de la rueda cromática','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos una carta de colores para el cabello con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la importancia de asesorar bien al cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Asesora con honestidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica la teoría del color.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Elabora cartas de colores.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Belleza Integral' AND grado = '6°' AND trimestre = 3
     AND titulo = 'COLORIMETRÍA Y TINTES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'Práctica','Aplicamos un tinte en mechón de prueba y registramos el resultado, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Teoría','Estudiamos {tema}: química de la colorimetría y técnicas de coloración y decoloración','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Producción','Elaboramos la ficha técnica de coloración con la prueba de alergia según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'Valoración','Reflexionamos sobre la seguridad del cliente en los procesos químicos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Belleza Integral',c,'SER','Cuida la seguridad del cliente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'SABER','Explica la química de la coloración.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Belleza Integral',c,'HACER','Aplica técnicas de coloración.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '4°' AND trimestre = 2
     AND titulo = 'HISTORIA DE LA CERÁMICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Observamos piezas cerámicas de la comunidad y preguntamos a alfareros sobre su historia, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: concepto de cerámica y alfarería, historia y materiales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos una línea de tiempo de la cerámica local con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la alfarería como herencia de nuestros abuelos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Valora la herencia alfarera.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica la historia de la cerámica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Elabora una línea de tiempo de la cerámica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '4°' AND trimestre = 2
     AND titulo = 'BARRO GRANDE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Preparamos barro y levantamos una pieza grande con rollos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: características y aplicación del barro en objetos grandes','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos una vasija grande aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la constancia que exige el trabajo con barro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Muestra constancia en su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica las características del barro grande.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Elabora objetos grandes en barro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '4°' AND trimestre = 2
     AND titulo = 'HERRAMIENTAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Construimos herramientas de alfarería con madera, alambre y caña, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: características, construcción y manipulación de herramientas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos un juego de herramientas propias aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre el cuidado de las herramientas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Cuida sus herramientas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica las herramientas de alfarería.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Construye herramientas de alfarería.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '4°' AND trimestre = 2
     AND titulo = 'BARRO CHICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Modelamos piezas pequeñas con barro fino, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: características y aplicación del barro en objetos pequeños','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos un juego de piezas pequeñas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la precisión en el modelado','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Muestra paciencia en el detalle.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica las características del barro chico.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Elabora objetos pequeños en barro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MÁQUINAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Reconocemos el torno, el horno y la amasadora del taller y sus riesgos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: características, manejo, cuidado y precauciones de las máquinas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos fichas de uso seguro de cada máquina con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la seguridad en el taller','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Cumple normas de seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica el manejo de las máquinas del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Elabora fichas de uso seguro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '4°' AND trimestre = 2
     AND titulo = 'TIPOS DE ARCILLA Y EXTRACCIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Recolectamos y comparamos arcillas roja, blanca y negra de la zona, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: tipos de arcilla, sus propiedades y su extracción','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos un muestrario de arcillas con sus propiedades según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la extracción responsable de la arcilla','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Cuida el entorno al extraer materiales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Diferencia los tipos de arcilla.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Elabora un muestrario de arcillas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '4°' AND trimestre = 3
     AND titulo = 'MANIPULACIÓN DE BARRO CHICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Elaboramos semillitas, dedales y sartas de barro, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: técnicas de semillitas, dedales, sartas y medias sartas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Producimos un collar o adorno de barro aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre el valor de los objetos hechos a mano','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Valora el trabajo manual.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica las técnicas de manipulación del barro chico.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Produce adornos de barro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '4°' AND trimestre = 3
     AND titulo = 'PASTAS COLOREADAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Preparamos pastas de colores y hacemos diseños con iniciales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: preparación de pastas coloreadas y diseño','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos una pieza decorada con pastas coloreadas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la creatividad en la cerámica','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Expresa su creatividad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica la preparación de pastas coloreadas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Elabora piezas con pastas coloreadas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '4°' AND trimestre = 3
     AND titulo = 'FUNDICIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Preparamos piezas para cocción de bizcocho y esmalte con control de temperatura, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: cocción regular, bizcocho y esmalte y sus temperaturas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos un registro de cocción con los resultados de las piezas según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la seguridad junto al horno','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Cumple normas de seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica las etapas y temperaturas de cocción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Registra un proceso de cocción.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MATRICERÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Diseñamos un modelo y construimos un molde de yeso, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: diseño de modelos y construcción de moldes','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos un molde de alcancía u objeto utilitario aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la precisión que exige un buen molde','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Trabaja con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica la construcción de moldes.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Construye moldes de yeso.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ELABORACIÓN DE OBJETOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Producimos alcancías, platos y tazas con los moldes del taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: uso y manejo de moldes en la elaboración de objetos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Producimos un lote de objetos utilitarios aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la calidad de nuestros productos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Cuida la calidad de su producción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica el uso de moldes en la producción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Produce objetos cerámicos con moldes.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 1
     AND titulo = 'LA CERÁMICA COMO ARTE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Observamos cerámica artística y sus elementos de forma y color, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: elementos del arte y tipos de cerámica artística','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Creamos una pieza cerámica artística con diseño propio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la cerámica como expresión cultural','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Valora la cerámica como arte.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica los tipos de cerámica artística.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Crea piezas cerámicas artísticas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 2
     AND titulo = 'PREPARACIÓN DE LA BARBOTINA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Preparamos barbotina y medimos su densidad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: concepto, características y aplicación de la barbotina','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Vaciamos una pieza con barbotina en molde aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre el orden y la limpieza en el taller','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Mantiene el orden en el taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica la preparación de la barbotina.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Prepara y aplica barbotina.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 2
     AND titulo = 'PRÁCTICA DE LA PLANCHA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Extendemos planchas de barro y las usamos en molde, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: plancha en molde y plancha artística','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos una pieza con la técnica de plancha aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la constancia en la práctica','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Muestra constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica la técnica de plancha.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Elabora piezas con plancha.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MODELADO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Modelamos al vacío y en bulto una figura humana o animal, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: modelado al vacío, en bulto, busto y en movimiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos una escultura modelada aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la observación como base del arte','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Expresa su creatividad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica las técnicas de modelado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Modela esculturas en barro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MARKETING DIGITAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Fotografiamos nuestras piezas cerámicas y preparamos publicaciones, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: herramientas de marketing digital para emprendimientos productivos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Creamos el perfil digital de un emprendimiento cerámico con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre el uso responsable de las redes sociales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Usa las redes con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica las herramientas de marketing digital.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Crea publicaciones para un emprendimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 3
     AND titulo = 'PRÁCTICA DEL TORNO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Centramos el barro y levantamos piezas en torno de patada o eléctrico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: torno a patada y torno eléctrico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos un cuenco o vaso en torno aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la paciencia ante los errores','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Muestra perseverancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica el uso del torno.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Elabora piezas en torno.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 3
     AND titulo = 'INCISOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Diseñamos y aplicamos incisos decorativos sobre piezas en estado de cuero, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: concepto, diseño y aplicación de incisos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Decoramos una pieza con incisos de motivos culturales aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre los símbolos de nuestra cultura','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Valora los símbolos culturales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica la técnica de incisos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Decora piezas con incisos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '5°' AND trimestre = 3
     AND titulo = 'SELLOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Diseñamos y elaboramos un sello propio para marcar nuestras piezas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: diseño industrial, sellos y la marca «Hecho en Bolivia»','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Elaboramos el sello de nuestra marca y lo aplicamos en piezas con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre el orgullo de producir en Bolivia','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Valora la producción nacional.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica el uso de sellos y marcas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Elabora y aplica sellos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '6°' AND trimestre = 1
     AND titulo = 'PRODUCCIÓN DE OBJETOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Planificamos una producción combinando torno, plancha y barbotina, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: técnicas de torno, plancha y barbotina en la producción','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Producimos un lote de piezas para la venta aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la organización del trabajo productivo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Organiza su trabajo con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica la combinación de técnicas productivas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Produce lotes de piezas cerámicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '6°' AND trimestre = 2
     AND titulo = 'PRÁCTICA DEL ESMALTE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Preparamos y aplicamos esmalte blanco y cristal en piezas bizcochadas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: concepto y tipos de esmalte','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Esmaltamos un juego de piezas y registramos los resultados con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre el uso seguro de los esmaltes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Usa los esmaltes con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica los tipos de esmalte.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Aplica esmaltes en piezas cerámicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Cerámica y Alfarería' AND grado = '6°' AND trimestre = 3
     AND titulo = 'ESMALTE BAJO CUBIERTA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'Práctica','Aplicamos óxidos en crudo y esmalte transparente, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Teoría','Estudiamos {tema}: óxidos, cocción de bizcocho y esmalte bajo cubierta','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Producción','Producimos piezas decoradas bajo cubierta aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'Valoración','Reflexionamos sobre la calidad del acabado final','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Cerámica y Alfarería',c,'SER','Cuida la calidad del acabado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'SABER','Explica la técnica bajo cubierta.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Cerámica y Alfarería',c,'HACER','Decora piezas bajo cubierta.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '4°' AND trimestre = 2
     AND titulo = 'HISTORIA DE LOS TEJIDOS EN TELARES EN LA REGIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Entrevistamos a tejedoras y tejedores de la comunidad sobre la historia de sus tejidos, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: historia, procedencia y características de los tejidos de la región','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un álbum de tejidos de la región con su significado según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el tejido como memoria de nuestros pueblos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora los tejidos de su región.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica la historia de los tejidos regionales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Elabora un álbum de tejidos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '4°' AND trimestre = 2
     AND titulo = 'PRODUCTOS TEXTILES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Clasificamos prendas y telas de la casa por su materia prima, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: características, clasificación y materia prima de los productos textiles','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un cuadro de productos textiles del contexto con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el consumo de textiles producidos en Bolivia','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora la producción textil nacional.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Clasifica los productos textiles.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Elabora un cuadro de productos textiles.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '4°' AND trimestre = 3
     AND titulo = 'MOTRICIDAD FINA EN TEJIDOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Practicamos puntos de tejido a mano y de bordado en un muestrario, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: técnicas y puntos de tejido y bordado a mano','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un muestrario base de puntos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre la paciencia que exige el tejido','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Muestra paciencia y constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica los puntos de tejido y bordado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Elabora un muestrario de puntos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ELABORACIÓN DE PRENDAS TEJIDAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Tejemos a palillo o crochet un gorro o unos guantes, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: elaboración de gorros, guantes, chalinas, chompas, ponchos y bolsos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Terminamos una prenda tejida con buen acabado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el valor de la prenda hecha a mano','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora el trabajo manual.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica la elaboración de prendas tejidas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Teje prendas con buen acabado.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '5°' AND trimestre = 1
     AND titulo = 'CLASIFICACIÓN DE LOS TEJIDOS EN TELAR' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Comparamos telares de pedales y de maquinilla de la zona, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: tipos de telar convencional y sus usos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un cuadro comparativo de telares y sus tejidos con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre la tecnología tradicional del telar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora la tecnología tradicional.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Clasifica los tipos de telar.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Compara telares y sus tejidos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '5°' AND trimestre = 1
     AND titulo = 'TEJIDOS EN FIBRA DE ORIGEN ANIMAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Comparamos fibras de llama, oveja y alpaca al tacto y al fuego, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: fibras de llama, oveja, alpaca, angora, seda y cachemira','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un muestrario de fibras animales con sus propiedades según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el valor de los camélidos en nuestra economía','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora los recursos de su región.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica las fibras de origen animal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Elabora un muestrario de fibras.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '5°' AND trimestre = 1
     AND titulo = 'INTRODUCCIÓN TEXTIL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Hilamos con rueca o pushka y observamos cada etapa de la hilatura, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: terminología textil y proceso de la hilatura','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un diagrama del proceso de hilatura con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el trabajo que hay detrás de cada hilo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora el trabajo textil.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica el proceso de la hilatura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Representa el proceso de la hilatura.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '5°' AND trimestre = 2
     AND titulo = 'TEJIDO EN TELARES I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Urdimos el telar y tejemos con una combinación de colores, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: fibras, diseño del tejido, combinación de colores y urdido','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Tejemos una pieza en telar con diseño propio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre la constancia en el telar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Muestra constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica el urdido y el diseño en telar.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Teje piezas en telar.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '5°' AND trimestre = 2
     AND titulo = 'PRODUCTOS TEXTILES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Analizamos productos textiles del mercado y su calidad, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: características, clasificación y materia prima textil del contexto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos una ficha de control de calidad de productos textiles con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre la calidad como respeto al cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Cuida la calidad de su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica las características de los productos textiles.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Evalúa la calidad de productos textiles.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CESTERÍA Y TEJIDOS DE FIBRA DE ORIGEN VEGETAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Tejemos una cesta pequeña con caña, totora u otra fibra vegetal, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: fibras vegetales como algodón, lino, yute y caña','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un producto de cestería aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el uso sostenible de las fibras vegetales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Cuida los recursos naturales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica las fibras de origen vegetal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Elabora productos de cestería.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ELABORACIÓN DE PRENDAS TEJIDAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Tejemos una chalina o un bolso con diseño de nuestra cultura, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: técnicas de elaboración de prendas tejidas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Terminamos una prenda tejida para la venta aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el valor comercial de nuestras prendas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica las técnicas de elaboración de prendas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Teje prendas para la venta.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '5°' AND trimestre = 3
     AND titulo = 'TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Medimos y analizamos fibras en el laboratorio con el material adecuado, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: técnicas y material de laboratorio y medición de volúmenes','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un informe de análisis de fibras aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre la precisión en el laboratorio','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Trabaja con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica las técnicas de análisis de fibras.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Analiza fibras en laboratorio.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '6°' AND trimestre = 1
     AND titulo = 'PRE TRATAMIENTO TEXTIL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Lavamos y preparamos lana y algodón antes del teñido, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: pretratamiento del algodón y de la lana','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos el protocolo de pretratamiento de fibras con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el cuidado del agua en el proceso textil','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Usa el agua con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica el pretratamiento textil.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Aplica pretratamientos a fibras.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '6°' AND trimestre = 1
     AND titulo = 'CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Tomamos medidas, aplicamos patrones y cortamos piezas de una prenda, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: toma de medidas, tallas, patrones, corte y unión de piezas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Confeccionamos una prenda según las necesidades del contexto aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre la vestimenta adecuada a nuestro clima y cultura','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora la vestimenta de su contexto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica el proceso de confección.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Confecciona prendas con patrones.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '6°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A INDUSTRIAL TEXTIL Y TEJIDOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Comparamos tejido plano, de punto y no tejidos en muestras, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: tejido plano, de punto, no tejidos y acabados','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un muestrario de tejidos y acabados con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre la industria textil y el empleo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora la industria nacional.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Diferencia los tipos de tejido industrial.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Elabora un muestrario de tejidos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '6°' AND trimestre = 2
     AND titulo = 'OPERATIVIDAD Y MANTENIMIENTO DE EQUIPOS Y MÁQUINAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Calibramos y limpiamos las máquinas de tejido y confección del taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: nomenclatura, calibración y mantenimiento de máquinas textiles','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos fichas de mantenimiento de cada máquina con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Cuida los equipos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica el mantenimiento de máquinas textiles.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Realiza mantenimiento de máquinas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '6°' AND trimestre = 3
     AND titulo = 'TEJIDO EN TELARES II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Diseñamos y tejemos una prenda por pedido de un cliente, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: diseño de prendas, tejido por pedido y acabados creativos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Entregamos una prenda tejida en telar con acabado creativo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el cumplimiento de los compromisos con el cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Cumple sus compromisos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica el diseño de prendas en telar.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Teje prendas por pedido.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '6°' AND trimestre = 3
     AND titulo = 'MERCADO Y COMERCIALIZACIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Averiguamos precios y ferias donde vender tejidos, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: mercadeo, comercialización y ferias regionales y nacionales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Elaboramos un plan de venta para nuestros tejidos con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el comercio justo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Practica el comercio justo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica el mercadeo de productos textiles.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Elabora un plan de comercialización.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Tejidos y Telares' AND grado = '6°' AND trimestre = 3
     AND titulo = 'PROMOCIÓN CULTURAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'Práctica','Preparamos una feria o exposición de tejidos en el colegio, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Teoría','Estudiamos {tema}: comunicación intercultural en el trabajo cultural y artístico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Producción','Organizamos una exposición de tejidos con su explicación cultural según {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'Valoración','Reflexionamos sobre el orgullo por nuestra cultura','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Tejidos y Telares',c,'SER','Valora su cultura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'SABER','Explica la comunicación intercultural.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Tejidos y Telares',c,'HACER','Organiza una exposición cultural.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 1
     AND titulo = 'CORO ESPECIALIDAD I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Ensayamos una canción a voces aplicando una técnica de ensayo por secciones, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: técnica de ensayo coral','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos la canción ensayada al curso aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la escucha mutua en el coro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Trabaja en armonía con el grupo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la técnica de ensayo coral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Canta en coro siguiendo la técnica de ensayo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 1
     AND titulo = 'LENGUAJE MUSICAL I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Identificamos melodía, textura y forma en canciones que cantamos, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: melodía, textura, forma, voz, articulación y dinámica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Elaboramos un mapa auditivo de una canción aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre lo que expresa cada canción','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Escucha con atención.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica los elementos del lenguaje musical.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Analiza canciones por sus elementos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 1
     AND titulo = 'APRECIACIÓN MUSICAL I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Escuchamos música de la antigüedad, la edad media y el barroco, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: la música en la antigüedad, la edad media y el barroco','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Elaboramos fichas de audición de cada época con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre cómo cambia la música con la historia','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Valora la historia de la música.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Diferencia la música de cada época.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Elabora fichas de audición.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 2
     AND titulo = 'LENGUAJE MUSICAL II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Reconocemos altura, intensidad, duración y timbre de la voz en ejercicios, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: cualidades del sonido y de la música','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Elaboramos un cuadro de cualidades del sonido con ejemplos cantados aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre el cuidado de nuestra voz','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Cuida su voz al cantar.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica las cualidades del sonido.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Reconoce las cualidades del sonido al cantar.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 2
     AND titulo = 'APRECIACIÓN MUSICAL II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Escuchamos obras del renacimiento, clasicismo y romanticismo, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: la música en el renacimiento, el clasicismo y el romanticismo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Elaboramos una línea de tiempo con audiciones aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la permanencia de la música','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Valora la historia de la música.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica los períodos musicales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Elabora una línea de tiempo musical.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 2
     AND titulo = 'CORO ESPECIALIDAD II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Ensayamos en grupo ejercicios de afinación y empaste, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: competencias musicales de grupo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos una obra coral a dos voces aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la responsabilidad de cada voz','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Cumple su parte en el coro.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica las competencias del canto en grupo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Canta a dos voces con afinación.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 3
     AND titulo = 'LENGUAJE MUSICAL III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Entonamos intervalos y escalas con matices de expresión, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: intervalos, alteraciones, escalas, forma y matices','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Escribimos y cantamos una melodía corta aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la precisión en la entonación','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Practica con constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica intervalos, escalas y matices.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Entona melodías con matices.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 3
     AND titulo = 'APRECIACIÓN MUSICAL III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Escuchamos música autóctona, folklórica y popular boliviana, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: historia de la música boliviana, autóctona y folklórica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Elaboramos un cancionero comentado de música boliviana con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre el valor de nuestra música','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Valora la música boliviana.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la historia de la música boliviana.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Elabora un cancionero comentado.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 3
     AND titulo = 'INSTRUMENTO COMPLEMENTARIO I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Reconocemos un instrumento de acompañamiento y tocamos notas básicas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: nociones básicas del instrumento complementario','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Acompañamos una canción sencilla aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre aprender un instrumento para cantar mejor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Muestra disposición para aprender.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica las nociones del instrumento complementario.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Acompaña canciones sencillas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '4°' AND trimestre = 3
     AND titulo = 'CORO ESPECIALIDAD III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Analizamos y ensayamos el repertorio coral del trimestre, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: análisis del repertorio coral','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos el repertorio en un acto aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Evaluamos nuestra presentación como coro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Trabaja en equipo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica el análisis de repertorio coral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Presenta repertorio coral.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 1
     AND titulo = 'CANTO LÍRICO I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Practicamos respiración y apoyo con ejercicios de técnica lírica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: técnica lírica y anatomía del aparato fonador','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Elaboramos una lámina del aparato fonador y una rutina de calentamiento con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre el cuidado de la salud vocal','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Cuida su salud vocal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la anatomía del aparato fonador.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Aplica la técnica de respiración lírica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 1
     AND titulo = 'LENGUAJE MUSICAL IV' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Practicamos entonación con lectura de melodías, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: entonación y práctica de lectura','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Realizamos una lectura entonada evaluada aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Evaluamos nuestro avance en la entonación','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Practica con constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la entonación correcta.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Entona melodías leídas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 1
     AND titulo = 'APRECIACIÓN MUSICAL IV' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Analizamos parámetros musicales y acústicos en grabaciones, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: conceptos de música y parámetros musicales y acústicos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Elaboramos un análisis escrito de una obra aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la escucha crítica','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Escucha con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica los parámetros musicales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Analiza obras musicales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 1
     AND titulo = 'CORO ESPECIALIZADO IV' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Ensayamos con técnica vocal grupal una obra a tres voces, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: técnica coral especializada','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos la obra coral aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la disciplina en el ensayo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Practica con disciplina.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la técnica coral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Canta a tres voces.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 1
     AND titulo = 'IDIOMA Y FONÉTICA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Practicamos la pronunciación de vocales y consonantes al cantar, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: fonética general aplicada al canto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Cantamos un fragmento cuidando la dicción aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la claridad del texto en el canto','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Cuida su dicción al cantar.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la fonética aplicada al canto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Canta con buena dicción.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 1
     AND titulo = 'INSTRUMENTO COMPLEMENTARIO II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Practicamos técnica básica y lectura a primera vista en el instrumento, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: técnica básica y lectura a primera vista','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Tocamos un ejercicio leído a primera vista aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Evaluamos nuestro avance en el instrumento','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Practica con constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la lectura a primera vista.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Lee y toca a primera vista.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ARMONÍA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Cantamos y escribimos enlaces de acordes sencillos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: enlaces, sintaxis y movimientos armónicos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Escribimos una progresión armónica y la cantamos a voces con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la armonía como trabajo conjunto','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Trabaja con orden.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica los enlaces armónicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Escribe progresiones armónicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CANTO LÍRICO II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Practicamos vocalizaciones de agilidad y extensión, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: vocalización en el canto lírico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos una vocalización completa ante el curso aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre el progreso de nuestra voz','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Cuida su salud vocal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la vocalización lírica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Vocaliza con técnica lírica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 2
     AND titulo = 'LENGUAJE MUSICAL V' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Realizamos dictados melódicos y rítmicos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: audición y dictado musical','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Resolvemos una ficha de dictado musical aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Evaluamos nuestra capacidad auditiva','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Escucha con atención.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la audición musical.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Transcribe dictados musicales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CORO ESPECIALIZADO V' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Ensayamos repertorio coral desarrollando competencias de grupo, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: desarrollo de competencias corales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos el repertorio en un acto aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre el compromiso con el coro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Cumple sus compromisos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica las competencias corales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Canta repertorio coral.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 2
     AND titulo = 'APRECIACIÓN MUSICAL V' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Escuchamos y clasificamos géneros y familias de instrumentos, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: géneros musicales, familias de instrumentos y discurso musical','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Elaboramos una guía de audición de géneros con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la diversidad musical','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Valora la diversidad musical.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Diferencia géneros e instrumentos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Elabora guías de audición.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 2
     AND titulo = 'INSTRUMENTO COMPLEMENTARIO III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Preparamos repertorio en el instrumento para una presentación, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: repertorio y presentaciones con el instrumento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos una pieza en el instrumento aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Evaluamos nuestra presentación','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Practica con disciplina.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica el repertorio del instrumento.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Presenta piezas en el instrumento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 2
     AND titulo = 'IDIOMA Y FONÉTICA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Practicamos la pronunciación de textos en italiano e inglés, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: fonética del italiano y del inglés para el canto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Cantamos un fragmento en italiano o inglés aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre el respeto a otros idiomas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Respeta otras lenguas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la fonética del italiano y el inglés.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Canta en italiano o inglés.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ARMONÍA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Escribimos y cantamos progresiones con más movimientos armónicos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: enlaces, sintaxis y movimientos armónicos II','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Armonizamos una melodía sencilla aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la teoría como apoyo del canto','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Trabaja con orden.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la sintaxis armónica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Armoniza melodías sencillas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 3
     AND titulo = 'CANTO LÍRICO III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Preparamos e interpretamos un aria o canción de repertorio, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: interpretación y repertorio lírico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos la obra interpretada ante el curso aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Evaluamos nuestra interpretación con una rúbrica','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Acepta las sugerencias.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la interpretación lírica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Interpreta repertorio lírico.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 3
     AND titulo = 'LENGUAJE MUSICAL VI' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Practicamos lectura coordinada de ritmo y entonación, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: lectura coordinada','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Realizamos una lectura coordinada evaluada aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Evaluamos nuestro avance en la lectura','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Practica con constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la lectura coordinada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Lee de forma coordinada.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 3
     AND titulo = 'CORO ESPECIALIZADO VI' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Analizamos y practicamos el repertorio coral de cierre, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: análisis y práctica del repertorio coral','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos el repertorio de cierre aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre lo aprendido en el coro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Valora el trabajo colectivo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica el análisis de repertorio.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Presenta repertorio coral.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 3
     AND titulo = 'IDIOMA Y FONÉTICA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Leemos y cantamos textos en alemán y francés, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: fonética del alemán y del francés y reglas idiomáticas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Cantamos un fragmento en alemán o francés aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre el respeto a otras culturas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Respeta otras culturas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la fonética del alemán y el francés.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Canta en alemán o francés.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ARMONÍA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Cantamos ejemplos de modulación y acordes alterados, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: armonía alterada y modulación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Escribimos una modulación sencilla y la cantamos con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la riqueza de la armonía','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Trabaja con orden.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la armonía alterada y la modulación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Escribe modulaciones sencillas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '6°' AND trimestre = 1
     AND titulo = 'CANTO LÍRICO IV' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Perfeccionamos la técnica lírica con ejercicios de apoyo y resonancia, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: técnica lírica avanzada y fisiología del aparato fonador','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Elaboramos una rutina personal de técnica vocal con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la salud vocal a largo plazo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Cuida su salud vocal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la fisiología vocal avanzada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Aplica técnica lírica avanzada.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '6°' AND trimestre = 1
     AND titulo = 'EXPRESIÓN CORPORAL I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Exploramos el cuerpo y el espacio con ejercicios de movimiento, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: dimensión corporal y dimensión espacial','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Creamos una secuencia de movimiento para acompañar una canción aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la expresión del cuerpo en escena','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Respeta el cuerpo propio y ajeno.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica las dimensiones corporal y espacial.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Crea secuencias de movimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '6°' AND trimestre = 2
     AND titulo = 'CANTO LÍRICO V' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Vocalizamos e interpretamos como intérpretes ante el público, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: vocalización y el rol del intérprete','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos una obra en un recital aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Evaluamos nuestra presencia escénica','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Muestra seguridad y respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica el rol del intérprete.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Interpreta en recital.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '6°' AND trimestre = 2
     AND titulo = 'EXPRESIÓN CORPORAL II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Trabajamos el tiempo y la energía del movimiento, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: dimensión temporal y trabajo de energía','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Montamos una escena cantada con movimiento aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la energía en la interpretación','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Trabaja en equipo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica la dimensión temporal del movimiento.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Monta escenas con canto y movimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '6°' AND trimestre = 3
     AND titulo = 'CANTO LÍRICO VI' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Preparamos el repertorio final del recital de grado, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: repertorio y práctica lírica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Presentamos el recital final aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Evaluamos nuestro proceso formativo en el canto','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Asume su formación con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica su repertorio lírico.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Presenta su recital final.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Canto' AND grado = '6°' AND trimestre = 3
     AND titulo = 'EXPRESIÓN CORPORAL III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Canto',c,'Práctica','Aplicamos las cualidades del movimiento a la puesta en escena del recital, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Teoría','Estudiamos {tema}: cualidades del movimiento y su aplicación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Producción','Integramos movimiento y canto en la presentación final con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'Valoración','Reflexionamos sobre la unidad entre voz y cuerpo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Canto',c,'SER','Muestra seguridad escénica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'SABER','Explica las cualidades del movimiento.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Canto',c,'HACER','Integra movimiento y canto.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 1
     AND titulo = 'IMPROVISACIÓN I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','En el aula exploramos el movimiento libre a partir de consignas individuales y grupales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: exploración, desarrollo y técnicas individuales y grupales de improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una secuencia improvisada breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la libertad y el respeto al cuerpo del otro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta el cuerpo propio y el de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las técnicas de improvisación en danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Improvisa movimientos individuales y grupales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'IMPROVISACIÓN II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','En el aula improvisamos con estímulos de música, objetos e imágenes, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: exploración, desarrollo y técnicas individuales y grupales de improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una improvisación individual con estímulo musical aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la libertad y el respeto al cuerpo del otro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta el cuerpo propio y el de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las técnicas de improvisación en danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Improvisa movimientos individuales y grupales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'IMPROVISACIÓN III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','En el aula improvisamos en parejas y en grupo respondiendo al movimiento del otro, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: exploración, desarrollo y técnicas individuales y grupales de improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una improvisación grupal aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la libertad y el respeto al cuerpo del otro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta el cuerpo propio y el de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las técnicas de improvisación en danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Improvisa movimientos individuales y grupales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'IMPROVISACIÓN IV' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','En el aula improvisamos con niveles, direcciones y velocidades, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: exploración, desarrollo y técnicas individuales y grupales de improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una improvisación con cambios de nivel y velocidad aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la libertad y el respeto al cuerpo del otro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta el cuerpo propio y el de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las técnicas de improvisación en danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Improvisa movimientos individuales y grupales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'IMPROVISACIÓN V' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','En el aula improvisamos a partir de pasos de danzas bolivianas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: exploración, desarrollo y técnicas individuales y grupales de improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una variación improvisada sobre una danza boliviana aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la libertad y el respeto al cuerpo del otro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta el cuerpo propio y el de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las técnicas de improvisación en danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Improvisa movimientos individuales y grupales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'IMPROVISACIÓN VI' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','En el aula improvisamos contacto y peso compartido con seguridad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: exploración, desarrollo y técnicas individuales y grupales de improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una improvisación de contacto en grupo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la libertad y el respeto al cuerpo del otro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta el cuerpo propio y el de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las técnicas de improvisación en danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Improvisa movimientos individuales y grupales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'IMPROVISACIÓN VII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','En el aula improvisamos a partir de un tema o una emoción, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: exploración, desarrollo y técnicas individuales y grupales de improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una improvisación temática aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la libertad y el respeto al cuerpo del otro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta el cuerpo propio y el de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las técnicas de improvisación en danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Improvisa movimientos individuales y grupales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'IMPROVISACIÓN VIII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','En el aula convertimos improvisaciones en frases de movimiento fijadas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: exploración, desarrollo y técnicas individuales y grupales de improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una frase coreográfica nacida de la improvisación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la libertad y el respeto al cuerpo del otro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta el cuerpo propio y el de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las técnicas de improvisación en danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Improvisa movimientos individuales y grupales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'IMPROVISACIÓN IX' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','En el aula componemos una pieza corta a partir de improvisaciones del grupo, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: exploración, desarrollo y técnicas individuales y grupales de improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una pieza breve de composición colectiva aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la libertad y el respeto al cuerpo del otro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta el cuerpo propio y el de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las técnicas de improvisación en danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Improvisa movimientos individuales y grupales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 1
     AND titulo = 'TÉCNICA CLÁSICA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Practicamos ejercicios en barra y desplazamientos básicos de la técnica clásica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: posiciones, ejercicios en barra, centro y desplazamiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una secuencia de técnica clásica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Evaluamos nuestra postura y alineación con ayuda del espejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Practica con disciplina y constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los principios de la técnica clásica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Ejecuta secuencias de técnica clásica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'TÉCNICA CLÁSICA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Practicamos ejercicios en barra, centro y desplazamientos de la técnica clásica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: posiciones, ejercicios en barra, centro y desplazamiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una secuencia de técnica clásica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Evaluamos nuestra postura y alineación con ayuda del espejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Practica con disciplina y constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los principios de la técnica clásica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Ejecuta secuencias de técnica clásica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'TÉCNICA CLÁSICA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Practicamos secuencias en centro y diagonales con repertorio de la técnica clásica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: posiciones, ejercicios en barra, centro y desplazamiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una secuencia de técnica clásica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Evaluamos nuestra postura y alineación con ayuda del espejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Practica con disciplina y constancia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los principios de la técnica clásica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Ejecuta secuencias de técnica clásica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 1
     AND titulo = 'TÉCNICA MODERNA CONTEMPORÁNEA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Practicamos ejercicios de piso y centro de la danza contemporánea, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: elementos básicos de la danza contemporánea','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una frase de danza contemporánea aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la danza como expresión personal','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Expresa sus emociones con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los elementos de la danza contemporánea.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Ejecuta frases de danza contemporánea.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'TÉCNICA MODERNA CONTEMPORÁNEA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Practicamos ejercicios de piso, centro y caídas de la danza contemporánea, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: elementos básicos de la danza contemporánea','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una frase de danza contemporánea aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la danza como expresión personal','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Expresa sus emociones con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los elementos de la danza contemporánea.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Ejecuta frases de danza contemporánea.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'TÉCNICA MODERNA CONTEMPORÁNEA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Practicamos desplazamientos, giros y caídas encadenadas de la danza contemporánea, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: elementos básicos de la danza contemporánea','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una frase de danza contemporánea aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la danza como expresión personal','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Expresa sus emociones con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los elementos de la danza contemporánea.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Ejecuta frases de danza contemporánea.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 1
     AND titulo = 'DANZA FOLKLÓRICA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Bailamos pasos básicos de danzas autóctonas y tradicionales de nuestra región, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: teoría de la danza folklórica y su clasificación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Elaboramos un cuadro de danzas bolivianas por clasificación con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la danza como herencia de nuestros pueblos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora las danzas de su región.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Clasifica las danzas folklóricas bolivianas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Ejecuta pasos básicos de danzas autóctonas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'DANZA FOLKLÓRICA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Bailamos danzas de la Amazonía y tierras bajas y conocemos sus rituales, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: fiesta y rituales de la cultura amazónica y de tierras bajas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una danza de tierras bajas con su explicación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la diversidad cultural de Bolivia','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora la diversidad cultural.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las danzas y rituales de tierras bajas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Ejecuta una danza de tierras bajas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'DANZA FOLKLÓRICA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Trabajamos ritmo, espacio y expresión corporal en una danza boliviana, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: movimiento, ritmo, expresión corporal y espacio','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Montamos una coreografía folklórica con desplazamientos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la expresión de la identidad en la danza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora su identidad cultural.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los elementos de la danza folklórica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Monta una coreografía folklórica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Ensayamos una danza del altiplano cuidando ritmo, coordinación y expresividad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: ritmos, coordinación, expresividad, análisis e interpretación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una danza del altiplano con vestimenta y explicación de su origen aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el significado cultural de la danza que bailamos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora el folklore boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Analiza el origen y el significado de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Interpreta danzas folklóricas bolivianas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Ensayamos una danza de los valles cuidando ritmo, coordinación y expresividad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: ritmos, coordinación, expresividad, análisis e interpretación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una danza de los valles con vestimenta y explicación de su origen aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el significado cultural de la danza que bailamos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora el folklore boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Analiza el origen y el significado de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Interpreta danzas folklóricas bolivianas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Ensayamos una danza de los llanos cuidando ritmo, coordinación y expresividad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: ritmos, coordinación, expresividad, análisis e interpretación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una danza de los llanos con vestimenta y explicación de su origen aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el significado cultural de la danza que bailamos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora el folklore boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Analiza el origen y el significado de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Interpreta danzas folklóricas bolivianas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA IV' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Ensayamos una danza de carnaval cuidando ritmo, coordinación y expresividad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: ritmos, coordinación, expresividad, análisis e interpretación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una danza de carnaval con vestimenta y explicación de su origen aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el significado cultural de la danza que bailamos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora el folklore boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Analiza el origen y el significado de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Interpreta danzas folklóricas bolivianas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA V' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Ensayamos una danza ritual o de fiesta patronal cuidando ritmo, coordinación y expresividad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: ritmos, coordinación, expresividad, análisis e interpretación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una danza ritual o de fiesta patronal con vestimenta y explicación de su origen aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el significado cultural de la danza que bailamos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora el folklore boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Analiza el origen y el significado de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Interpreta danzas folklóricas bolivianas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA VI' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Ensayamos una suite de danzas de distintas regiones cuidando ritmo, coordinación y expresividad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: ritmos, coordinación, expresividad, análisis e interpretación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una suite de danzas de distintas regiones con vestimenta y explicación de su origen aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el significado cultural de la danza que bailamos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora el folklore boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Analiza el origen y el significado de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Interpreta danzas folklóricas bolivianas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ANATOMÍA APLICADA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Identificamos huesos, músculos y articulaciones que trabajan al bailar, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: sistemas del cuerpo que intervienen en la danza','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Elaboramos una rutina de calentamiento y prevención de lesiones con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el cuidado del cuerpo del bailarín','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Cuida su cuerpo y su salud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica la anatomía aplicada a la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Elabora rutinas de calentamiento seguras.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ANATOMÍA APLICADA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Aplicamos ejercicios de calentamiento y estiramiento según la anatomía, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: aplicación práctica de la anatomía a la danza','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Elaboramos una rutina de calentamiento y prevención de lesiones con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el cuidado del cuerpo del bailarín','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Cuida su cuerpo y su salud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica la anatomía aplicada a la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Elabora rutinas de calentamiento seguras.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ANATOMÍA APLICADA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Analizamos en video la biomecánica de saltos y giros, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: biomecánica del movimiento en la técnica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Elaboramos una rutina de calentamiento y prevención de lesiones con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el cuidado del cuerpo del bailarín','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Cuida su cuerpo y su salud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica la anatomía aplicada a la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Elabora rutinas de calentamiento seguras.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'HISTORIA DEL ARTE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Observamos obras de arte universal, latinoamericano y boliviano relacionadas con la danza, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: arte universal, latinoamericano y boliviano','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Elaboramos una línea de tiempo del arte con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el arte como expresión de los pueblos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora el arte de los pueblos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica las etapas del arte.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Elabora una línea de tiempo del arte.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MÚSICA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Marcamos con palmas y pies compases simples y compuestos de danzas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: estructura rítmica y compases','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Relacionamos una coreografía con la estructura de su música aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la unión entre música y danza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Escucha con atención.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los elementos musicales de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Relaciona música y movimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MÚSICA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Reconocemos melodías e intervalos en la música de las danzas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: melodía, alturas, intervalos y escalas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Relacionamos una coreografía con la estructura de su música aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la unión entre música y danza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Escucha con atención.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los elementos musicales de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Relaciona música y movimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'MÚSICA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Escuchamos tonalidades y acordes de la música de nuestras danzas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: armonía, tonalidades y acordes','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Relacionamos una coreografía con la estructura de su música aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la unión entre música y danza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Escucha con atención.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los elementos musicales de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Relaciona música y movimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'HISTORIA DE LA DANZA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Observamos imágenes y videos de la danza en la antigüedad, la edad media y el renacimiento, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: orígenes de la danza hasta el renacimiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Elaboramos una línea de tiempo de la danza con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la danza en cada sociedad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora la historia de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica los orígenes de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Elabora una línea de tiempo de la danza.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'HISTORIA DE LA DANZA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Comparamos en video danza clásica, moderna y contemporánea, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: clasicismo, siglo XX, danza moderna y contemporánea','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Exponemos sobre un coreógrafo o estilo del siglo XX con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre los cambios de la danza en el tiempo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta los distintos estilos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Diferencia la danza clásica, moderna y contemporánea.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Expone sobre estilos de danza.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ARTE TEATRAL I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Practicamos ejercicios de interpretación teatral aplicados a la danza, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: interpretación teatral','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una escena que une danza y teatro aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la expresión dramática en la danza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Expresa emociones con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica la interpretación teatral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Integra recursos teatrales en la danza.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ARTE TEATRAL II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Leemos y representamos escenas breves de teatro clásico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: teatro griego, romano y del renacimiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una escena que une danza y teatro aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la expresión dramática en la danza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Expresa emociones con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica la interpretación teatral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Integra recursos teatrales en la danza.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'ARTE TEATRAL III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Aplicamos técnicas teatrales a una danza con personaje, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: teatro de los siglos XVI a XVIII y sus técnicas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Presentamos una escena que une danza y teatro aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la expresión dramática en la danza','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Expresa emociones con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica la interpretación teatral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Integra recursos teatrales en la danza.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'FOLKLORE I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Recogemos en la comunidad costumbres, cantos y danzas, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: concepto, elementos y características del folklore','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Elaboramos un registro de elementos folklóricos de la comunidad con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el folklore como identidad viva','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora el folklore de su comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica el concepto y los elementos del folklore.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Registra elementos folklóricos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'FOLKLORE II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Entrevistamos a portadores de tradición sobre una fiesta local, aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: teoría del folklore, etnografía y folklore latinoamericano','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Elaboramos un informe etnográfico breve de una fiesta con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre el respeto a las tradiciones','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Respeta las tradiciones.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica la etnografía y el folklore latinoamericano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Elabora informes etnográficos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Danza Folklórica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'ANTROPOLOGÍA DE LA DANZA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'Práctica','Analizamos qué dicen de una sociedad sus danzas y sus cuerpos, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Teoría','Estudiamos {tema}: movimiento, cuerpo, sociedad y cultura','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Producción','Elaboramos un ensayo breve sobre una danza y su comunidad con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'Valoración','Reflexionamos sobre la danza como lenguaje cultural','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Danza Folklórica',c,'SER','Valora la danza como cultura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'SABER','Explica la relación entre danza y sociedad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Danza Folklórica',c,'HACER','Analiza danzas desde la antropología.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 1
     AND titulo = 'MÚSICA Y EDUCACIÓN VOCAL I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de respiración con textos teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: respiración y relación entre sonido y cuerdas vocales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos un texto o canción en escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuidado de la voz del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su voz y la de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la técnica vocal para la escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Usa la voz con técnica en escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MÚSICA Y EDUCACIÓN VOCAL II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de proyección de voz con resonadores con textos teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: proyección de voz con resonadores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos un texto o canción en escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuidado de la voz del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su voz y la de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la técnica vocal para la escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Usa la voz con técnica en escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 3
     AND titulo = 'MÚSICA Y EDUCACIÓN VOCAL III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de modulación e introducción al canto con textos teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: modulación e introducción al canto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos un texto o canción en escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuidado de la voz del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su voz y la de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la técnica vocal para la escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Usa la voz con técnica en escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MÚSICA Y EDUCACIÓN VOCAL IV' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de técnicas básicas de manejo de voz con textos teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: técnicas básicas de manejo de voz','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos un texto o canción en escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuidado de la voz del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su voz y la de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la técnica vocal para la escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Usa la voz con técnica en escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MÚSICA Y EDUCACIÓN VOCAL V' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de canto con textos teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: canto y fraseo en la expresión teatral','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos un texto o canción en escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuidado de la voz del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su voz y la de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la técnica vocal para la escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Usa la voz con técnica en escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 3
     AND titulo = 'MÚSICA Y EDUCACIÓN VOCAL VI' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de rítmica con textos teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: rítmica y percusión en escena','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos un texto o canción en escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuidado de la voz del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su voz y la de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la técnica vocal para la escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Usa la voz con técnica en escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 1
     AND titulo = 'MÚSICA Y EDUCACIÓN VOCAL VII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de canto, expresión vocal e iniciación al solfeo con textos teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: canto, expresión vocal e iniciación al solfeo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos un texto o canción en escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuidado de la voz del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su voz y la de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la técnica vocal para la escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Usa la voz con técnica en escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 2
     AND titulo = 'MÚSICA Y EDUCACIÓN VOCAL VIII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de apreciación musical con textos teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: apreciación musical y teatralización del canto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos un texto o canción en escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuidado de la voz del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su voz y la de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la técnica vocal para la escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Usa la voz con técnica en escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 3
     AND titulo = 'MÚSICA Y EDUCACIÓN VOCAL IX' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de solfeo aplicado a la escena con textos teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: solfeo aplicado a la escena','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos un texto o canción en escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuidado de la voz del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su voz y la de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la técnica vocal para la escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Usa la voz con técnica en escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 1
     AND titulo = 'ACTUACIÓN I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos juegos y ejercicios escénicos sobre los cinco elementos básicos de la actuación, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: los cinco elementos básicos de la actuación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos nuestras escenas con respeto y propuestas de mejora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta el trabajo de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la actuación trabajados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Actúa escenas breves con intención.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 2
     AND titulo = 'ACTUACIÓN II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos juegos y ejercicios escénicos sobre el dónde, el entorno y el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: el dónde, el entorno y el espacio escénico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos nuestras escenas con respeto y propuestas de mejora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta el trabajo de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la actuación trabajados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Actúa escenas breves con intención.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ACTUACIÓN III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos juegos y ejercicios escénicos sobre protagonista, antagonista y construcción del personaje, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: protagonista, antagonista y construcción del personaje','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos nuestras escenas con respeto y propuestas de mejora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta el trabajo de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la actuación trabajados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Actúa escenas breves con intención.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ACTUACIÓN IV' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos juegos y ejercicios escénicos sobre acciones y textos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: acciones y textos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos nuestras escenas con respeto y propuestas de mejora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta el trabajo de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la actuación trabajados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Actúa escenas breves con intención.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ACTUACIÓN V' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos juegos y ejercicios escénicos sobre transposiciones del personaje, del objetivo y del lugar, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: transposiciones del personaje, del objetivo y del lugar','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos nuestras escenas con respeto y propuestas de mejora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta el trabajo de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la actuación trabajados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Actúa escenas breves con intención.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ACTUACIÓN VI' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos juegos y ejercicios escénicos sobre el juego teatral, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: el juego teatral','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos nuestras escenas con respeto y propuestas de mejora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta el trabajo de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la actuación trabajados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Actúa escenas breves con intención.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ACTUACIÓN VII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos juegos y ejercicios escénicos sobre análisis del texto dramático e improvisación, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: análisis del texto dramático e improvisación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos nuestras escenas con respeto y propuestas de mejora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta el trabajo de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la actuación trabajados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Actúa escenas breves con intención.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ACTUACIÓN VIII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos juegos y ejercicios escénicos sobre creación colectiva y hecho teatral, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: creación colectiva y hecho teatral','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos nuestras escenas con respeto y propuestas de mejora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta el trabajo de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la actuación trabajados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Actúa escenas breves con intención.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 3
     AND titulo = 'ACTUACIÓN IX' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos juegos y ejercicios escénicos sobre introducción a la puesta en escena, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: introducción a la puesta en escena','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos nuestras escenas con respeto y propuestas de mejora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta el trabajo de sus compañeros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la actuación trabajados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Actúa escenas breves con intención.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 1
     AND titulo = 'EXPRESIÓN CORPORAL Y DANZA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de acondicionamiento físico y conciencia corporal y espacial en el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: acondicionamiento físico y conciencia corporal y espacial','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Componemos una secuencia corporal para una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuerpo como herramienta del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su cuerpo y el de los demás.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica el trabajo corporal en escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Compone secuencias corporales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 2
     AND titulo = 'EXPRESIÓN CORPORAL Y DANZA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de desplazamiento, equilibrio y energía en el escenario en el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: desplazamiento, equilibrio y energía en el escenario','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Componemos una secuencia corporal para una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuerpo como herramienta del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su cuerpo y el de los demás.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica el trabajo corporal en escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Compone secuencias corporales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 3
     AND titulo = 'EXPRESIÓN CORPORAL Y DANZA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de trabajo de piso y exploración en el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: trabajo de piso y exploración','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Componemos una secuencia corporal para una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuerpo como herramienta del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su cuerpo y el de los demás.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica el trabajo corporal en escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Compone secuencias corporales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 1
     AND titulo = 'EXPRESIÓN CORPORAL Y DANZA IV' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de preparación física del actor en el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: preparación física del actor','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Componemos una secuencia corporal para una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuerpo como herramienta del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su cuerpo y el de los demás.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica el trabajo corporal en escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Compone secuencias corporales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 2
     AND titulo = 'EXPRESIÓN CORPORAL Y DANZA V' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de niveles del espacio escénico, composición, ritmo y movimiento en el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: niveles del espacio escénico, composición, ritmo y movimiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Componemos una secuencia corporal para una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuerpo como herramienta del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su cuerpo y el de los demás.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica el trabajo corporal en escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Compone secuencias corporales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 3
     AND titulo = 'EXPRESIÓN CORPORAL Y DANZA VI' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de caracterización corporal del personaje en el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: caracterización corporal del personaje','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Componemos una secuencia corporal para una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuerpo como herramienta del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su cuerpo y el de los demás.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica el trabajo corporal en escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Compone secuencias corporales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 1
     AND titulo = 'EXPRESIÓN CORPORAL Y DANZA VII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de introducción a la danza clásica en el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: introducción a la danza clásica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Componemos una secuencia corporal para una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuerpo como herramienta del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su cuerpo y el de los demás.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica el trabajo corporal en escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Compone secuencias corporales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 2
     AND titulo = 'EXPRESIÓN CORPORAL Y DANZA VIII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de ritmo e interpretación creativa en el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: ritmo e interpretación creativa','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Componemos una secuencia corporal para una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuerpo como herramienta del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su cuerpo y el de los demás.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica el trabajo corporal en escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Compone secuencias corporales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 3
     AND titulo = 'EXPRESIÓN CORPORAL Y DANZA IX' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Realizamos ejercicios de introducción a la danza contemporánea en el espacio escénico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: introducción a la danza contemporánea','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Componemos una secuencia corporal para una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el cuerpo como herramienta del actor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida su cuerpo y el de los demás.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica el trabajo corporal en escena.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Compone secuencias corporales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 2
     AND titulo = 'HISTORIA DEL TEATRO I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Leemos fragmentos y vemos imágenes del teatro antiguo, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: teatro antiguo, prehispánico, medieval y oriental','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Elaboramos una línea de tiempo del teatro con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el teatro como espejo de la sociedad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Valora la historia del teatro.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los períodos de la historia del teatro.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Elabora materiales sobre la historia del teatro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 3
     AND titulo = 'HISTORIA DEL TEATRO II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Leemos fragmentos y vemos imágenes del teatro de la India, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: teatro de la India, del renacimiento y colonial','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Elaboramos una exposición sobre un período teatral con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el teatro como espejo de la sociedad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Valora la historia del teatro.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los períodos de la historia del teatro.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Elabora materiales sobre la historia del teatro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 2
     AND titulo = 'ESTILOS Y GÉNEROS TEATRALES I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Leemos y representamos un fragmento de tragedia y comedia griegas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: tragedia y comedia griegas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Montamos una escena breve en ese género aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre lo que cada género dice de su época','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta los distintos géneros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Diferencia los géneros teatrales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Representa escenas de distintos géneros.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ESTILOS Y GÉNEROS TEATRALES II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Leemos y representamos un fragmento de tragedia y comedia romanas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: tragedia y comedia romanas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Montamos una escena breve en ese género aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre lo que cada género dice de su época','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta los distintos géneros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Diferencia los géneros teatrales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Representa escenas de distintos géneros.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ESTILOS Y GÉNEROS TEATRALES I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Leemos y representamos un fragmento de entremeses y sátira, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: entremeses y sátira','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Montamos una escena breve en ese género aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre lo que cada género dice de su época','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta los distintos géneros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Diferencia los géneros teatrales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Representa escenas de distintos géneros.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ESTILOS Y GÉNEROS TEATRALES II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Leemos y representamos un fragmento de farsa, comedia del arte y escuelas teatrales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: farsa, comedia del arte y escuelas teatrales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Montamos una escena breve en ese género aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre lo que cada género dice de su época','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Respeta los distintos géneros.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Diferencia los géneros teatrales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Representa escenas de distintos géneros.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 1
     AND titulo = 'NARRACIÓN ORAL I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Recogemos y contamos relatos de nuestra comunidad, practicando tradición oral con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: tradición oral: cuentos, mitos y leyendas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Narramos un cuento ante un curso de Primaria aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre la palabra como patrimonio de la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Valora la tradición oral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica las técnicas de narración oral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Narra cuentos ante el público.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 2
     AND titulo = 'NARRACIÓN ORAL II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Recogemos y contamos relatos de nuestra comunidad, practicando técnicas para contar cuentos con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: técnicas para contar cuentos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Narramos un cuento ante un curso de Primaria aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre la palabra como patrimonio de la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Valora la tradición oral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica las técnicas de narración oral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Narra cuentos ante el público.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 3
     AND titulo = 'NARRACIÓN ORAL III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Recogemos y contamos relatos de nuestra comunidad, practicando cuento literario y cuentacuentos con {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: cuento literario y cuentacuentos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Narramos un cuento ante un curso de Primaria aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre la palabra como patrimonio de la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Valora la tradición oral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica las técnicas de narración oral.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Narra cuentos ante el público.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ESCENOTECNIA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Trabajamos en el escenario del colegio con estructura y división del escenario, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: estructura y división del escenario','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Preparamos los elementos técnicos de una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el trabajo técnico que sostiene la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida los equipos y materiales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la escenotecnia trabajada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Prepara elementos técnicos de una escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ESCENOTECNIA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Trabajamos en el escenario del colegio con manejo e instalación de luces y sonido, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: manejo e instalación de luces y sonido','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Preparamos los elementos técnicos de una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el trabajo técnico que sostiene la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida los equipos y materiales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la escenotecnia trabajada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Prepara elementos técnicos de una escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ESCENOTECNIA VII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Trabajamos en el escenario del colegio con maquillaje y vestuario, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: maquillaje y vestuario: historia y diseño','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Preparamos los elementos técnicos de una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el trabajo técnico que sostiene la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida los equipos y materiales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la escenotecnia trabajada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Prepara elementos técnicos de una escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ESCENOTECNIA VIII' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Trabajamos en el escenario del colegio con utilería, escenografía y composición escénica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: utilería, escenografía y composición escénica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Preparamos los elementos técnicos de una escena aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el trabajo técnico que sostiene la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida los equipos y materiales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la escenotecnia trabajada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Prepara elementos técnicos de una escena.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '5°' AND trimestre = 3
     AND titulo = 'GÉNEROS ALTERNATIVOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Construimos títeres con material reciclado, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: construcción y manipulación de títeres','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una función de títeres aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el títere como teatro para todos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Expresa su creatividad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la construcción y manipulación de títeres.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Presenta funciones de títeres.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ESCRITURA CREATIVA Y GRAMÁTICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Escribimos diálogos breves a partir de una situación de la vida diaria, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: escritura creativa y gramática','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Escribimos una escena teatral corregida aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre la claridad al escribir','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Cuida la corrección de su escritura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica las normas gramaticales y recursos creativos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Escribe escenas teatrales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 3
     AND titulo = 'DRAMATURGIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Analizamos la estructura dramática de una obra breve, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: elementos del drama, analogía teatral y progresión dramática','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Escribimos una obra breve con conflicto y desenlace aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre las historias que queremos contar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Expresa ideas con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica los elementos de la dramaturgia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Escribe obras breves.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 3
     AND titulo = 'DIRECCIÓN TEATRAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Planificamos en grupo un espectáculo con roles y cronograma, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: planificación y creación de espectáculos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Dirigimos y presentamos un espectáculo breve aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Evaluamos el trabajo del equipo y la dirección','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Lidera con respeto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la planificación de un espectáculo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Dirige un espectáculo breve.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Teatro' AND grado = '6°' AND trimestre = 3
     AND titulo = 'TALLER DE INVESTIGACIÓN DEL TEATRO BOLIVIANO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Teatro',c,'Práctica','Investigamos autores y grupos de teatro boliviano, para {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Teoría','Estudiamos {tema}: teatro boliviano y sus interpretaciones','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Producción','Presentamos una escena de autor boliviano con su investigación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'Valoración','Reflexionamos sobre el aporte del teatro boliviano','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Teatro',c,'SER','Valora el teatro boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'SABER','Explica la historia del teatro boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Teatro',c,'HACER','Investiga y representa teatro boliviano.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 2
     AND titulo = 'COMERCIALIZACIÓN DE LA MADERA Y METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Visitamos un aserradero o barraca y anotamos cómo se vende la madera y el metal, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: formas de venta y cubicación de la madera','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Calculamos la cubicación y el precio de un lote de madera aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el comercio justo de los materiales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Actúa con honestidad en la compra y venta.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la cubicación y la venta de madera.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Cubica y calcula precios de madera.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A LA CARPINTERÍA EN MADERA Y METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Recorremos el taller y reconocemos sus espacios, herramientas y productos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: importancia y campos de la carpintería en madera y metal','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos un croquis del taller con sus áreas de trabajo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el oficio de carpintero en nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Valora el oficio de la carpintería.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la importancia de la carpintería.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Elabora el croquis del taller.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 2
     AND titulo = 'LA MADERA Y SUS DERIVADOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Observamos cortes de distintas maderas y sus anillos, vetas y nudos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: estructura, composición y propiedades de la madera y sus derivados','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos un muestrario de maderas con sus propiedades aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el uso responsable de los bosques','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Valora el uso responsable de la madera.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la estructura y las propiedades de la madera.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Elabora un muestrario de maderas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 2
     AND titulo = 'DIBUJO TÉCNICO APLICADO EN MADERA Y METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Usamos escuadras, compás y escalímetro para trazar piezas sencillas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: instrumentos de precisión y normas del dibujo técnico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Dibujamos las vistas de una pieza de mueble aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre la precisión como base del buen trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Trabaja con orden y precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica los instrumentos y normas del dibujo técnico.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Dibuja vistas de piezas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 2
     AND titulo = 'UNIONES Y ENSAMBLES EN MADERA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Trazamos y cortamos ensambles a media madera y de caja y espiga, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: ensambles simples y compuestos y sus clases','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos un muestrario de uniones y ensambles aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos la exactitud de nuestros ensambles','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Muestra paciencia y precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica las clases de ensambles.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Elabora ensambles en madera.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 2
     AND titulo = 'TRATAMIENTO DE LA MADERA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Secamos e inmunizamos piezas de madera con métodos naturales y químicos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: secado, preservación e inmunización de la madera','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos una ficha del tratamiento aplicado a un lote de madera aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el manejo seguro de los preservantes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Usa los productos químicos con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica los métodos de tratamiento de la madera.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Aplica tratamientos a la madera.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 2
     AND titulo = 'PLANCHA LISA Y PERFILES DE METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Medimos planchas y perfiles del taller e identificamos sus tipos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: medidas de plancha lisa y tipos de perfiles, angulares y tubos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos un cuadro de perfiles metálicos y sus usos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el ahorro de material al cortar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cuida y ahorra los materiales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Clasifica planchas y perfiles metálicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Mide e identifica perfiles metálicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 3
     AND titulo = 'CILINDRADO DE PLANCHAS Y PERFILES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Cilindramos plancha lisa y tubos con la cilindradora del taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: cilindrado de planchas, tubos y perfiles','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos una pieza cilindrada para un mueble aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el uso seguro de la cilindradora','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el proceso de cilindrado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Cilindra planchas y perfiles.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 3
     AND titulo = 'TECNOLOGÍA DE LAS MÁQUINAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Reconocemos las partes y los riesgos de cada máquina del taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: concepto, partes de las máquinas y normas de seguridad','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos fichas técnicas de las máquinas del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre la prevención de accidentes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica las partes y el uso de las máquinas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Elabora fichas técnicas de máquinas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 3
     AND titulo = 'TECNOLOGÍA DE LAS HERRAMIENTAS Y NORMAS DE SEGURIDAD INDUSTRIAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Clasificamos las herramientas de golpe, aserrado, sujeción y cepillado, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: herramientas manuales y normas de seguridad industrial','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Organizamos un tablero de herramientas con su uso seguro aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el cuidado de las herramientas comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cuida las herramientas del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Clasifica herramientas y normas de seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Usa herramientas manuales con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 3
     AND titulo = 'MÁQUINAS PORTÁTILES PARA MADERA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Practicamos cortes con sierra circular, caladora y router bajo supervisión, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: sierra circular, caladora, cepillo eléctrico y router','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos una pieza con cortes de máquinas portátiles aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos el uso seguro de cada máquina','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el uso de las máquinas portátiles para madera.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Opera máquinas portátiles para madera.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '4°' AND trimestre = 3
     AND titulo = 'MÁQUINAS PORTÁTILES PARA METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Practicamos con amoladora, taladro y soldadura de punto bajo supervisión, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: amoladora, taladro, arco eléctrico portátil y soldadura de punto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos una pieza metálica unida con soldadura de punto aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre la protección personal al soldar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Usa siempre su equipo de protección.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el uso de las máquinas portátiles para metal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Opera máquinas portátiles para metal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 1
     AND titulo = 'TRANSFORMACIÓN DE LA MATRIZ PRODUCTIVA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Identificamos la cadena productiva de la madera y el metal en nuestra región, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: cadena productiva y sectores que generan ingresos y empleo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos un esquema de la cadena productiva local aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre producir con valor agregado en Bolivia','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Valora la producción nacional.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la cadena productiva.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Representa la cadena productiva local.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 1
     AND titulo = 'CUBICACIONES I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Medimos tablas y listones del taller y aplicamos la fórmula de cubicación, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: fórmula de cubicación y su aplicación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Cubicamos el material de un mueble pequeño aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el cálculo exacto para no desperdiciar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Trabaja con exactitud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la fórmula de cubicación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Cubica material de madera.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 1
     AND titulo = 'SEGURIDAD INDUSTRIAL Y MANTENIMIENTO I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Revisamos las máquinas y señalizamos los riesgos del taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: seguridad industrial, normas y mantenimiento correctivo y preventivo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos un plan de mantenimiento preventivo del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el cuidado de la vida en el trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la seguridad y el mantenimiento.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Elabora un plan de mantenimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 1
     AND titulo = 'TALLER DE MÁQUINAS INDUSTRIALES PARA MADERA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Operamos sierra sin fin, tupí y cepilladora con supervisión, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: máquinas industriales para madera y su manejo seguro','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos piezas escuadradas y cepilladas para un mueble aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos el uso seguro de las máquinas industriales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica las máquinas industriales para madera.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Opera máquinas industriales para madera.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ARITMÉTICA Y GEOMETRÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Calculamos áreas y volúmenes de piezas reales del taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: regla de tres, áreas, volúmenes y triángulos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Resolvemos problemas de cálculo de material de un mueble aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre la matemática en el oficio','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Trabaja con orden.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Aplica la aritmética y la geometría al taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Calcula áreas y volúmenes de piezas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 2
     AND titulo = 'TALLER DE MÁQUINAS INDUSTRIALES PARA METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Practicamos soldadura de arco y oxiacetileno con equipo de protección, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: arco eléctrico, soldadura oxiacetileno y soldadora de punto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos una estructura metálica soldada aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre la protección al soldar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Usa siempre su equipo de protección.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica los tipos de soldadura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Suelda estructuras metálicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 2
     AND titulo = 'COSTOS Y PRESUPUESTOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Calculamos el material y la mano de obra de un mueble, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: cubicación, cálculo de material, mano de obra y presupuesto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos el presupuesto de un mueble para un cliente aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el precio justo del trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Actúa con honestidad en los presupuestos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la elaboración de presupuestos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Elabora presupuestos de muebles.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MANEJO DE MÁQUINAS PORTÁTILES, MAQUINARIA Y HERRAMIENTAS MANUALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Combinamos máquinas portátiles, industriales y herramientas manuales en una tarea, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: manejo integrado de máquinas y herramientas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos una pieza que requiere varias máquinas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos la organización de nuestro trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el manejo integrado de máquinas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Combina máquinas y herramientas en una tarea.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 2
     AND titulo = 'PRÁCTICA DE TALLER CONSTRUCCIÓN DE MUEBLE EN PLANCHA LISA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Trazamos, cortamos y picamos ángulos en plancha lisa, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: trazado, corte y doblado de plancha lisa','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Construimos un mueble pequeño en plancha lisa aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos el acabado de nuestro mueble','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cuida la calidad de su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el proceso de construcción en plancha.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Construye muebles en plancha lisa.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MATERIALES AUXILIARES DE TRABAJO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Probamos colas, pegamentos y lijas de distintos números en retazos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: colas, pegamentos, lijas y otros materiales auxiliares','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos un cuadro de materiales auxiliares y su uso aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el uso adecuado de los materiales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Usa los materiales con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica los materiales auxiliares.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Selecciona materiales auxiliares adecuados.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 2
     AND titulo = 'DIBUJO TÉCNICO ESPECIALIZADO I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Dibujamos vistas, cortes y perspectivas de muebles, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: dibujo técnico especializado de muebles','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos el plano de un mueble con sus vistas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el plano como lenguaje del oficio','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Trabaja con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica las vistas, cortes y perspectivas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Dibuja planos de muebles.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 2
     AND titulo = 'DISEÑO Y LECTURA DE PLANOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Leemos planos de muebles a distintas escalas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: escalas, diseño y lectura de planos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Diseñamos el mueble del proyecto anual con su plano aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre diseñar para las necesidades del usuario','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Valora la creatividad en el diseño.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica las escalas y la lectura de planos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Diseña y lee planos de muebles.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 3
     AND titulo = 'TÉCNICAS DE ACABADO EN MADERA Y PROCESO DE APLICACIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Aplicamos tintes y barnices en piezas de prueba, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: barnices, tintes y su proceso de aplicación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Damos acabado a un mueble del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el uso seguro de solventes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Usa los productos con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica las técnicas de acabado en madera.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Aplica acabados en madera.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 3
     AND titulo = 'TÉCNICAS DE ACABADO EN METAL Y PROCESO DE APLICACIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Amolamos, limpiamos y pintamos estructuras metálicas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: amolado, limado, limpieza y pintado de estructuras','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Damos acabado a una estructura metálica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos la calidad del acabado','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cuida la calidad de su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica las técnicas de acabado en metal.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Aplica acabados en metal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '5°' AND trimestre = 3
     AND titulo = 'PRÁCTICA DE TALLER' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Ejecutamos las etapas del proyecto anual en el taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: ejecución y proceso de trabajo del proyecto anual','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Avanzamos el mueble del proyecto anual con su registro aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos el avance del proyecto con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple sus tareas con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica las etapas del proyecto anual.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Ejecuta su proyecto en el taller.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 1
     AND titulo = 'SEGURIDAD INDUSTRIAL Y MANTENIMIENTO II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Realizamos el mantenimiento de las máquinas del taller con su registro, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: seguridad laboral y mantenimiento de máquinas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos el registro de mantenimiento del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre la prevención como hábito','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el mantenimiento de máquinas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Realiza el mantenimiento de máquinas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 1
     AND titulo = 'CONTROL DE CALIDAD DE MUEBLES EN MADERA Y METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Revisamos muebles del taller con una lista de control de calidad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: sistema de gestión de calidad ISO 9001','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos una ficha de control de calidad para muebles aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre la calidad como respeto al cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cuida la calidad de su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la gestión de calidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Evalúa la calidad de muebles.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ELABORACIÓN Y GESTIÓN DE PROYECTOS SOCIOPRODUCTIVOS EN MADERA Y METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Identificamos con la comunidad una necesidad de mobiliario, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: objetivos, planteamiento y estructura del proyecto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos el perfil de un proyecto de mobiliario comunitario aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el aporte del taller a la comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Trabaja en comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la estructura de un proyecto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Elabora el perfil de un proyecto.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 1
     AND titulo = 'MANTENIMIENTO DE HERRAMIENTAS AFILADO DE ACCESORIOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Afilamos y triscamos sierras y formones, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: mantenimiento, afilado y triscado de herramientas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Dejamos en buen estado un juego de herramientas del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el cuidado de las herramientas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cuida las herramientas comunes.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el afilado y el triscado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Afila y mantiene herramientas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 1
     AND titulo = 'TECNOLOGÍA DE LAS MÁQUINAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Elegimos la máquina adecuada para cada proceso de un mueble, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: aplicación específica de cada máquina y su seguridad','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos la hoja de proceso de un mueble con sus máquinas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos el uso eficiente y seguro de las máquinas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la aplicación de cada máquina.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Elabora hojas de proceso.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 1
     AND titulo = 'CUBICACIONES II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Cubicamos el material del proyecto de grado con la fórmula abreviada, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: fórmula de cubicación abreviada y su uso','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos la planilla de cubicación del proyecto aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el ahorro de material','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Trabaja con exactitud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la cubicación abreviada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Cubica el material de un proyecto.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 2
     AND titulo = 'PROCESO DE INSTALACIÓN DE HERRAJES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Colocamos bisagras, correderas y chapas en muebles, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: herramientas eléctricas y colocación de herrajes','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Instalamos los herrajes del mueble del proyecto aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos el funcionamiento de los herrajes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cuida la calidad de su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la instalación de herrajes.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Instala herrajes en muebles.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 2
     AND titulo = 'DIBUJO TÉCNICO ESPECIALIZADO II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Dibujamos despieces y detalles constructivos de muebles, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: dibujo técnico especializado: despieces y detalles','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos el despiece completo del mueble del proyecto aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el plano como guía del trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Trabaja con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el despiece y los detalles.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Dibuja despieces de muebles.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 2
     AND titulo = 'LECTURA DE PLANOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Interpretamos escalas y medidas en planos reales de muebles, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: interpretación de escalas y aplicaciones','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Explicamos al curso un plano y su proceso de fabricación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre la comunicación técnica','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Comunica con claridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Interpreta escalas en planos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Lee e interpreta planos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 2
     AND titulo = 'PRÁCTICA DE TALLER' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Iniciamos el trabajo de grado con el plano y el despiece, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: inicio del proyecto de grado y su planificación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Avanzamos la estructura del mueble del proyecto de grado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos el cronograma del proyecto','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cumple su cronograma.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la planificación del proyecto de grado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Ejecuta su proyecto de grado.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 2
     AND titulo = 'DISEÑO DE PROYECTO DE TRABAJO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Elaboramos croquis y plano de trabajo del mueble del proyecto, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: croquis, plano de trabajo, despiece, cálculo de materiales y presupuesto','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Presentamos el diseño completo del proyecto aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre diseñar con creatividad y sentido','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Valora la creatividad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica las partes de un diseño de proyecto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Diseña su proyecto de trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 2
     AND titulo = 'PROCESO DE CONSTRUCCIÓN DE MUEBLE EN MADERA Y METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Comparamos muebles macizos y enchapados del taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: muebles macizos, enchapados y mixtos y su proceso','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Construimos un mueble que combina madera y metal aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos la calidad del mueble terminado','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Cuida la calidad de su trabajo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el proceso de construcción de muebles.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Construye muebles en madera y metal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 3
     AND titulo = 'APLICACIÓN DE NUEVAS TECNOLOGÍAS DERIVADOS DE LA MADERA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Trabajamos con venesta, MDF y placas enchapadas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: derivados de la madera y nuevas tecnologías','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Elaboramos una pieza con un derivado de la madera aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre el aprovechamiento de los recursos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Valora el uso eficiente de los recursos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica los derivados de la madera.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Trabaja con derivados de la madera.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 3
     AND titulo = 'TRATAMIENTO SUPERFICIAL DE LA MADERA, TÉCNICAS DE DIFERENTES ACABADOS EN MADERA Y METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Aplicamos fondos, selladores, barniz, laca y craquelado, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: tipos de acabados, fondos, barnizado y laqueado','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Damos el acabado final al mueble del proyecto aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos el acabado con una rúbrica','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Usa los productos con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica los tipos de acabado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Aplica acabados finales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 3
     AND titulo = 'TRATAMIENTO Y RESTAURACIÓN DE METALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Masillamos, lijamos y pintamos piezas metálicas deterioradas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: masillado, chapería, lijado y pintado de metales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Restauramos un mueble metálico del colegio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Reflexionamos sobre restaurar en vez de desechar','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Valora la reutilización.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica la restauración de metales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Restaura piezas metálicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Carpintería en Madera y Metal' AND grado = '6°' AND trimestre = 3
     AND titulo = 'PRÁCTICA DE TALLER' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'Práctica','Terminamos el mueble del proyecto de grado y su informe, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Teoría','Estudiamos {tema}: cierre del proyecto de grado y su presentación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Producción','Presentamos el mueble del proyecto de grado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'Valoración','Evaluamos nuestro proceso formativo en el taller','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Carpintería en Madera y Metal',c,'SER','Asume su trabajo con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'SABER','Explica el proceso del proyecto de grado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Carpintería en Madera y Metal',c,'HACER','Presenta su proyecto de grado.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '4°' AND trimestre = 2
     AND titulo = 'CONSTRUCCIONES CIVILES I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Visitamos una obra cercana y anotamos tipos de trabajo y roles, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de construcción civil, roles y responsabilidades','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos un organigrama de una obra aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la responsabilidad en la construcción','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de construcción y sus roles.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Describe la organización de una obra.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MATERIALES DE CONSTRUCCIÓN CIVIL I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Recolectamos muestras de materiales de construcción de la zona, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: evolución, clasificación y tipos de materiales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos un muestrario de materiales aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre los materiales locales y su valor','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Valora los materiales locales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Clasifica los materiales de construcción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora un muestrario de materiales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '4°' AND trimestre = 3
     AND titulo = 'DIBUJO TÉCNICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Dibujamos la planta de una habitación con simbología arquitectónica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: dibujo arquitectónico, simbología, emplazamiento y plano de cimentación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Dibujamos el plano de una vivienda sencilla aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la precisión del plano','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la simbología arquitectónica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Dibuja planos arquitectónicos sencillos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ARITMÉTICA Y GEOMETRÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Medimos el aula y calculamos áreas y volúmenes, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: operaciones con enteros y racionales, regla de tres y geometría','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Resolvemos problemas de cálculo de materiales de una pared aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la matemática en la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con orden.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Aplica la aritmética y la geometría a la obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Calcula áreas y volúmenes.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MATEMÁTICA APLICADA A LA CONSTRUCCIÓN CIVIL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Calculamos pendientes y ángulos de una cubierta real, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: álgebra, geometría y trigonometría aplicadas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Resolvemos el cálculo de una escalera o cubierta aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el cálculo exacto en la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con exactitud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Aplica la trigonometría a la construcción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Calcula pendientes y ángulos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'PLÁSTICOS Y POLÍMEROS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos tubos y chapas de PVC y sus usos en obra, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: PVC y chapas plásticas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos una ficha técnica de materiales plásticos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el impacto ambiental de los plásticos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cuida el ambiente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los usos de los plásticos en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora fichas técnicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MORTEROS Y HORMIGONES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Preparamos mortero con distintas dosificaciones, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de morteros y hormigones','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos probetas de mortero y registramos su fraguado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la calidad de la mezcla','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Diferencia morteros y hormigones.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Prepara morteros dosificados.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MATERIALES DE CONSTRUCCIÓN CIVIL II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos propiedades de materiales en pruebas sencillas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: historia, concepto y propiedades de los materiales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos un cuadro comparativo de materiales aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la elección adecuada de materiales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Valora la elección responsable.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica las propiedades de los materiales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Compara materiales de construcción.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'PINTURAS Y BARNICES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Probamos pinturas y barnices sobre muestras de pared y madera, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: clasificación de pinturas y barnices','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Pintamos un muro de prueba con la preparación correcta aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el uso seguro de pinturas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Usa los productos con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Clasifica pinturas y barnices.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Aplica pinturas y barnices.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MATERIALES ORGÁNICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Observamos construcciones con madera, bambú y paja de la región, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: madera, bambú y paja en la construcción','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos una maqueta con materiales orgánicos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la construcción tradicional sostenible','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Valora la construcción tradicional.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los materiales orgánicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Construye maquetas con materiales orgánicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MATERIALES CERÁMICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos ladrillos, tejas y cerámicas de la zona, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: ladrillos, tejas, cerámicas y revestimientos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos una ficha de calidad de ladrillos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la calidad de los materiales','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cuida la calidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los materiales cerámicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Evalúa materiales cerámicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MATERIALES PÉTREOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Clasificamos rocas de la zona por su origen, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: rocas eruptivas, sedimentarias y metamórficas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos un muestrario de piedras de construcción aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la extracción responsable','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cuida el entorno.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Clasifica materiales pétreos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora un muestrario de rocas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'AGREGADOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Tamizamos arena y grava para separar agregados, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: agregado grueso y fino, procedencia e importancia','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos un informe de granulometría aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la calidad de los agregados','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de agregados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Analiza la granulometría.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MATERIALES FERROSOS Y NO FERROSOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos fierro y aluminio en peso, resistencia y oxidación, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: hierro, aluminio y sus usos en obra','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos una ficha de materiales metálicos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la protección contra la corrosión','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cuida los materiales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Diferencia metales ferrosos y no ferrosos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora fichas de metales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CERRAMIENTOS VERTICALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Levantamos un muro de prueba con un aparejo, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de muros y aparejos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Construimos un tramo de muro aplomado y nivelado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Evaluamos la calidad de nuestro muro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de muros y aparejos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Levanta muros con aparejo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CONSTRUCCIONES CIVILES II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Ordenamos las fases de una obra con fotos y planos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: fases del proceso constructivo, herramientas y equipo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el cronograma de una obra pequeña aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la planificación en la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Planifica con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica las fases constructivas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora cronogramas de obra.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'FÍSICA APLICADA A CONSTRUCCIÓN CIVIL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Experimentamos con cargas y apoyos en estructuras sencillas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: la física como ciencia aplicada a la construcción','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos un informe de las pruebas de carga aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la ciencia en la seguridad de las obras','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Valora la ciencia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la física aplicada a la obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Realiza pruebas sencillas de carga.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MEDICIONES Y UNIDADES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Medimos con cinta, nivel y flexómetro y convertimos unidades, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: cantidades, patrones y sistemas de unidades','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos una planilla de mediciones del colegio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la exactitud de las medidas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con exactitud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los sistemas de unidades.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Mide y convierte unidades.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'OBRAS PRELIMINARES: TRAZADO Y REPLANTEO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Replanteamos en el patio los ejes de una vivienda pequeña, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: reconocimiento del terreno, faenas, ejes y replanteo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Replanteamos un plano de ejes a escala real aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Evaluamos la precisión del replanteo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja en equipo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica el trazado y el replanteo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Replantea ejes en el terreno.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ESTRUCTURAS DE HORMIGÓN ARMADO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Armamos la armadura de una columna o zapata a escala, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: zapatas, columnas, vigas, materiales y herramientas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos una maqueta de estructura de hormigón armado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la seguridad estructural','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los elementos de hormigón armado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Arma elementos estructurales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'EXCAVACIONES Y CIMENTACIONES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos tipos de cimentación en maquetas y fotos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de excavación y de cimentación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el plano de cimentación de una vivienda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la importancia del suelo firme','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de cimentación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Dibuja planos de cimentación.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'VECTORES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Representamos fuerzas en una estructura con vectores, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: vectores, escalares y operaciones vectoriales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Resolvemos ejercicios de fuerzas en elementos de obra aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la física en la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con orden.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica las operaciones con vectores.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Resuelve problemas con vectores.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CERRAMIENTOS HORIZONTALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos losas llenas y alivianadas en maquetas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de cerramientos horizontales y losas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos una maqueta de losa aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la seguridad de las losas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de losas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Construye maquetas de losas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ESTÁTICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Experimentamos el equilibrio de fuerzas con pesas y cuerdas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: leyes de Newton, fuerza y masa','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Resolvemos problemas de equilibrio de elementos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el equilibrio en las estructuras','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con orden.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica las leyes de Newton.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Resuelve problemas de estática.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'SOBRECIMIENTOS E IMPERMEABILIZACIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Aplicamos una impermeabilización en un sobrecimiento de prueba, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de sobrecimientos e impermeabilización','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el detalle constructivo de un sobrecimiento aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la prevención de humedad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cuida la calidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la impermeabilización.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Aplica impermeabilización.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CUBIERTAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos cubiertas de calamina, teja y losa en la zona, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de cubierta, materiales y herramientas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos una maqueta de cubierta con su pendiente aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la cubierta adecuada al clima','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Valora soluciones según el clima.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de cubierta.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Construye maquetas de cubiertas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 3
     AND titulo = 'INTERPRETACIÓN DE PLANOS TÉCNICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Leemos planos estructurales, sanitarios y eléctricos reales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: simbología, normas y tipos de planos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Explicamos al curso un juego de planos de una vivienda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el plano como lenguaje de la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Comunica con claridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Interpreta planos técnicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Lee planos de obra.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 3
     AND titulo = 'DIBUJO ARQUITECTÓNICO COMPUTARIZADO AUTOCAD (2D)' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Dibujamos en AutoCAD la planta del aula, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: herramientas de dibujo y comandos de AutoCAD','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Dibujamos en AutoCAD el plano de una vivienda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la tecnología en el diseño','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Usa la tecnología con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los comandos de AutoCAD.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Dibuja planos en AutoCAD.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '5°' AND trimestre = 3
     AND titulo = 'METODOLOGÍA DE INVESTIGACIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Identificamos un problema constructivo de la comunidad para investigar, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: características y tipos de investigación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el perfil de una investigación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre investigar para resolver problemas','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Valora la investigación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de investigación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora un perfil de investigación.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'CONSTRUCCIONES CIVILES III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Analizamos la documentación de una obra real, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: sistemas de trabajo y estudio de la documentación de obra','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos la carpeta técnica de una obra pequeña aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el orden documental en la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con orden.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la documentación de obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora carpetas técnicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'CIELOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos cielos falsos de yeso, placa y madera, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de cielo raso y su instalación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Instalamos un tramo de cielo falso de prueba aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Evaluamos el acabado del cielo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de cielo raso.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Instala cielos falsos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ESPECIFICACIONES TÉCNICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Redactamos la especificación de un ítem de obra, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: identificación, descripción y proceso constructivo de un ítem','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos especificaciones técnicas de una vivienda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la claridad en las especificaciones','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Comunica con claridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica las especificaciones técnicas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Redacta especificaciones técnicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ANÁLISIS DE PRECIOS UNITARIOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Calculamos el precio unitario de un metro cuadrado de muro, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: materiales, mano de obra, herramientas y rendimientos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el análisis de precios unitarios de tres ítems aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el precio justo en la obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Actúa con honestidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica el análisis de precios unitarios.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Calcula precios unitarios.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'PINTURA Y TEXTURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Preparamos superficies y aplicamos texturas en un muro de prueba, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: preparación de superficies, pinturas y texturas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Pintamos y texturizamos un ambiente del colegio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Evaluamos el acabado del trabajo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cuida la calidad del acabado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica las técnicas de pintura y textura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Aplica pinturas y texturas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'SISTEMAS DE CONTROL MEDIANTE APLICACIÓN INFORMÁTICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Elaboramos en hoja electrónica una planilla de precios, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: planilla electrónica, precios unitarios, presupuesto y diagramas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos en la computadora el presupuesto y cronograma de una obra aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la tecnología en el control de obra','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Usa la tecnología con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica el control informático de obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora presupuestos en hoja electrónica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'REVOQUES Y ENLUCIDOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Aplicamos revoque interior y exterior en un muro de prueba, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: revoques interiores, exteriores y molduras','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Revocamos un tramo de muro aplomado aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Evaluamos la calidad del revoque','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de revoque.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Aplica revoques y enlucidos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'CÓMPUTOS MÉTRICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Medimos y cubicamos ítems de una vivienda en planos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: identificación de ítems, cubicación y planillas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos la planilla de cómputos métricos de una vivienda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la exactitud en los cómputos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con exactitud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los cómputos métricos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora planillas de cómputos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'PRESUPUESTO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos presupuestos por comparación y por precios unitarios, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: presupuesto por comparación y por análisis de precios unitarios','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el presupuesto completo de una vivienda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la transparencia con el cliente','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Actúa con transparencia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de presupuesto.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora presupuestos de obra.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 1
     AND titulo = 'REVESTIMIENTOS DE PISOS Y MUROS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Colocamos cerámica en un tramo de piso o muro de prueba, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de revestimiento y su colocación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Revestimos un espacio con cerámica nivelada aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Evaluamos el acabado del revestimiento','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cuida la calidad del acabado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los tipos de revestimiento.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Coloca revestimientos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 2
     AND titulo = 'CARPINTERÍA EN MADERA, ALUMINIO, METAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Medimos vanos y comparamos puertas y ventanas de distintos materiales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: marcos, puertas, ventanas, protección y quincallería','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Instalamos un marco o ventana de prueba aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Evaluamos el funcionamiento de la carpintería instalada','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la carpintería de obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Instala marcos y ventanas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 2
     AND titulo = 'HIDROSTÁTICA E HIDRODINÁMICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Medimos presión y caudal en la red de agua del colegio, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: propiedades de los fluidos, presión y caudal','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Resolvemos el cálculo de un tanque de agua aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el uso responsable del agua','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Usa el agua con responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la hidrostática y la hidrodinámica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Calcula presión y caudal.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 2
     AND titulo = 'INSTALACIONES SANITARIAS Y ELÉCTRICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Trazamos la instalación sanitaria y eléctrica de un baño en plano, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: simbología sanitaria y eléctrica y dimensiones mínimas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos los planos de instalaciones de una vivienda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la seguridad en las instalaciones','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la simbología de instalaciones.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Dibuja planos de instalaciones.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 2
     AND titulo = 'COMPOSICIÓN Y EQUILIBRIO DE SISTEMAS DE FUERZA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Analizamos el equilibrio de una viga con apoyos en maqueta, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: estática de la partícula y del cuerpo rígido, grados de libertad y vínculos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Resolvemos el equilibrio de sistemas de fuerzas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la seguridad estructural','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con orden.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica el equilibrio de sistemas de fuerzas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Resuelve sistemas de fuerzas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ESTRUCTURAS ISOSTÁTICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Calculamos reacciones de una viga simple, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: sistemas isostáticos y momentos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Resolvemos estructuras isostáticas de obra aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el cálculo como garantía de seguridad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con exactitud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica las estructuras isostáticas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Calcula reacciones y momentos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 2
     AND titulo = 'FUERZAS CORTANTES, NORMALES Y MOMENTOS FLECTORES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Dibujamos diagramas de cortante y momento de una viga, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: momento de un par, fuerzas cortantes, normales y momentos flectores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos los diagramas de una viga de obra aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el diseño estructural seguro','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con exactitud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica cortantes y momentos flectores.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Dibuja diagramas de esfuerzos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 3
     AND titulo = 'MATERIALES COMPONENTES DEL HORMIGÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos cementos y agregados disponibles en la zona, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: cementos, su clasificación y propiedades','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos un cuadro de componentes del hormigón aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la calidad del hormigón','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cuida la calidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los componentes del hormigón.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Selecciona componentes del hormigón.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 3
     AND titulo = 'ENSAYOS DEL HORMIGÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Realizamos el ensayo de asentamiento y moldeamos probetas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: ensayos del hormigón fresco y endurecido','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el informe de ensayos de hormigón aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el control de calidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los ensayos del hormigón.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Realiza ensayos de hormigón.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 3
     AND titulo = 'PREPARACIÓN PUESTA EN OBRA Y CURADO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Preparamos, vaciamos y curamos un elemento de hormigón, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: preparación, transporte, colocación y curado del hormigón','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Vaciamos y curamos un elemento de prueba aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Evaluamos el curado del elemento','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cumple las normas de seguridad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la puesta en obra del hormigón.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Prepara y cura hormigón.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 3
     AND titulo = 'ENSAYO DEL CEMENTO Y AGREGADOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Realizamos ensayos de consistencia y fraguado del cemento, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: peso específico, consistencia y tiempo de fraguado','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el informe de ensayos de cemento y agregados aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la precisión en el laboratorio','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica los ensayos de cemento y agregados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Realiza ensayos de laboratorio.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 3
     AND titulo = 'CONTROL DE CALIDAD EN OBRA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Revisamos una obra con una lista de control de calidad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: control de calidad en obra','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el plan de control de calidad de una obra aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la calidad como responsabilidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Cuida la calidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica el control de calidad en obra.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Elabora planes de control de calidad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 3
     AND titulo = 'DOSIFICACIÓN DE MEZCLAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Calculamos la dosificación de un hormigón para una resistencia, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: resistencia media y relación agua/cemento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Dosificamos y preparamos una mezcla de prueba aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre el cálculo exacto en la mezcla','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con exactitud.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la dosificación de mezclas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Dosifica mezclas de hormigón.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 3
     AND titulo = 'PROPIEDADES DEL HORMIGÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Comparamos hormigón fresco y endurecido en pruebas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: tipos de hormigón y propiedades en estado fresco y endurecido','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos un cuadro de propiedades del hormigón aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre la durabilidad de las obras','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Valora la durabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica las propiedades del hormigón.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Evalúa propiedades del hormigón.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Construcción Civil' AND grado = '6°' AND trimestre = 3
     AND titulo = 'NOCIONES DE MECÁNICA DE SUELOS Y ENSAYOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'Práctica','Tomamos muestras de suelo y realizamos ensayos sencillos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Teoría','Estudiamos {tema}: nociones de mecánica de suelos y sus ensayos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Producción','Elaboramos el informe del suelo de un terreno aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'Valoración','Reflexionamos sobre conocer el suelo antes de construir','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Construcción Civil',c,'SER','Trabaja con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'SABER','Explica la mecánica de suelos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Construcción Civil',c,'HACER','Realiza ensayos de suelo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MAGNITUDES ELÉCTRICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Medimos tensión, corriente y resistencia en circuitos sencillos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: cargas eléctricas, tensión, intensidad y resistencia','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos una tabla de mediciones y aplicamos la Ley de Ohm aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica las magnitudes eléctricas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Mide magnitudes eléctricas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'HERRAMIENTAS BÁSICAS DEL ELECTRICISTA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Reconocemos y usamos alicates, destornilladores y probadores, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: herramientas básicas del electricista y su uso seguro','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Armamos el kit de herramientas con fichas de uso aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica el uso de las herramientas del electricista.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Usa herramientas eléctricas con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MEDIDAS ELÉCTRICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Medimos con multímetro y anotamos los errores de lectura, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: generalidades y errores en las medidas eléctricas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos un informe de mediciones con su error aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica los errores en las medidas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Mide con multímetro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'BATERÍAS Y ACUMULADORES ACIDO DE PLOMO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Revisamos una batería, medimos su voltaje y su electrolito, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: partes y funcionamiento de las baterías de plomo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos el protocolo de mantenimiento de una batería aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica el funcionamiento de las baterías.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Mantiene baterías con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ENERGÍAS ALTERNATIVAS Y SU TRANSFORMACIÓN A ENERGÍA ELÉCTRICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Armamos un pequeño sistema con panel solar y medimos lo que genera, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: energía fotovoltaica, eólica e hidráulica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos una maqueta de energía alternativa aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica las energías alternativas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Construye una maqueta de energía alternativa.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'DIBUJO DE ESPECIALIDAD' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Dibujamos esquemas eléctricos con simbología normalizada, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: normas y simbología eléctrica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Dibujamos el esquema eléctrico de una habitación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la simbología eléctrica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Dibuja esquemas eléctricos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'MAGNETISMO Y ELECTROMAGNETISMO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Construimos un electroimán y observamos el campo magnético, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: imanes, campo magnético y electromagnetismo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos un informe del experimento con electroimán aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica el magnetismo y el electromagnetismo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Construye un electroimán.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'PILAS ELÉCTRICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Armamos pilas caseras y las acoplamos en serie y paralelo, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: partes, funcionamiento y acoplamiento de pilas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Medimos y comparamos los acoplamientos de pilas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica el acoplamiento de pilas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Acopla pilas en serie y paralelo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '5°' AND trimestre = 1
     AND titulo = 'TEORÍA ELECTRÓNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Comparamos conductores y aislantes con un circuito de prueba, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: producción de la electricidad, corriente y conductores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos un cuadro de conductores y aislantes aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la teoría electrónica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Clasifica conductores y aislantes.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '5°' AND trimestre = 1
     AND titulo = 'EMPALMES DE CONDUCTORES ELÉCTRICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Practicamos empalmes sencillos, western y en derivación, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: tipos de empalmes de conductores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos un muestrario de empalmes aislados aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica los tipos de empalme.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Realiza empalmes de conductores.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '5°' AND trimestre = 1
     AND titulo = 'CORRIENTE ALTERNA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Observamos la onda senoidal en un simulador u osciloscopio, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: generación de CA, función senoidal y valores medios','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Resolvemos problemas de valores de corriente alterna aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la corriente alterna.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Calcula valores de corriente alterna.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '5°' AND trimestre = 1
     AND titulo = 'IMPEDANCIA ELÉCTRICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Armamos circuitos RL y RC en simulador, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: circuitos inductivos, capacitivos, RL, RC y RLC','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Calculamos la impedancia de circuitos reales aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la impedancia eléctrica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Calcula impedancias.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '5°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A LAS INSTALACIONES DOMICILIARIAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Revisamos la instalación eléctrica del aula y sus normas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: normas y reglamento de instalaciones domiciliarias','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos un informe del estado de una instalación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica las normas de instalación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Revisa instalaciones eléctricas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '5°' AND trimestre = 2
     AND titulo = 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Montamos en tablero una acometida con su medidor, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: acometidas según NB 777 y contador de energía','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Montamos un circuito domiciliario en tablero de práctica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la norma NB 777.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Monta instalaciones domiciliarias.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ELECTRÓNICA BÁSICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Armamos un rectificador con diodos y condensador, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: resistores, condensadores y rectificadores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Construimos una fuente sencilla de corriente continua aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica los componentes electrónicos básicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Arma circuitos electrónicos básicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ROBÓTICA BÁSICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Programamos un Arduino para encender luces y motores, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: programación de Arduino y componentes de accionamiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Construimos un prototipo automatizado sencillo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la programación con Arduino.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Programa un prototipo con Arduino.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 1
     AND titulo = 'LUMINOTECNIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Medimos la iluminación del aula con un luxómetro o app, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: magnitudes de la luz, fotometría y lámparas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Proponemos la iluminación adecuada de un ambiente aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la luminotecnia.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Calcula la iluminación de un ambiente.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 1
     AND titulo = 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Montamos circuitos derivados de iluminación y tomas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: circuitos derivados, de iluminación y de tomacorrientes','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos el plano y montaje de una vivienda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica los circuitos derivados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Monta circuitos derivados.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 2
     AND titulo = 'MONTAJE Y DESMONTAJE DE MÁQUINAS ELÉCTRICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Desmontamos un motor y registramos sus datos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: toma de datos y mantenimiento de máquinas eléctricas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Elaboramos la ficha de mantenimiento de un motor aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica el mantenimiento de máquinas eléctricas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Desmonta y monta máquinas eléctricas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 2
     AND titulo = 'DOMÓTICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Conectamos sensores y actuadores para automatizar una luz, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: elementos, sensores y actuadores de la domótica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Construimos una maqueta de casa inteligente aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica los componentes de la domótica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Automatiza funciones de una vivienda.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 2
     AND titulo = 'REPARACIÓN DE ARTEFACTOS ELECTRODOMÉSTICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Diagnosticamos planchas y duchas eléctricas con multímetro, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: reparación de artefactos resistivos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Reparamos un artefacto de la comunidad aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la reparación de artefactos resistivos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Repara artefactos resistivos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 2
     AND titulo = 'REPARACIÓN DE ARTEFACTOS INDUCTIVOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Diagnosticamos licuadoras y ventiladores, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: reparación de artefactos inductivos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Reparamos un artefacto inductivo con su informe aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la reparación de artefactos inductivos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Repara artefactos inductivos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 2
     AND titulo = 'MOTORES MONOFÁSICOS Y TRIFÁSICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Identificamos partes y conexiones de motores en simuladores, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: clasificación, partes y funcionamiento de motores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Conectamos un motor y verificamos su giro aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica los motores monofásicos y trifásicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Conecta motores eléctricos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 3
     AND titulo = 'CUADROS DE CONTROL Y PROTECCIÓN INDUSTRIAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Armamos un tablero con interruptores y protecciones, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: tableros eléctricos, elementos y componentes','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Montamos un tablero de distribución de práctica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica los tableros de control.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Monta tableros de protección.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 3
     AND titulo = 'INSTALACIONES INDUSTRIALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Montamos el control de un motor con contactor y relé térmico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: control de motores y selección de protecciones','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Montamos un arranque directo de motor aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica las instalaciones industriales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Monta el control de motores.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electricidad Industrial' AND grado = '6°' AND trimestre = 3
     AND titulo = 'AUTOMATIZACIÓN INDUSTRIAL BÁSICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'Práctica','Armamos circuitos con pulsadores, contactores y temporizadores, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Teoría','Estudiamos {tema}: esquemas eléctricos industriales y automatismos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Producción','Montamos un automatismo industrial sencillo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electricidad Industrial',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'SABER','Explica la automatización básica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electricidad Industrial',c,'HACER','Monta automatismos industriales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'METROLOGÍA Y MEDICIONES ELÉCTRICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Medimos piezas con vernier y circuitos con multímetro, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: metrología, calibrador y mediciones eléctricas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Elaboramos una hoja de mediciones mecánicas y eléctricas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica la metrología.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Mide con vernier y multímetro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'CIRCUITOS ELÉCTRICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Armamos circuitos en serie y paralelo con componentes pasivos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: corriente, voltaje, resistencia y análisis de circuitos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Resolvemos y comprobamos circuitos con mediciones aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica el análisis de circuitos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Arma y mide circuitos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'FÍSICA APLICADA A ELECTROMECÁNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Medimos fuerza, trabajo y potencia en máquinas simples, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: magnitudes, vectores, cinemática, dinámica y trabajo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Resolvemos problemas de máquinas del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica la física aplicada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Resuelve problemas de física aplicada.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'DIBUJO ELECTROMECÁNICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Dibujamos figuras planas y vistas de piezas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: dibujo técnico, geometría y vistas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Dibujamos las vistas de una pieza mecánica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica las normas del dibujo técnico.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Dibuja vistas de piezas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'TECNOLOGÍA MECÁNICA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Practicamos limado y medición en el banco de trabajo, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: condiciones de trabajo, instrumentos y banco','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Elaboramos una pieza limada a medida aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica la tecnología mecánica básica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Trabaja en banco con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MATEMÁTICA APLICADA A ELECTROMECÁNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Resolvemos sistemas y trigonometría con datos de máquinas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: álgebra, sistemas lineales y trigonometría','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Resolvemos un problema técnico del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Aplica la matemática a la electromecánica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Resuelve problemas técnicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'SOLDADURA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Practicamos cordones con soldadura eléctrica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: soldadura eléctrica y sus máquinas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Soldamos una pieza en posición plana aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica la soldadura eléctrica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Suelda piezas con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Montamos un circuito de iluminación en tablero, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: conceptos y herramientas de instalación domiciliaria','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Montamos una instalación domiciliaria de práctica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica las instalaciones domiciliarias.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Monta instalaciones domiciliarias.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ELECTRÓNICA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Armamos circuitos con diodos y LEDs en protoboard, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: simbología, componentes pasivos y diodos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Construimos un circuito electrónico sencillo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica los componentes electrónicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Arma circuitos en protoboard.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'QUÍMICA APLICADA A ELECTROMECÁNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Observamos la corrosión de metales en distintos medios, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: nomenclatura y química de los materiales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Elaboramos un informe de corrosión y protección aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica la química aplicada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Analiza la corrosión de metales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CIENCIA DE LOS MATERIALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Comparamos dureza y resistencia de materiales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: tipos de materiales, utilidad y aplicación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Elaboramos un cuadro de materiales y sus usos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica las propiedades de los materiales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Compara materiales técnicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'INTRODUCCIÓN A LOS TRATAMIENTOS TÉRMICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Templamos y revenimos una pieza de acero, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: materiales metálicos y hornos de tratamiento','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Elaboramos el informe del tratamiento térmico aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica los tratamientos térmicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Aplica tratamientos térmicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ELECTRÓNICA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Armamos circuitos con 555, 4017, TRIAC y SCR, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: circuitos integrados y tiristores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Construimos un secuenciador de luces aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica los circuitos integrados.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Arma circuitos con integrados.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'INTRODUCCIÓN A LAS MÁQUINAS ELÉCTRICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Desarmamos un motor y reconocemos sus partes, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: electromagnetismo y construcción de máquinas eléctricas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Elaboramos una lámina de partes de una máquina eléctrica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica las máquinas eléctricas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Identifica partes de máquinas eléctricas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'INSTALACIONES ELÉCTRICAS INDUSTRIALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Montamos elementos de maniobra y protección, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: elementos de instalaciones industriales','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Montamos un arranque de motor industrial aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica las instalaciones industriales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Monta instalaciones industriales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'TECNOLOGÍA MECÁNICA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Practicamos operaciones básicas en el torno, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: torno, accesorios y herramientas de corte','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Torneamos una pieza sencilla a medida aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica el uso del torno.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Tornea piezas sencillas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'REFRIGERACIÓN BÁSICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Reconocemos los componentes de un refrigerador, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: componentes y dispositivos de la refrigeración','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Diagnosticamos un equipo de refrigeración aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica el ciclo de refrigeración.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Diagnostica equipos de refrigeración.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'DIBUJO ELECTROMECÁNICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Dibujamos planos con normas nacionales e internacionales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: normas y formatos del dibujo técnico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Dibujamos el plano de un equipo electromecánico aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica las normas de dibujo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Dibuja planos electromecánicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'CIRCUITOS ELÉCTRICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Analizamos generadores y acumuladores en circuitos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: elementos, generadores y acumuladores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Resolvemos circuitos mixtos con mediciones aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica los elementos del circuito.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Analiza circuitos mixtos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electromecánica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'SOLDADURA, TECNOLOGÍA Y TALLER ELECTROMECÁNICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electromecánica',c,'Práctica','Practicamos procesos de arco y termoquímicos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Teoría','Estudiamos {tema}: procesos de soldadura y taller electromecánico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Producción','Fabricamos una estructura soldada para el taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electromecánica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'SABER','Explica los procesos de soldadura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electromecánica',c,'HACER','Fabrica estructuras soldadas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A LA ELECTRÓNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Revisamos aparatos de la casa y su electrónica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: historia y campos de la electrónica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Elaboramos una línea de tiempo de la electrónica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica la historia de la electrónica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Elabora una línea de tiempo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MATEMÁTICA APLICADA A ELECTRÓNICA I' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Resolvemos proporciones con valores de circuitos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: proporcionalidad, porcentaje y magnitudes','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Resolvemos problemas de circuitos con proporciones aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Aplica la proporcionalidad a circuitos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Resuelve problemas de circuitos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MANEJO APLICACIÓN DE DISPOSITIVOS MÓVILES O CALCULADORAS PARA LA TECNOLOGÍA ELECTRÓNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Usamos calculadoras y apps para resolver cálculos electrónicos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: uso de calculadoras y dispositivos móviles','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Resolvemos una guía de cálculos con apps aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica el uso de calculadoras técnicas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Usa calculadoras técnicas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'COMPONENTES ELECTRÓNICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Identificamos resistencias, condensadores y diodos en placas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: componentes electrónicos y sus funciones','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Elaboramos un muestrario de componentes aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica la función de cada componente.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Identifica componentes electrónicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'FÍSICA PARA ELECTRÓNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Experimentamos con electrostática y electromagnetismo, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: magnetismo, electrostática y electromagnetismo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Elaboramos el informe de los experimentos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica la física de la electrónica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Realiza experimentos de electricidad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'PRODUCTO TECNOLÓGICO CON ELECTROIMÁN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Armamos un relé y una cerradura eléctrica sencilla, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: relés y cerraduras eléctricas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Construimos un prototipo con electroimán aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica el funcionamiento del relé.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Construye un prototipo con relé.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MATEMÁTICA APLICADA A ELECTRÓNICA II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Resolvemos circuitos con números complejos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: álgebra lineal, números complejos y geometría analítica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Resolvemos una guía de problemas de circuitos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Aplica números complejos a circuitos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Resuelve circuitos con complejos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ANÁLISIS DE CIRCUITOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Medimos circuitos en serie, paralelo y mixtos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: definiciones, unidades y tipos de circuitos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Comparamos cálculos y mediciones de circuitos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica el análisis de circuitos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Analiza circuitos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'ELECTRÓNICA ANALÓGICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Armamos un amplificador con transistor, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: diodo, transistor bipolar y amplificadores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Construimos un amplificador sencillo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica la electrónica analógica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Arma circuitos analógicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'PRODUCTO DE CIRCUITOS ANALÓGICOS BÁSICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Armamos un generador de onda con NE555, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: generador de onda cuadrada y amplificador de audio','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Construimos un circuito analógico funcional aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica los circuitos analógicos básicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Construye circuitos analógicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'INSTRUMENTOS Y COMPONENTES ELECTRÓNICOS PARA LA PRODUCCIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Usamos multímetro y osciloscopio en circuitos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: unidades e instrumentos de medida en electrónica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Elaboramos fichas de uso de los instrumentos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica los instrumentos de medida.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Usa instrumentos electrónicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'PRODUCTO TECNOLÓGICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Armamos una fuente regulable de 0 a 30 V, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: fuentes regulable y simétrica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Construimos una fuente de alimentación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica las fuentes de alimentación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Construye fuentes de alimentación.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ELECTRÓNICA DIGITAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Probamos compuertas lógicas en protoboard, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: sistemas de numeración, códigos y lógica digital','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Armamos un circuito lógico sencillo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica la electrónica digital.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Arma circuitos digitales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'PRODUCTO DE CIRCUITOS DIGITAL BÁSICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Armamos un semáforo y un decodificador a 7 segmentos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: semáforo y decodificador BCD','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Construimos un semáforo electrónico aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica los circuitos digitales básicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Construye circuitos digitales.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'PROGRAMACIÓN APLICADO A ELECTRÓNICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Programamos un microcontrolador con estructuras básicas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: algoritmos, lenguajes y estructuras de programación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Programamos un circuito que responde a sensores aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica la programación aplicada.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Programa microcontroladores.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'MATEMÁTICA APLICADA A ELECTRÓNICA III' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Modelamos un circuito RC con ecuaciones diferenciales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: ecuaciones diferenciales y transformada de Laplace','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Resolvemos el comportamiento de un circuito RC aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Aplica ecuaciones diferenciales.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Resuelve modelos de circuitos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'ANÁLISIS DE CIRCUITOS II' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Analizamos circuitos de corriente alterna con fasores, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: ondas senoidales y análisis fasorial','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Resolvemos circuitos de alterna aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica el análisis fasorial.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Analiza circuitos de alterna.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'INSTALACIONES ELÉCTRICAS SIMBOLOGÍA ELÉCTRICA SISTEMAS DE BAJA, MEDIA Y ALTA TENSIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Revisamos instalaciones con la norma NB 777, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: norma NB 777, cableado y sistemas de tensión','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Dibujamos el plano eléctrico de una vivienda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica la norma NB 777.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Dibuja planos eléctricos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'MANTENIMIENTO CORRECTIVO Y PREVENTIVO DE ELECTRÓNICOS PARA LA COMUNIDAD' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Ensamblamos y reparamos computadoras y equipos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: mantenimiento y reparación de equipos electrónicos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Realizamos una feria de reparación para la comunidad aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica el mantenimiento de equipos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Repara equipos electrónicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Electrónica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'CABLEADO ESTRUCTURADO BÁSICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Electrónica',c,'Práctica','Ponchamos cables de red y probamos su continuidad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Teoría','Estudiamos {tema}: componentes y cables del cableado estructurado','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Producción','Instalamos un punto de red en el colegio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Electrónica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'SABER','Explica el cableado estructurado.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Electrónica',c,'HACER','Instala puntos de red.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MÁQUINAS Y HERRAMIENTAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Recorremos el taller y clasificamos máquinas y herramientas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: historia y diseño de máquinas y herramientas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos un catálogo de máquinas del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica la historia de las máquinas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Clasifica máquinas y herramientas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'INSTRUMENTOS DE MEDIDA NO PRECISAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Medimos piezas con regla, flexómetro y escuadra, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: medición con instrumentos no precisos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos una hoja de mediciones aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica la medición no precisa.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Mide con regla y flexómetro.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'TECNOLOGÍA Y TALLER' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Practicamos con tornillos de banco y prensas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: herramientas de sujeción y operaciones de taller','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Sujetamos y trabajamos una pieza en el banco aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica las herramientas de sujeción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Usa herramientas de sujeción.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MEDIDAS CON INSTRUMENTOS DE PRECISIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Medimos con vernier, micrómetro y reloj comparador, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: instrumentos de medición de precisión','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos el informe de medición de piezas aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica los instrumentos de precisión.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Mide con instrumentos de precisión.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'MECÁNICA DE BANCO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Practicamos con limas, cinceles y martillos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: herramientas de mecánica de banco','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos una pieza a mano en el banco aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica las herramientas de banco.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Trabaja piezas en banco.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'CUIDADOS PRESERVACIÓN DE LOS INSTRUMENTOS DE MEDICIÓN' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Limpiamos y guardamos los instrumentos de medición, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: cuidado y preservación de los instrumentos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos un protocolo de cuidado de instrumentos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica el cuidado de los instrumentos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Preserva los instrumentos de medición.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 2
     AND titulo = 'METROLOGÍA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Convertimos medidas entre sistemas métrico e inglés, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: sistemas de medidas e instrumentos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Resolvemos una guía de conversiones aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica la metrología.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Convierte unidades de medida.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'INSTRUMENTOS DE TRAZADO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Trazamos piezas en plano y al aire, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: trazado e instrumentos de trazado','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Trazamos una pieza para su fabricación aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica el trazado de piezas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Traza piezas con precisión.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'ROSCADO MANUAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Roscamos con machos y tarrajas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: machos, tarrajas y tablas de roscar','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Fabricamos un perno y su tuerca roscados aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica el roscado manual.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Rosca piezas a mano.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'DIBUJO TÉCNICO Y LECTURA DE PLANOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Leemos planos e identificamos sus símbolos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: símbolos, cajetín y lectura de planos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Dibujamos el plano de una pieza aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica la lectura de planos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Dibuja y lee planos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'HERRAMIENTAS Y MÁQUINAS MANUALES DE CORTE' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Cortamos plancha con tijeras y sierras manuales, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: tijeras, sierras y técnicas de corte','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Cortamos piezas a medida aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica las técnicas de corte.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Corta piezas a medida.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '4°' AND trimestre = 3
     AND titulo = 'NORMAS DE SEGURIDAD EN EL MANEJO DE MÁQUINAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Señalizamos el taller y revisamos la ergonomía, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: señalética y ergonomía','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos el mapa de riesgos del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica las normas de seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Elabora un mapa de riesgos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 1
     AND titulo = 'TRATAMIENTOS TÉRMICOS Y ALEACIONES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Calentamos y templamos acero observando sus cambios, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: metales, calentamiento y aleaciones','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos el informe del tratamiento térmico aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica los tratamientos térmicos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Aplica tratamientos térmicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 1
     AND titulo = 'DIBUJO TÉCNICO Y AUTOCAD' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Dibujamos en AutoCAD una estructura metálica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: diseño de estructuras y tipos de perfiles','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Dibujamos el plano de una estructura metálica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica el diseño de estructuras.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Dibuja en AutoCAD.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 1
     AND titulo = 'SOLDADURA EN PROCESOS INDUSTRIALES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Practicamos soldadura blanda y oxiacetilénica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: soldadura blanda, con estaño y oxiacetilénica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Unimos piezas con soldadura blanda aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica los procesos de soldadura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Suelda con distintos procesos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 1
     AND titulo = 'SOLDADURA ELÉCTRICA Y MÁQUINAS DE SOLDAR' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Soldamos con electrodo revestido, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: soldadura SMAW y máquinas de soldar','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Soldamos una unión a tope aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica la soldadura eléctrica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Suelda con electrodo revestido.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 1
     AND titulo = 'TÉCNICAS Y NORMAS SOBRE POSICIONES DE TRABAJO EN SOLDADURA (IBNORCA)' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Practicamos soldadura en posición plana, horizontal y vertical, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: posiciones de soldadura según IBNORCA','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Soldamos probetas en distintas posiciones aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica las posiciones de soldadura.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Suelda en varias posiciones.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CIRCUITOS DE CONTROL ELÉCTRICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Armamos un circuito de mando y de fuerza, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: circuitos de control de mando y fuerza','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Montamos el control de un motor aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica los circuitos de control.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Monta circuitos de control.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 2
     AND titulo = 'TIPOS DE ELECTRODOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Comparamos electrodos y calculamos su amperaje, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: electrodos revestidos y su clasificación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos una tabla de electrodos y usos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica los tipos de electrodos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Selecciona electrodos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ELECTRICIDAD EN LA INDUSTRIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Medimos corriente continua y alterna, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: corriente continua y alterna','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos un cuadro comparativo de corrientes aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica la electricidad industrial.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Mide corrientes.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CIRCUITOS ELÉCTRICOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Armamos circuitos en serie, paralelo y mixtos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: circuitos elementales, en serie y en paralelo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Medimos y comprobamos circuitos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica los tipos de circuitos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Arma circuitos eléctricos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 2
     AND titulo = 'CONEXIONES ELÉCTRICAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Conectamos cargas monofásicas y trifásicas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: conexiones monofásicas y trifásicas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Conectamos un motor trifásico aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica las conexiones eléctricas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Realiza conexiones eléctricas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 3
     AND titulo = 'EQUIPOS BÁSICOS EN UNA MAESTRANZA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Operamos torno, fresadora y taladro de banco, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: equipos básicos de una maestranza','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Fabricamos una pieza usando varios equipos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica los equipos de maestranza.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Opera equipos de maestranza.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '5°' AND trimestre = 3
     AND titulo = 'MANTENIMIENTO MÁQUINAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Lubricamos máquinas y llenamos su kárdex, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: tipos de mantenimiento, fichas y lubricantes','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos el plan de mantenimiento del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica los tipos de mantenimiento.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Mantiene máquinas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '6°' AND trimestre = 1
     AND titulo = 'EL TORNO EN LA INDUSTRIA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Reconocemos tipos de torno y sus normas de seguridad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: tipos de torno y normas de seguridad','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos la ficha técnica del torno del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica los tipos de torno.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Opera el torno con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '6°' AND trimestre = 1
     AND titulo = 'OPERACIONES EN EL TORNO MECÁNICO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Practicamos cilindrado, refrentado y torneado cónico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: operaciones del torno mecánico','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Torneamos una pieza con varias operaciones aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica las operaciones del torno.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Tornea piezas con buena técnica.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '6°' AND trimestre = 1
     AND titulo = 'SISTEMA DE ROSCAS EN EL TORNO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Roscamos en el torno una pieza exterior, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: clasificación y métodos de roscado','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Fabricamos una pieza roscada en torno aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica el roscado en torno.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Rosca en el torno.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '6°' AND trimestre = 2
     AND titulo = 'CONTABILIDAD BÁSICA APLICADA A UNIDAD PRODUCTIVA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Registramos ingresos y egresos del taller, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: ingresos, egresos, costos, gastos y pérdidas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos el estado de resultados del taller aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica la contabilidad básica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Registra ingresos y egresos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '6°' AND trimestre = 2
     AND titulo = 'NORMAS DE CALIDAD' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Revisamos un proceso del taller con criterios ISO, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: ISO 9001, ISO 14001 y su aplicación','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos un procedimiento de calidad aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica las normas de calidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Aplica criterios de calidad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Mecánica Industrial' AND grado = '6°' AND trimestre = 3
     AND titulo = 'APLICACIÓN DE PROYECTO DE EMPRENDIMIENTO PRODUCTIVO' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'Práctica','Identificamos una oportunidad de negocio metalmecánico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Teoría','Estudiamos {tema}: emprendimientos y micro y mediana empresa','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Producción','Elaboramos el plan de un emprendimiento aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Mecánica Industrial',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'SABER','Explica la generación de emprendimientos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Mecánica Industrial',c,'HACER','Elabora un plan de emprendimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'INTRODUCCIÓN A LA ROBÓTICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Observamos robots en videos y en la vida diaria, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: historia, leyes y aplicaciones de la robótica','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Elaboramos una línea de tiempo de la robótica aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica la historia de la robótica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Elabora una línea de tiempo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'TIPOS Y PARTES DE UN ROBOT' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Desarmamos un juguete o kit e identificamos sus partes, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: clasificación y partes de un robot','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Elaboramos una lámina de partes de un robot aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica los tipos y partes de un robot.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Identifica partes de un robot.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'HERRAMIENTAS Y MÁQUINAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Usamos herramientas simples e instrumentos de medida, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: herramientas, instrumentación y elementos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Armamos el kit de herramientas del laboratorio aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica las herramientas de robótica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Usa herramientas con seguridad.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '4°' AND trimestre = 2
     AND titulo = 'ELECTRÓNICA DEL ROBOT' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Armamos circuitos con componentes en protoboard, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: componentes, circuitos integrados y simbología','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Construimos el circuito de control de un robot aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica la electrónica del robot.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Arma circuitos electrónicos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'MECÁNICA DEL ROBOT' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Construimos mecanismos con engranajes y poleas, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: principios de las máquinas y elementos motrices','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Armamos el chasis móvil de un robot aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica la mecánica del robot.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Construye mecanismos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'PROGRAMACIÓN DE ROBOTS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Programamos movimientos con bloques, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: lenguajes, instrucciones y diagramas de flujo','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Programamos un recorrido para un robot aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica la programación de robots.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Programa movimientos de un robot.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'INTRODUCCIÓN AL DIBUJO 3D' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Dibujamos piezas en software vectorial y 3D, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: dibujo técnico, imagen vectorial y diseño','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Diseñamos una pieza para un robot aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica el dibujo 3D.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Diseña piezas en 3D.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '4°' AND trimestre = 3
     AND titulo = 'DISEÑO CAD/CAM' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Exportamos un diseño 3D para impresión o corte, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: software 3D, exportación e impresión de piezas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Fabricamos una pieza diseñada en CAD aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica el proceso CAD/CAM.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Fabrica piezas diseñadas.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'LENGUAJES DE PROGRAMACIÓN PARA ROBOTS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Programamos con variables y estructuras de control, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: lenguajes escritos y gráficos, variables e instrucciones','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Programamos una tarea con decisiones aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica los lenguajes de programación.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Programa con estructuras de control.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'PLATAFORMAS Y SIMULADORES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Probamos un circuito en un simulador en línea, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: plataformas en línea, fuera de línea y simuladores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Simulamos un robot antes de construirlo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica el uso de simuladores.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Simula circuitos y robots.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '5°' AND trimestre = 1
     AND titulo = 'MICROCONTROLADOR Y MICROPROCESADOR' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Comparamos un Arduino con un microprocesador de computadora, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: microcontrolador y microprocesador','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Elaboramos un cuadro comparativo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica la diferencia entre ambos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Compara microcontroladores.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'MÓDULOS Y SENSORES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Conectamos sensores digitales y reflectivos al Arduino, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: funcionamiento de sensores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Construimos un sistema que responde a un sensor aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica los tipos de sensores.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Conecta sensores.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'ACTUADORES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Controlamos motores DC, paso a paso y servos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: tipos de motores y actuadores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Construimos un mecanismo movido por servos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica los tipos de actuadores.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Controla actuadores.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '5°' AND trimestre = 2
     AND titulo = 'SISTEMAS DE CONTROL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Programamos un control ON-OFF y probamos PID, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: control ON-OFF y PID','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Construimos un sistema con control automático aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica los sistemas de control.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Programa sistemas de control.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ADMINISTRACIÓN COSTOS DE PRESUPUESTOS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Cotizamos los componentes de un robot, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: planillas de presupuesto y costos de producción','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Elaboramos el presupuesto de un prototipo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica los costos de producción.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Elabora presupuestos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '5°' AND trimestre = 3
     AND titulo = 'ROBÓTICA PROGRAMADA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Programamos en el IDE de Arduino un robot básico, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: IDE de Arduino, estructura del programa y variables','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Programamos un robot que cumple una tarea aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica la estructura de un programa.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Programa robots con Arduino.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'ROBOT AUTÓNOMO CON MÚLTIPLES SENSORES' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Armamos un robot seguidor de línea y evasor, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: robot autónomo con varios sensores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Presentamos el robot autónomo en una pista aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica el funcionamiento del robot autónomo.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Construye un robot autónomo.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'BRAZO ROBOT CON VARIOS GRADOS DE LIBERTAD' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Armamos un brazo con servos y lo programamos, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: grados de libertad, servos y sensores','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Programamos el brazo para mover objetos aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Evaluamos nuestro trabajo con una lista de cotejo','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Trabaja con orden y responsabilidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica los grados de libertad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Construye un brazo robótico.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '6°' AND trimestre = 1
     AND titulo = 'INTRODUCCIÓN A LA DOMÓTICA' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Controlamos una luz con relé desde el celular, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: uso de relés y control a distancia','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Construimos una maqueta de casa automatizada aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica la domótica.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Automatiza una maqueta.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'RECOLECCIÓN Y PROCESAMIENTO DE DATOS (ROBOT-DATA LOGGER)' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Registramos datos de sensores en memoria, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: estructuras y almacenamiento de datos','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Construimos un registrador de datos ambientales aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el cuidado de los equipos comunes','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cuida los equipos y materiales del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica el procesamiento de datos.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Construye un registrador de datos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'TELECONTROL (ROBOT EXPLORADOR)' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Controlamos un robot por bluetooth, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: comunicación por bluetooth, RF y wifi','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Construimos un robot explorador teledirigido aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre el uso seguro de herramientas y equipos','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Cumple las normas de seguridad del taller.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica el telecontrol.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Construye un robot teledirigido.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '6°' AND trimestre = 2
     AND titulo = 'APERTURA DE UNIDADES PRODUCTIVAS' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Identificamos servicios de robótica e IoT para la comunidad, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: emprendimientos productivos y el internet de las cosas','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Elaboramos el perfil de un emprendimiento tecnológico aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica la apertura de unidades productivas.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Elabora un perfil de emprendimiento.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = 'Robótica' AND grado = '6°' AND trimestre = 3
     AND titulo = 'AUTOMATIZACIÓN INDUSTRIAL' LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      ('BTH','Robótica',c,'Práctica','Armamos un tablero de control automatizado de práctica, siguiendo {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Teoría','Estudiamos {tema}: dispositivos de control y tableros','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Producción','Automatizamos un proceso sencillo aplicando {tema}','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'Valoración','Reflexionamos sobre cómo este saber sirve a nuestra comunidad','Ampliación 2026-12: actividades propias del módulo de BTH');
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      ('BTH','Robótica',c,'SER','Valora el aporte de su trabajo a la comunidad.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'SABER','Explica la automatización industrial.','Ampliación 2026-12: actividades propias del módulo de BTH'),
      ('BTH','Robótica',c,'HACER','Automatiza procesos sencillos.','Ampliación 2026-12: actividades propias del módulo de BTH');
  END IF;
END $do$;

-- Contaduría General · variantes para los tres módulos comunes a las 37 carreras
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- POR QUÉ ÉSTOS TAMBIÉN. En Mecánica, Textiles y Alimentos, Creatividad,
-- Modalidades de graduación y Defensa de grado se dejaron SIN momentos propios:
-- caen a los del área, que son seis o siete distintos y por tanto rotan. Aquí no
-- se puede hacer lo mismo, porque Contaduría sí les escribió uno propio, y
-- `poolsDe` PREFIERE el del módulo: con uno solo, esas semanas repiten siempre
-- el mismo texto. Tener un momento propio y bueno es mejor que caer al área,
-- pero entonces tiene que haber varios.

insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', v.momento, v.texto,
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo = v.modulo limit 1),
       v.recursos
  from (values
 -- CREATIVIDAD · estudio de mercado
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Práctica', 'Encuestamos a posibles clientes de nuestra idea y anotamos qué pagarían por ella y con qué frecuencia. (Práctica)', array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]),
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Teoría', 'Estudiamos el estudio de mercado: a quién se pregunta, qué se pregunta y qué se hace con las respuestas. (Teoría)', array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]),
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Valoración', 'Valoramos preguntar antes de producir, en vez de suponer lo que la gente quiere, y evaluamos qué aprendimos en la encuesta. (Valoración)', array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]),
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Producción', 'Presentamos el informe del estudio de mercado con lo que encontramos y lo que cambia en nuestra idea. (Producción)', array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]),
 -- CREATIVIDAD · modelo de negocio
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Práctica', 'Armamos el modelo de negocio de nuestra idea en una sola hoja: a quién, qué, cómo y con qué. (Práctica)', array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]),
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Teoría', 'Analizamos el modelo de negocio y sus partes, con ejemplos de emprendimientos de nuestra zona. (Teoría)', array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]),
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Valoración', 'Valoramos la idea que se sostiene con números y no sólo con entusiasmo, y evaluamos qué aprendimos al armar el modelo. (Valoración)', array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]),
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Producción', 'Entregamos el modelo de negocio de nuestra idea en una hoja, listo para explicarlo. (Producción)', array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]),
 -- CREATIVIDAD · plan de negocio
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Práctica', 'Calculamos la inversión que necesita nuestra idea y en cuánto tiempo se recupera. (Práctica)', array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]),
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Teoría', 'Estudiamos el plan de negocio, sus partes y el paso de la idea a la acción. (Teoría)', array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]),
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Valoración', 'Valoramos conocer la inversión real antes de comprometer el dinero de la familia, y evaluamos qué aprendimos al calcularla. (Valoración)', array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]),
 ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Producción', 'Entregamos el plan de negocio con su inversión, sus costos y su punto de equilibrio. (Producción)', array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]),
 -- MODALIDADES · perfil de grado
 ('MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', 'Práctica', 'Contrastamos el perfil de grado de la carrera con lo que sabemos hacer hoy y marcamos lo que nos falta. (Práctica)', array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]),
 ('MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', 'Teoría', 'Estudiamos el perfil de grado del Bachillerato Técnico Humanístico y lo que acredita. (Teoría)', array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]),
 ('MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', 'Valoración', 'Valoramos reconocer con honestidad lo que aún no dominamos, que es lo que permite corregirlo a tiempo, y evaluamos qué aprendimos al contrastarlo. (Valoración)', array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]),
 ('MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', 'Producción', 'Elaboramos nuestro plan personal para cubrir lo que falta del perfil antes de la graduación. (Producción)', array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]),
 -- DEFENSA DE GRADO · ejecución de la modalidad
 ('DEFENSA DE GRADO', 'Práctica', 'Ejecutamos la modalidad elegida y registramos su avance semana a semana con sus evidencias. (Práctica)', array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]),
 ('DEFENSA DE GRADO', 'Teoría', 'Analizamos los requisitos de ejecución de cada modalidad de graduación y lo que se evalúa en ella. (Teoría)', array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]),
 ('DEFENSA DE GRADO', 'Valoración', 'Valoramos sostener un trabajo hasta terminarlo, que es lo que de verdad se evalúa, y evaluamos qué aprendimos durante la ejecución. (Valoración)', array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]),
 ('DEFENSA DE GRADO', 'Producción', 'Entregamos el informe final de la modalidad con sus evidencias y su registro de avance. (Producción)', array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid])
  ) as v(modulo, momento, texto, recursos)
 where not exists (select 1 from cat_momentos_formativos m
                    where m.nivel='BTH' and m.area='Contaduría General'
                      and m.momento = v.momento and m.texto = v.texto);

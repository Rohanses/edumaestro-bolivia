-- Contaduría General · los 17 módulos que no tenían NINGÚN momento propio
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- Contaduría fue la primera carrera de la ruta (2026-09-06) y quedó a medias:
-- 19 de sus 36 módulos recibieron momentos y 17 no. Eso dejaba TRES TRIMESTRES
-- ENTEROS —4°·T1, 5°·T1 y 6°·T1— armándose con los momentos del ÁREA, que
-- hablan en abstracto porque uno solo tiene que servir a los 36 módulos.
--
-- Cuatro por módulo, uno por tema de primer nivel, agrupados por tema y en el
-- mismo orden en los cuatro tipos.

-- ── Dos recursos que faltaban ───────────────────────────────────────────────
-- El banco eran siete y todos de contabilidad: en las semanas de seguridad,
-- informática o inglés la columna Recursos ofrecía libros diario y mayor.
insert into cat_recursos_didacticos (id, nivel, area, titulo, tipo)
select * from (values
  ('c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid, 'BTH', 'Contaduría General',
   'Equipo de protección personal y botiquín de la oficina', 'material'),
  ('d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid, 'BTH', 'Contaduría General',
   'Computadora con hoja de cálculo y sistema contable', 'digital')
) as v(id, nivel, area, titulo, tipo)
 where not exists (select 1 from cat_recursos_didacticos r
                    where r.nivel='BTH' and r.area='Contaduría General' and r.titulo = v.titulo);

-- SEGURIDAD Y SALUD OCUPACIONAL
-- tema: Normas de seguridad industrial ISO 45001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Revisamos el aula-oficina con una lista de verificación: cables, enchufes, sillas, iluminación y salidas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Revisamos el aula-oficina con una lista de verificación: cables, enchufes, sillas, iluminación y salidas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la norma ISO 45001 y las normas técnicas que debe cumplir un ambiente de trabajo administrativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la norma ISO 45001 y las normas técnicas que debe cumplir un ambiente de trabajo administrativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que la seguridad del lugar donde trabajamos es un acuerdo del grupo, y evaluamos qué aprendimos al revisarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que la seguridad del lugar donde trabajamos es un acuerdo del grupo, y evaluamos qué aprendimos al revisarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el informe de condiciones del aula-oficina con lo que hay que corregir. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el informe de condiciones del aula-oficina con lo que hay que corregir. (Producción)');
-- tema: Normas técnicas para ambientes de trabajo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Medimos la iluminación, el ruido y la postura en los puestos de trabajo del aula y anotamos lo que incomoda. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Medimos la iluminación, el ruido y la postura en los puestos de trabajo del aula y anotamos lo que incomoda. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos las normas técnicas de iluminación, ruido y ergonomía para el trabajo de oficina. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos las normas técnicas de iluminación, ruido y ergonomía para el trabajo de oficina. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el cuidado del cuerpo en un oficio que se hace sentado y frente a una pantalla, y evaluamos qué aprendimos al medir. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el cuidado del cuerpo en un oficio que se hace sentado y frente a una pantalla, y evaluamos qué aprendimos al medir. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la propuesta de mejora ergonómica de los puestos de trabajo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la propuesta de mejora ergonómica de los puestos de trabajo. (Producción)');
-- tema: Indumentaria e implementos de seguridad y bioseguridad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Reconocemos los implementos de seguridad y bioseguridad que corresponden a una oficina y comprobamos cuáles hay. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Reconocemos los implementos de seguridad y bioseguridad que corresponden a una oficina y comprobamos cuáles hay. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los equipos de protección personal y las medidas de bioseguridad aplicables al trabajo administrativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los equipos de protección personal y las medidas de bioseguridad aplicables al trabajo administrativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos prevenir antes de que ocurra el accidente, y evaluamos qué aprendimos al revisar lo disponible. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos prevenir antes de que ocurra el accidente, y evaluamos qué aprendimos al revisar lo disponible. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos la lista de implementos que la oficina debería tener y su ubicación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos la lista de implementos que la oficina debería tener y su ubicación. (Producción)');
-- tema: Señalización y código de colores de seguridad industrial
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Colocamos la señalización que falta en el aula-oficina siguiendo el código de colores. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Colocamos la señalización que falta en el aula-oficina siguiendo el código de colores. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la señalización de seguridad industrial y el significado de cada color y cada forma. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la señalización de seguridad industrial y el significado de cada color y cada forma. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que una señal bien puesta orienta a quien no conoce el lugar, y evaluamos qué aprendimos al señalizar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que una señal bien puesta orienta a quien no conoce el lugar, y evaluamos qué aprendimos al señalizar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el plano señalizado del aula-oficina a la dirección de la unidad educativa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el plano señalizado del aula-oficina a la dirección de la unidad educativa. (Producción)');

-- PRIMEROS AUXILIOS
-- tema: Los primeros auxilios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Revisamos el botiquín, comprobamos su contenido y sus fechas y reponemos lo que falta. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Revisamos el botiquín, comprobamos su contenido y sus fechas y reponemos lo que falta. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos qué son los primeros auxilios y los principios básicos de actuación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos qué son los primeros auxilios y los principios básicos de actuación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el cuidado de la vida como primer deber en cualquier lugar de trabajo, y evaluamos qué aprendimos al revisar el botiquín. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el cuidado de la vida como primer deber en cualquier lugar de trabajo, y evaluamos qué aprendimos al revisar el botiquín. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Armamos el botiquín del aula con su lista de contenido y el directorio de emergencias de la zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Armamos el botiquín del aula con su lista de contenido y el directorio de emergencias de la zona. (Producción)');
-- tema: Principios básicos y normas de actuación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Simulamos una emergencia en la oficina y aplicamos la secuencia de actuación que corresponde. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Simulamos una emergencia en la oficina y aplicamos la secuencia de actuación que corresponde. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos las normas de actuación ante las emergencias más probables en un ambiente administrativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos las normas de actuación ante las emergencias más probables en un ambiente administrativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la serenidad para ayudar sin empeorar la situación, y evaluamos qué aprendimos en la simulación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la serenidad para ayudar sin empeorar la situación, y evaluamos qué aprendimos en la simulación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos la cartilla de actuación ante emergencias del aula. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos la cartilla de actuación ante emergencias del aula. (Producción)');
-- tema: Reconocimiento de signos vitales y reanimación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Practicamos el reconocimiento de signos vitales y las maniobras de reanimación por turnos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Practicamos el reconocimiento de signos vitales y las maniobras de reanimación por turnos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los signos vitales, su reconocimiento y el procedimiento de reanimación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los signos vitales, su reconocimiento y el procedimiento de reanimación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que saber reanimar puede devolver una vida a una familia, y evaluamos qué aprendimos al practicar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que saber reanimar puede devolver una vida a una familia, y evaluamos qué aprendimos al practicar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la demostración de reanimación ante el curso, paso por paso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la demostración de reanimación ante el curso, paso por paso. (Producción)');
-- tema: Material, locales y tipos de riesgo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Identificamos los tipos de riesgo del aula-oficina y verificamos que el botiquín esté accesible y señalizado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Identificamos los tipos de riesgo del aula-oficina y verificamos que el botiquín esté accesible y señalizado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el material y los locales de primeros auxilios y los tipos de riesgo del trabajo administrativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el material y los locales de primeros auxilios y los tipos de riesgo del trabajo administrativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos nombrar el riesgo como primer paso para evitarlo, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos nombrar el riesgo como primer paso para evitarlo, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el mapa de riesgos del aula con la ubicación del botiquín y las salidas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c7e4f1a5-9d16-4c28-8a39-4f6b8d0e2c93'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el mapa de riesgos del aula con la ubicación del botiquín y las salidas. (Producción)');

-- DERECHO LABORAL
-- tema: Derecho al trabajo y al empleo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Entrevistamos a un trabajador de un comercio de nuestro barrio sobre cómo consiguió su empleo y en qué condiciones trabaja. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Entrevistamos a un trabajador de un comercio de nuestro barrio sobre cómo consiguió su empleo y en qué condiciones trabaja. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el derecho al trabajo y al empleo y su reconocimiento en la Constitución y en la ley. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el derecho al trabajo y al empleo y su reconocimiento en la Constitución y en la ley. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el trabajo digno como un derecho de toda la comunidad, y evaluamos qué aprendimos en la entrevista. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el trabajo digno como un derecho de toda la comunidad, y evaluamos qué aprendimos en la entrevista. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el informe de las entrevistas con lo encontrado en los comercios de la zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el informe de las entrevistas con lo encontrado en los comercios de la zona. (Producción)');
-- tema: Ley General del Trabajo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Comparamos lo que cuentan los comercios visitados con lo que establece la Ley General del Trabajo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Comparamos lo que cuentan los comercios visitados con lo que establece la Ley General del Trabajo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la Ley General del Trabajo: jornada, aguinaldo, vacación, finiquito y seguridad social. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la Ley General del Trabajo: jornada, aguinaldo, vacación, finiquito y seguridad social. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos conocer la ley como forma de no quedar a merced de nadie, y evaluamos qué aprendimos al compararla con la práctica. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos conocer la ley como forma de no quedar a merced de nadie, y evaluamos qué aprendimos al compararla con la práctica. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el cuadro comparativo entre la ley y lo que ocurre en los comercios visitados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el cuadro comparativo entre la ley y lo que ocurre en los comercios visitados. (Producción)');
-- tema: Responsabilidades y derechos del trabajador y empleador
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos el finiquito y los beneficios de un caso real y verificamos si lo pagado fue lo correcto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos el finiquito y los beneficios de un caso real y verificamos si lo pagado fue lo correcto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las responsabilidades y los derechos que la ley asigna a cada parte de la relación laboral. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las responsabilidades y los derechos que la ley asigna a cada parte de la relación laboral. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que quien lleva la contabilidad de una empresa es responsable de que los beneficios se paguen bien, y evaluamos qué aprendimos al calcular el caso. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que quien lleva la contabilidad de una empresa es responsable de que los beneficios se paguen bien, y evaluamos qué aprendimos al calcular el caso. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la planilla de cálculo de beneficios sociales del caso, con su respaldo legal. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO LABORAL' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la planilla de cálculo de beneficios sociales del caso, con su respaldo legal. (Producción)');

-- SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001
-- tema: Sistemas de gestión ambiental ISO 14001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Registramos durante una semana el consumo de papel, tinta y energía del aula-oficina. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Registramos durante una semana el consumo de papel, tinta y energía del aula-oficina. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos qué es un sistema de gestión ambiental y qué exige la norma ISO 14001. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos qué es un sistema de gestión ambiental y qué exige la norma ISO 14001. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que la oficina también contamina, aunque no se vea humo, y evaluamos qué aprendimos al medir el consumo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que la oficina también contamina, aunque no se vea humo, y evaluamos qué aprendimos al medir el consumo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el diagnóstico ambiental del aula-oficina con los consumos registrados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el diagnóstico ambiental del aula-oficina con los consumos registrados. (Producción)');
-- tema: Consumo responsable de recursos, agua y energía
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Aplicamos durante una semana medidas de ahorro de papel y energía y medimos la diferencia. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Aplicamos durante una semana medidas de ahorro de papel y energía y medimos la diferencia. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el uso responsable de los recursos, el manejo eficiente del agua y el ahorro de energía. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el uso responsable de los recursos, el manejo eficiente del agua y el ahorro de energía. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que imprimir de menos también es cuidar el bosque, y evaluamos qué aprendimos al comparar las semanas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que imprimir de menos también es cuidar el bosque, y evaluamos qué aprendimos al comparar las semanas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el plan de ahorro del aula con sus resultados medidos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el plan de ahorro del aula con sus resultados medidos. (Producción)');
-- tema: Manejo de residuos y políticas ambientales
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Clasificamos los residuos del aula —papel, cartuchos, plásticos— y definimos su destino. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Clasificamos los residuos del aula —papel, cartuchos, plásticos— y definimos su destino. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el manejo de residuos sólidos y las políticas ambientales acústicas, visuales y respiratorias. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el manejo de residuos sólidos y las políticas ambientales acústicas, visuales y respiratorias. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que el papel de un buró de contabilidad es reciclable casi por completo, y evaluamos qué aprendimos al clasificarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que el papel de un buró de contabilidad es reciclable casi por completo, y evaluamos qué aprendimos al clasificarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Implementamos el punto de reciclaje de papel del aula con su registro. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Implementamos el punto de reciclaje de papel del aula con su registro. (Producción)');
-- tema: Contaminación y empresas que cumplen la ISO 14001 en Bolivia
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Investigamos qué empresas bolivianas cumplen la ISO 14001 y cómo lo informan en sus estados financieros. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Investigamos qué empresas bolivianas cumplen la ISO 14001 y cómo lo informan en sus estados financieros. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la contaminación del medioambiente y los casos de empresas certificadas en el país. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la contaminación del medioambiente y los casos de empresas certificadas en el país. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que una empresa responsable también lo declara en sus cuentas, y evaluamos qué aprendimos al investigarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que una empresa responsable también lo declara en sus cuentas, y evaluamos qué aprendimos al investigarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el informe con los casos encontrados y su forma de reportar lo ambiental. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el informe con los casos encontrados y su forma de reportar lo ambiental. (Producción)');

-- LÓGICA MATEMÁTICA
-- tema: Proposiciones, conectivos y operaciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Traducimos a proposiciones lógicas las condiciones de un contrato comercial real. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Traducimos a proposiciones lógicas las condiciones de un contrato comercial real. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las proposiciones, los conectivos lógicos y sus operaciones. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las proposiciones, los conectivos lógicos y sus operaciones. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos leer un contrato entendiendo exactamente qué condiciona qué, y evaluamos qué aprendimos al traducirlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos leer un contrato entendiendo exactamente qué condiciona qué, y evaluamos qué aprendimos al traducirlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el análisis lógico de las cláusulas del contrato. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el análisis lógico de las cláusulas del contrato. (Producción)');
-- tema: Tablas de verdad y tautologías
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Construimos tablas de verdad para decidir si una condición de crédito se cumple o no. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Construimos tablas de verdad para decidir si una condición de crédito se cumple o no. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos las tablas de verdad y las tautologías. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos las tablas de verdad y las tautologías. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el razonamiento que no depende de la intuición, y evaluamos qué aprendimos al construir las tablas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el razonamiento que no depende de la intuición, y evaluamos qué aprendimos al construir las tablas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos las tablas de verdad resueltas del caso comercial. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos las tablas de verdad resueltas del caso comercial. (Producción)');
-- tema: Razonamiento y cuantificación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Resolvemos problemas de razonamiento aplicados a decisiones de compra y venta. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Resolvemos problemas de razonamiento aplicados a decisiones de compra y venta. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el razonamiento lógico y los cuantificadores. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el razonamiento lógico y los cuantificadores. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos argumentar con razones y no con suposiciones, y evaluamos qué aprendimos al resolver los problemas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos argumentar con razones y no con suposiciones, y evaluamos qué aprendimos al resolver los problemas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el cuadernillo de razonamiento aplicado al comercio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='LÓGICA MATEMÁTICA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el cuadernillo de razonamiento aplicado al comercio. (Producción)');

-- NÚMEROS REALES
-- tema: Operaciones y propiedades
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Resolvemos operaciones con números reales usando importes de facturas y recibos reales. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Resolvemos operaciones con números reales usando importes de facturas y recibos reales. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las operaciones con números reales y sus propiedades. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las operaciones con números reales y sus propiedades. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la exactitud en el cálculo, porque un centavo mal sumado desordena todo un libro, y evaluamos qué aprendimos al operar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la exactitud en el cálculo, porque un centavo mal sumado desordena todo un libro, y evaluamos qué aprendimos al operar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la hoja de operaciones resuelta y verificada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la hoja de operaciones resuelta y verificada. (Producción)');
-- tema: La recta numérica
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Representamos en la recta numérica ingresos y egresos de un negocio, con sus signos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Representamos en la recta numérica ingresos y egresos de un negocio, con sus signos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la recta numérica y la representación de cantidades positivas y negativas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la recta numérica y la representación de cantidades positivas y negativas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos entender el signo, que en contabilidad distingue lo que entra de lo que sale, y evaluamos qué aprendimos al representarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos entender el signo, que en contabilidad distingue lo que entra de lo que sale, y evaluamos qué aprendimos al representarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la recta con los movimientos del negocio analizado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la recta con los movimientos del negocio analizado. (Producción)');
-- tema: Aplicaciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Aplicamos las operaciones con reales al cálculo de saldos de un negocio del barrio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Aplicamos las operaciones con reales al cálculo de saldos de un negocio del barrio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las aplicaciones de los números reales en el cálculo comercial. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las aplicaciones de los números reales en el cálculo comercial. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el cálculo correcto que sostiene la confianza del cliente, y evaluamos qué aprendimos al aplicarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el cálculo correcto que sostiene la confianza del cliente, y evaluamos qué aprendimos al aplicarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el cálculo de saldos del negocio con su verificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='NÚMEROS REALES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el cálculo de saldos del negocio con su verificación. (Producción)');

-- OPERACIONES ALGEBRAICAS
-- tema: Adición y multiplicación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Resolvemos expresiones algebraicas que representan costos y ventas de un negocio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Resolvemos expresiones algebraicas que representan costos y ventas de un negocio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la adición y la multiplicación de expresiones algebraicas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la adición y la multiplicación de expresiones algebraicas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos expresar con una fórmula lo que se repite en cada cálculo, y evaluamos qué aprendimos al resolverlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos expresar con una fórmula lo que se repite en cada cálculo, y evaluamos qué aprendimos al resolverlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la hoja de ejercicios resuelta. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la hoja de ejercicios resuelta. (Producción)');
-- tema: Operaciones algebraicas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Planteamos y resolvemos expresiones algebraicas para calcular el precio de venta con margen. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Planteamos y resolvemos expresiones algebraicas para calcular el precio de venta con margen. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos las operaciones algebraicas y su uso en la formulación de precios. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos las operaciones algebraicas y su uso en la formulación de precios. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la fórmula que sirve para cualquier producto y no sólo para uno, y evaluamos qué aprendimos al plantearlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la fórmula que sirve para cualquier producto y no sólo para uno, y evaluamos qué aprendimos al plantearlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la fórmula de precio de venta del negocio, con su comprobación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la fórmula de precio de venta del negocio, con su comprobación. (Producción)');
-- tema: Aplicaciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Aplicamos el álgebra al cálculo de utilidades de un caso comercial real. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Aplicamos el álgebra al cálculo de utilidades de un caso comercial real. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las aplicaciones del álgebra en el cálculo comercial y contable. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las aplicaciones del álgebra en el cálculo comercial y contable. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el cálculo que anticipa el resultado antes de comprometerse, y evaluamos qué aprendimos al aplicarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el cálculo que anticipa el resultado antes de comprometerse, y evaluamos qué aprendimos al aplicarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el cálculo de utilidad del caso con su planteamiento algebraico. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='OPERACIONES ALGEBRAICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el cálculo de utilidad del caso con su planteamiento algebraico. (Producción)');

-- PROGRESIONES
-- tema: Progresiones aritméticas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos con progresión aritmética la depreciación de un activo del negocio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos con progresión aritmética la depreciación de un activo del negocio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las progresiones aritméticas y su comportamiento. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las progresiones aritméticas y su comportamiento. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos reconocer el patrón que se repite año tras año, y evaluamos qué aprendimos al calcular la depreciación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos reconocer el patrón que se repite año tras año, y evaluamos qué aprendimos al calcular la depreciación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la tabla de depreciación del activo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la tabla de depreciación del activo. (Producción)');
-- tema: Progresiones geométricas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos con progresión geométrica el crecimiento de una deuda con interés compuesto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos con progresión geométrica el crecimiento de una deuda con interés compuesto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos las progresiones geométricas y su aplicación al interés compuesto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos las progresiones geométricas y su aplicación al interés compuesto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos entender cómo crece una deuda antes de firmarla, y evaluamos qué aprendimos al calcularla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos entender cómo crece una deuda antes de firmarla, y evaluamos qué aprendimos al calcularla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la tabla de crecimiento de la deuda analizada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la tabla de crecimiento de la deuda analizada. (Producción)');
-- tema: Aplicaciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Comparamos dos ofertas de crédito de entidades de nuestra zona usando progresiones. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Comparamos dos ofertas de crédito de entidades de nuestra zona usando progresiones. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las aplicaciones de las progresiones en el cálculo financiero. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las aplicaciones de las progresiones en el cálculo financiero. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos poder advertir a una familia cuál crédito le conviene, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos poder advertir a una familia cuál crédito le conviene, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el informe comparativo de las dos ofertas de crédito. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROGRESIONES' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el informe comparativo de las dos ofertas de crédito. (Producción)');

-- PROPORCIONALIDAD
-- tema: Razones y proporciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Resolvemos problemas de razones y proporciones con datos de compras reales del comercio local. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Resolvemos problemas de razones y proporciones con datos de compras reales del comercio local. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las razones y proporciones y su lectura. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las razones y proporciones y su lectura. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la proporción que permite comparar precios de distinto tamaño, y evaluamos qué aprendimos al resolverlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la proporción que permite comparar precios de distinto tamaño, y evaluamos qué aprendimos al resolverlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la hoja de problemas resuelta con datos del mercado local. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la hoja de problemas resuelta con datos del mercado local. (Producción)');
-- tema: Porcentajes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos descuentos, recargos e IVA sobre facturas reales. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos descuentos, recargos e IVA sobre facturas reales. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el porcentaje y su aplicación a descuentos, recargos e impuestos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el porcentaje y su aplicación a descuentos, recargos e impuestos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el cálculo correcto del porcentaje, del que dependen el precio y el impuesto, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el cálculo correcto del porcentaje, del que dependen el precio y el impuesto, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos las facturas con su cálculo de descuentos e impuesto verificado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos las facturas con su cálculo de descuentos e impuesto verificado. (Producción)');
-- tema: Regla de tres simple y compuesta
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Resolvemos con regla de tres simple y compuesta problemas de abastecimiento de un negocio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Resolvemos con regla de tres simple y compuesta problemas de abastecimiento de un negocio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la regla de tres simple y la compuesta. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la regla de tres simple y la compuesta. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la herramienta que resuelve rápido lo que el negocio necesita decidir hoy, y evaluamos qué aprendimos al aplicarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la herramienta que resuelve rápido lo que el negocio necesita decidir hoy, y evaluamos qué aprendimos al aplicarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el cuadernillo de problemas resueltos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el cuadernillo de problemas resueltos. (Producción)');
-- tema: Reparto proporcional y regla de compañía
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Repartimos la utilidad de una sociedad entre sus socios según su aporte. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Repartimos la utilidad de una sociedad entre sus socios según su aporte. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el reparto proporcional y la regla de compañía. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el reparto proporcional y la regla de compañía. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos repartir según lo acordado y no según quien reclama más fuerte, y evaluamos qué aprendimos al hacer el reparto. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos repartir según lo acordado y no según quien reclama más fuerte, y evaluamos qué aprendimos al hacer el reparto. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el acta de distribución de utilidades de la sociedad. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PROPORCIONALIDAD' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el acta de distribución de utilidades de la sociedad. (Producción)');

-- ECUACIONES LINEALES Y CUADRÁTICAS
-- tema: Sistemas de ecuaciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Planteamos y resolvemos un sistema de ecuaciones para hallar el punto de equilibrio de un negocio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIONES LINEALES Y CUADRÁTICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Planteamos y resolvemos un sistema de ecuaciones para hallar el punto de equilibrio de un negocio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los sistemas de ecuaciones lineales y sus métodos de resolución. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIONES LINEALES Y CUADRÁTICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los sistemas de ecuaciones lineales y sus métodos de resolución. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos plantear bien el problema antes de resolverlo, y evaluamos qué aprendimos al hallar el punto de equilibrio. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIONES LINEALES Y CUADRÁTICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos plantear bien el problema antes de resolverlo, y evaluamos qué aprendimos al hallar el punto de equilibrio. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el cálculo del punto de equilibrio con su planteamiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIONES LINEALES Y CUADRÁTICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el cálculo del punto de equilibrio con su planteamiento. (Producción)');
-- tema: Aplicaciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Aplicamos ecuaciones a decisiones de precio y cantidad de un negocio del barrio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIONES LINEALES Y CUADRÁTICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Aplicamos ecuaciones a decisiones de precio y cantidad de un negocio del barrio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos las aplicaciones de las ecuaciones lineales y cuadráticas al comercio. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIONES LINEALES Y CUADRÁTICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos las aplicaciones de las ecuaciones lineales y cuadráticas al comercio. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos decidir con el cálculo en la mano, y evaluamos qué aprendimos al aplicarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIONES LINEALES Y CUADRÁTICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos decidir con el cálculo en la mano, y evaluamos qué aprendimos al aplicarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el informe con la recomendación de precio y cantidad para el negocio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIONES LINEALES Y CUADRÁTICAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el informe con la recomendación de precio y cantidad para el negocio. (Producción)');

-- INTRODUCCIÓN A LA CONTABILIDAD
-- tema: Comercio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Recorremos el comercio de nuestra zona y clasificamos los negocios por su actividad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Recorremos el comercio de nuestra zona y clasificamos los negocios por su actividad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos qué es el comercio y sus formas en nuestra realidad. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos qué es el comercio y sus formas en nuestra realidad. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el comercio de nuestro barrio como sostén de muchas familias, y evaluamos qué aprendimos en el recorrido. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el comercio de nuestro barrio como sostén de muchas familias, y evaluamos qué aprendimos en el recorrido. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el mapa de los comercios de la zona con su clasificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el mapa de los comercios de la zona con su clasificación. (Producción)');
-- tema: Comerciante: requisitos y obligaciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Averiguamos qué trámites hizo un comerciante de nuestra zona para estar registrado y qué obligaciones cumple. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Averiguamos qué trámites hizo un comerciante de nuestra zona para estar registrado y qué obligaciones cumple. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos los requisitos para ser comerciante y las obligaciones que le impone el Código de Comercio. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos los requisitos para ser comerciante y las obligaciones que le impone el Código de Comercio. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la formalidad como derecho del comerciante y no sólo como carga, y evaluamos qué aprendimos al averiguarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la formalidad como derecho del comerciante y no sólo como carga, y evaluamos qué aprendimos al averiguarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la guía de trámites y obligaciones del comerciante para nuestra comunidad. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la guía de trámites y obligaciones del comerciante para nuestra comunidad. (Producción)');
-- tema: Documentos mercantiles
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Reunimos documentos mercantiles reales y los identificamos uno por uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Reunimos documentos mercantiles reales y los identificamos uno por uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los documentos mercantiles y la operación que respalda cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los documentos mercantiles y la operación que respalda cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos exigir y entregar respaldo en cada operación como forma concreta de honradez, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos exigir y entregar respaldo en cada operación como forma concreta de honradez, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el muestrario de documentos mercantiles con su descripción. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el muestrario de documentos mercantiles con su descripción. (Producción)');
-- tema: Definición, campo y división de la contabilidad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Entrevistamos a un contador de nuestra zona sobre qué hace realmente en su trabajo diario. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Entrevistamos a un contador de nuestra zona sobre qué hace realmente en su trabajo diario. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la definición de contabilidad, su campo de acción, su proceso y sus divisiones. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la definición de contabilidad, su campo de acción, su proceso y sus divisiones. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el papel del contador en la vida de una empresa y de sus trabajadores, y evaluamos qué aprendimos en la entrevista. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el papel del contador en la vida de una empresa y de sus trabajadores, y evaluamos qué aprendimos en la entrevista. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el informe de la entrevista con el mapa del trabajo contable. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA CONTABILIDAD' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el informe de la entrevista con el mapa del trabajo contable. (Producción)');

-- ECUACIÓN DE BALANCE
-- tema: Introducción y fundamentos de la partida doble
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Registramos operaciones sencillas de un negocio aplicando la partida doble y comprobamos que cuadre. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Registramos operaciones sencillas de un negocio aplicando la partida doble y comprobamos que cuadre. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la introducción a la ecuación de balance y los fundamentos de la partida doble. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la introducción a la ecuación de balance y los fundamentos de la partida doble. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el método que obliga a que todo tenga respaldo por los dos lados, y evaluamos qué aprendimos al registrar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el método que obliga a que todo tenga respaldo por los dos lados, y evaluamos qué aprendimos al registrar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el registro de las operaciones con su comprobación de igualdad. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el registro de las operaciones con su comprobación de igualdad. (Producción)');
-- tema: Activo, pasivo y patrimonio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Clasificamos en activo, pasivo y patrimonio los bienes y deudas reales de un negocio del barrio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Clasificamos en activo, pasivo y patrimonio los bienes y deudas reales de un negocio del barrio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el activo, el pasivo y el patrimonio y qué representa cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el activo, el pasivo y el patrimonio y qué representa cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos conocer lo que el negocio tiene y lo que debe antes de opinar si va bien, y evaluamos qué aprendimos al clasificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos conocer lo que el negocio tiene y lo que debe antes de opinar si va bien, y evaluamos qué aprendimos al clasificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el inventario clasificado del negocio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el inventario clasificado del negocio. (Producción)');
-- tema: Variaciones en la ecuación de balance
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Registramos operaciones y observamos cómo cambia la ecuación de balance en cada una. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Registramos operaciones y observamos cómo cambia la ecuación de balance en cada una. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las variaciones de la ecuación de balance y su efecto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las variaciones de la ecuación de balance y su efecto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos entender el efecto de cada operación antes de registrarla, y evaluamos qué aprendimos al observar las variaciones. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos entender el efecto de cada operación antes de registrarla, y evaluamos qué aprendimos al observar las variaciones. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el cuadro de variaciones con el efecto de cada operación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el cuadro de variaciones con el efecto de cada operación. (Producción)');
-- tema: Hechos permutativos, modificativos y mixtos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Clasificamos las operaciones del negocio en permutativas, modificativas y mixtas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Clasificamos las operaciones del negocio en permutativas, modificativas y mixtas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos los hechos permutativos, los modificativos y los mixtos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos los hechos permutativos, los modificativos y los mixtos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la precisión al clasificar, de la que depende que el balance diga la verdad, y evaluamos qué aprendimos al clasificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la precisión al clasificar, de la que depende que el balance diga la verdad, y evaluamos qué aprendimos al clasificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la tabla de operaciones clasificada por tipo de hecho. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECUACIÓN DE BALANCE' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la tabla de operaciones clasificada por tipo de hecho. (Producción)');

-- INTRODUCCIÓN A LA ESTADÍSTICA
-- tema: Conceptos básicos y división de la estadística
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Reunimos datos reales de ventas de un negocio del barrio durante varios días. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Reunimos datos reales de ventas de un negocio del barrio durante varios días. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los conceptos básicos de la estadística y su división en descriptiva e inferencial. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los conceptos básicos de la estadística y su división en descriptiva e inferencial. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el dato recogido con constancia, sin el cual no hay análisis posible, y evaluamos qué aprendimos al reunirlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el dato recogido con constancia, sin el cual no hay análisis posible, y evaluamos qué aprendimos al reunirlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos la planilla de datos del negocio con su fuente y su periodo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos la planilla de datos del negocio con su fuente y su periodo. (Producción)');
-- tema: Población y muestra
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Definimos la población y extraemos una muestra de los clientes de un comercio para una encuesta. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Definimos la población y extraemos una muestra de los clientes de un comercio para una encuesta. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos los conceptos de población y muestra y los criterios para muestrear. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos los conceptos de población y muestra y los criterios para muestrear. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la muestra bien elegida, porque una mal tomada hace falsa toda la conclusión, y evaluamos qué aprendimos al definirla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la muestra bien elegida, porque una mal tomada hace falsa toda la conclusión, y evaluamos qué aprendimos al definirla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el diseño de la muestra con su justificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el diseño de la muestra con su justificación. (Producción)');
-- tema: Variables y su clasificación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Clasificamos las variables de nuestra encuesta en cualitativas y cuantitativas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Clasificamos las variables de nuestra encuesta en cualitativas y cuantitativas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las variables estadísticas y su clasificación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las variables estadísticas y su clasificación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos nombrar bien la variable antes de medirla, y evaluamos qué aprendimos al clasificarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos nombrar bien la variable antes de medirla, y evaluamos qué aprendimos al clasificarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el cuadro de variables del estudio con su tipo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el cuadro de variables del estudio con su tipo. (Producción)');
-- tema: Técnicas de recolección de datos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Aplicamos la encuesta diseñada a los clientes del comercio y registramos los resultados. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Aplicamos la encuesta diseñada a los clientes del comercio y registramos los resultados. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos las técnicas de recolección de datos y sus condiciones de aplicación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos las técnicas de recolección de datos y sus condiciones de aplicación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el trato respetuoso con quien nos responde, y evaluamos qué aprendimos al aplicar la encuesta. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el trato respetuoso con quien nos responde, y evaluamos qué aprendimos al aplicar la encuesta. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos los datos recolectados, ordenados y listos para analizar. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INTRODUCCIÓN A LA ESTADÍSTICA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos los datos recolectados, ordenados y listos para analizar. (Producción)');

-- ORGANIZACIÓN DE DATOS
-- tema: Revisión y corrección de datos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Revisamos los datos recolectados, detectamos los errores y los corregimos antes de analizarlos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ORGANIZACIÓN DE DATOS' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Revisamos los datos recolectados, detectamos los errores y los corregimos antes de analizarlos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la revisión y corrección de datos y los errores más frecuentes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ORGANIZACIÓN DE DATOS' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la revisión y corrección de datos y los errores más frecuentes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos limpiar los datos antes de sacar conclusiones, y evaluamos qué aprendimos al revisarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ORGANIZACIÓN DE DATOS' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos limpiar los datos antes de sacar conclusiones, y evaluamos qué aprendimos al revisarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la base de datos depurada con el registro de las correcciones. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ORGANIZACIÓN DE DATOS' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la base de datos depurada con el registro de las correcciones. (Producción)');
-- tema: Distribución de frecuencias
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Construimos la distribución de frecuencias de los datos del negocio estudiado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ORGANIZACIÓN DE DATOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Construimos la distribución de frecuencias de los datos del negocio estudiado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la distribución de frecuencias, sus intervalos y su construcción. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ORGANIZACIÓN DE DATOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la distribución de frecuencias, sus intervalos y su construcción. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos ver el comportamiento del conjunto y no sólo los casos sueltos, y evaluamos qué aprendimos al construirla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ORGANIZACIÓN DE DATOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos ver el comportamiento del conjunto y no sólo los casos sueltos, y evaluamos qué aprendimos al construirla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la tabla de distribución de frecuencias con su interpretación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ORGANIZACIÓN DE DATOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la tabla de distribución de frecuencias con su interpretación. (Producción)');

-- ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN
-- tema: Ventajas y desventajas de las variables
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Comparamos qué informa cada variable de nuestro estudio y cuál conviene para decidir. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Comparamos qué informa cada variable de nuestro estudio y cuál conviene para decidir. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las ventajas y desventajas de los distintos tipos de variable. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las ventajas y desventajas de los distintos tipos de variable. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos elegir la variable que responde la pregunta que importa, y evaluamos qué aprendimos al compararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos elegir la variable que responde la pregunta que importa, y evaluamos qué aprendimos al compararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el informe con la variable elegida y su justificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el informe con la variable elegida y su justificación. (Producción)');
-- tema: Media aritmética
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos la media de las ventas diarias del negocio estudiado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos la media de las ventas diarias del negocio estudiado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la media aritmética, su cálculo y sus límites. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la media aritmética, su cálculo y sus límites. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos saber cuándo el promedio engaña, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos saber cuándo el promedio engaña, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el cálculo de la media con su lectura para el negocio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el cálculo de la media con su lectura para el negocio. (Producción)');
-- tema: Moda y mediana
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos la moda y la mediana de los datos y las comparamos con la media. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos la moda y la mediana de los datos y las comparamos con la media. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la moda y la mediana y cuándo representan mejor al conjunto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la moda y la mediana y cuándo representan mejor al conjunto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos elegir la medida que no distorsione la realidad del negocio, y evaluamos qué aprendimos al compararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos elegir la medida que no distorsione la realidad del negocio, y evaluamos qué aprendimos al compararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el informe con las tres medidas y la recomendación de cuál usar. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el informe con las tres medidas y la recomendación de cuál usar. (Producción)');
-- tema: Media armónica y cuartiles
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos la media armónica y los cuartiles de los datos del estudio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos la media armónica y los cuartiles de los datos del estudio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la media armónica y los cuartiles como medidas de posición. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la media armónica y los cuartiles como medidas de posición. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos las medidas que muestran cómo se reparte el conjunto y no sólo su centro, y evaluamos qué aprendimos al calcularlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos las medidas que muestran cómo se reparte el conjunto y no sólo su centro, y evaluamos qué aprendimos al calcularlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el informe estadístico completo del negocio estudiado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el informe estadístico completo del negocio estudiado. (Producción)');

-- INFORMÁTICA CONTABLE
-- tema: Introducción a la informática y procesador de texto
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Redactamos en el procesador de texto una carta comercial y un informe con su formato. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Redactamos en el procesador de texto una carta comercial y un informe con su formato. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la introducción a la informática y las herramientas del procesador de texto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la introducción a la informática y las herramientas del procesador de texto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos presentar documentos que se puedan leer y archivar, y evaluamos qué aprendimos al redactarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos presentar documentos que se puedan leer y archivar, y evaluamos qué aprendimos al redactarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la carta comercial y el informe con formato profesional. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la carta comercial y el informe con formato profesional. (Producción)');
-- tema: Sistema de contabilidad informático: módulo contable
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Registramos operaciones en el sistema contable informático y emitimos sus reportes. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Registramos operaciones en el sistema contable informático y emitimos sus reportes. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el sistema de contabilidad informático y su módulo contable. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el sistema de contabilidad informático y su módulo contable. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que el sistema acelera pero no piensa: el criterio sigue siendo del contador, y evaluamos qué aprendimos al registrarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que el sistema acelera pero no piensa: el criterio sigue siendo del contador, y evaluamos qué aprendimos al registrarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos los reportes emitidos por el sistema con su verificación manual. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos los reportes emitidos por el sistema con su verificación manual. (Producción)');
-- tema: Hoja electrónica: Excel I y II
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Armamos en la hoja electrónica el libro diario y el mayor con fórmulas que cuadran solas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Armamos en la hoja electrónica el libro diario y el mayor con fórmulas que cuadran solas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la hoja electrónica y las funciones aplicadas al trabajo contable. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la hoja electrónica y las funciones aplicadas al trabajo contable. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la fórmula que evita el error de suma, y evaluamos qué aprendimos al armar los libros. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la fórmula que evita el error de suma, y evaluamos qué aprendimos al armar los libros. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la planilla contable funcionando con datos reales. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la planilla contable funcionando con datos reales. (Producción)');
-- tema: Nuevos formularios electrónicos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Completamos los formularios electrónicos vigentes con los datos de un caso tributario. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Completamos los formularios electrónicos vigentes con los datos de un caso tributario. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos los nuevos formularios electrónicos y su presentación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos los nuevos formularios electrónicos y su presentación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la presentación en plazo, que evita multas a quien confía en nosotros, y evaluamos qué aprendimos al completarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la presentación en plazo, que evita multas a quien confía en nosotros, y evaluamos qué aprendimos al completarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos los formularios completados con su respaldo documental. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INFORMÁTICA CONTABLE' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos los formularios completados con su respaldo documental. (Producción)');

-- INGLÉS COMERCIAL
-- tema: People and jobs
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Presentamos en inglés los cargos y funciones de una empresa que conocemos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Presentamos en inglés los cargos y funciones de una empresa que conocemos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el vocabulario en inglés de las personas y los puestos de trabajo de una empresa. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el vocabulario en inglés de las personas y los puestos de trabajo de una empresa. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos poder presentarnos profesionalmente en otro idioma, y evaluamos qué aprendimos al presentar los cargos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos poder presentarnos profesionalmente en otro idioma, y evaluamos qué aprendimos al presentar los cargos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el organigrama de la empresa rotulado en inglés. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el organigrama de la empresa rotulado en inglés. (Producción)');
-- tema: You and your company
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Describimos en inglés una empresa de nuestra zona: qué hace, dónde está y cuántos trabajan. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Describimos en inglés una empresa de nuestra zona: qué hace, dónde está y cuántos trabajan. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el vocabulario para describir una empresa y su actividad. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el vocabulario para describir una empresa y su actividad. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos presentar lo nuestro ante quien no habla nuestro idioma, y evaluamos qué aprendimos al describirla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos presentar lo nuestro ante quien no habla nuestro idioma, y evaluamos qué aprendimos al describirla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la ficha de la empresa en inglés. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la ficha de la empresa en inglés. (Producción)');
-- tema: Vocabulary of meetings, verbs and collocations
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Representamos en inglés una reunión comercial breve con sus acuerdos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Representamos en inglés una reunión comercial breve con sus acuerdos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el vocabulario de las reuniones, los verbos y las colocaciones más usadas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el vocabulario de las reuniones, los verbos y las colocaciones más usadas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos participar en una reunión sin quedar en silencio por el idioma, y evaluamos qué aprendimos en la representación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos participar en una reunión sin quedar en silencio por el idioma, y evaluamos qué aprendimos en la representación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el acta de la reunión redactada en inglés. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el acta de la reunión redactada en inglés. (Producción)');
-- tema: Marketing and vocabulary in context
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Analizamos en inglés la publicidad de un producto y extraemos su vocabulario comercial. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Analizamos en inglés la publicidad de un producto y extraemos su vocabulario comercial. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el vocabulario de marketing y su uso en contexto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el vocabulario de marketing y su uso en contexto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos leer en su idioma lo que las empresas dicen de sus productos, y evaluamos qué aprendimos al analizar la publicidad. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos leer en su idioma lo que las empresas dicen de sus productos, y evaluamos qué aprendimos al analizar la publicidad. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el glosario comercial inglés-español del trimestre. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='INGLÉS COMERCIAL' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el glosario comercial inglés-español del trimestre. (Producción)');

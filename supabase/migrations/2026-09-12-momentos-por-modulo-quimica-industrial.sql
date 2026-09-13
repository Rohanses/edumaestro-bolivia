-- Química Industrial · Pasos 2 y 3 · momentos por módulo y limpieza
-- Receta: docs/RUTA-CARRERA-BTH.md
-- Continúa 2026-09-12-desglose-numerado-quimica-industrial.sql
--
-- Ninguno de sus momentos estaba atado a un módulo: los 24 eran del área.
-- Cuatro por módulo, uno por tema de primer nivel, agrupados por tema y en el
-- mismo orden en los cuatro tipos. Los tres comunes a las 37 carreras
-- —Creatividad, Modalidades de graduación y Defensa de grado— se quedan con los
-- del área, que son varios y rotan.

-- ── Tres recursos que faltaban ──────────────────────────────────────────────
-- El banco eran cinco y los cinco de laboratorio: en las semanas de ofimática,
-- inglés o proyectos la columna Recursos ofrecía material de vidrio.
insert into cat_recursos_didacticos (id, nivel, area, titulo, tipo)
select * from (values
  ('b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid, 'BTH', 'Química Industrial',
   'Computadora con hoja de cálculo', 'digital'),
  ('c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid, 'BTH', 'Química Industrial',
   'Muestras y reactivos del proceso industrial', 'material'),
  ('d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid, 'BTH', 'Química Industrial',
   'Normativa y fichas técnicas de la industria', 'digital')
) as v(id, nivel, area, titulo, tipo)
 where not exists (select 1 from cat_recursos_didacticos r
                    where r.nivel='BTH' and r.area='Química Industrial' and r.titulo = v.titulo);

-- ── Paso 3 · duplicados del área y etiqueta ─────────────────────────────────
delete from cat_momentos_formativos m
 where m.nivel='BTH' and m.area='Química Industrial' and m.contenido_id is null
   and m.ctid <> (select min(m2.ctid) from cat_momentos_formativos m2
                   where m2.nivel=m.nivel and m2.area=m.area and m2.contenido_id is null
                     and m2.momento=m.momento and m2.texto=m.texto);

update cat_momentos_formativos
   set texto = texto || case when texto ~ '\.\s*$' then '' else '.' end || ' (' || momento || ')'
 where nivel='BTH' and area='Química Industrial'
   and texto !~ '\((Práctica|Teoría|Valoración|Producción)\)\s*\.?\s*$';

-- SEGURIDAD Y SALUD OCUPACIONAL
-- tema: Normas de seguridad industrial ISO 45001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Recorremos el laboratorio con una lista de verificación y anotamos los riesgos: reactivos, mecheros, vidrio y ventilación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Recorremos el laboratorio con una lista de verificación y anotamos los riesgos: reactivos, mecheros, vidrio y ventilación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la norma ISO 45001 y las normas técnicas que debe cumplir un laboratorio de química. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la norma ISO 45001 y las normas técnicas que debe cumplir un laboratorio de química. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que la seguridad del laboratorio es un acuerdo del grupo y no una orden de afuera, y evaluamos qué aprendimos al revisarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que la seguridad del laboratorio es un acuerdo del grupo y no una orden de afuera, y evaluamos qué aprendimos al revisarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el reglamento de seguridad del laboratorio y lo firmamos entre todas y todos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el reglamento de seguridad del laboratorio y lo firmamos entre todas y todos. (Producción)');
-- tema: Indumentaria e implementos de seguridad y bioseguridad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Trabajamos una jornada completa con mandil, lentes y guantes, y comprobamos el uso de la campana de extracción. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Trabajamos una jornada completa con mandil, lentes y guantes, y comprobamos el uso de la campana de extracción. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos los equipos de protección personal y los protectores corporales que exige el trabajo con reactivos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos los equipos de protección personal y los protectores corporales que exige el trabajo con reactivos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que un descuido con un reactivo no se arregla después, y evaluamos qué aprendimos al usar el equipo completo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que un descuido con un reactivo no se arregla después, y evaluamos qué aprendimos al usar el equipo completo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Armamos el puesto de equipo de protección del laboratorio, con su responsable y su reposición. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Armamos el puesto de equipo de protección del laboratorio, con su responsable y su reposición. (Producción)');
-- tema: Señalización de seguridad industrial
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Colocamos la señalización que falta en el laboratorio y marcamos duchas, lavaojos y salidas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Colocamos la señalización que falta en el laboratorio y marcamos duchas, lavaojos y salidas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la señalización de seguridad industrial y el significado de cada forma y cada color. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la señalización de seguridad industrial y el significado de cada forma y cada color. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que una señal bien puesta orienta a quien entra por primera vez, y evaluamos qué aprendimos al señalizarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que una señal bien puesta orienta a quien entra por primera vez, y evaluamos qué aprendimos al señalizarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el plano señalizado del laboratorio a la dirección de la unidad educativa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el plano señalizado del laboratorio a la dirección de la unidad educativa. (Producción)');
-- tema: Código de colores de seguridad industrial
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Aplicamos el código de colores a los envases y estantes de reactivos, revisando sus hojas de seguridad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Aplicamos el código de colores a los envases y estantes de reactivos, revisando sus hojas de seguridad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el código de colores de seguridad industrial y la clasificación de reactivos por riesgo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el código de colores de seguridad industrial y la clasificación de reactivos por riesgo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el orden que evita mezclar lo que no debe mezclarse, y evaluamos qué aprendimos al aplicarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el orden que evita mezclar lo que no debe mezclarse, y evaluamos qué aprendimos al aplicarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el inventario de reactivos del laboratorio, clasificado por riesgo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el inventario de reactivos del laboratorio, clasificado por riesgo. (Producción)');

-- PRIMEROS AUXILIOS
-- tema: Los primeros auxilios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Revisamos el botiquín del laboratorio, comprobamos su contenido y sus fechas y reponemos lo que falta. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Revisamos el botiquín del laboratorio, comprobamos su contenido y sus fechas y reponemos lo que falta. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos qué son los primeros auxilios y los principios básicos de actuación ante un accidente. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos qué son los primeros auxilios y los principios básicos de actuación ante un accidente. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el cuidado de la vida como primer deber del laboratorio, y evaluamos qué aprendimos al revisar el botiquín. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el cuidado de la vida como primer deber del laboratorio, y evaluamos qué aprendimos al revisar el botiquín. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Armamos el botiquín del laboratorio con su lista de contenido y el directorio de emergencias. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Armamos el botiquín del laboratorio con su lista de contenido y el directorio de emergencias. (Producción)');
-- tema: Normas de actuación en primeros auxilios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Simulamos una salpicadura de ácido y una quemadura y aplicamos la atención que corresponde. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Simulamos una salpicadura de ácido y una quemadura y aplicamos la atención que corresponde. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos las normas de actuación ante los accidentes propios de un laboratorio químico. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos las normas de actuación ante los accidentes propios de un laboratorio químico. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la serenidad para ayudar sin empeorar la situación, y evaluamos qué aprendimos en la simulación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la serenidad para ayudar sin empeorar la situación, y evaluamos qué aprendimos en la simulación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos la cartilla de primeros auxilios del laboratorio con los tres accidentes más probables. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos la cartilla de primeros auxilios del laboratorio con los tres accidentes más probables. (Producción)');
-- tema: Reconocimiento de signos vitales y reanimación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Practicamos el reconocimiento de signos vitales y las maniobras de reanimación por turnos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Practicamos el reconocimiento de signos vitales y las maniobras de reanimación por turnos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos los signos vitales, su reconocimiento y el procedimiento de reanimación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos los signos vitales, su reconocimiento y el procedimiento de reanimación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que saber reanimar puede devolver una vida a una familia, y evaluamos qué aprendimos al practicar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que saber reanimar puede devolver una vida a una familia, y evaluamos qué aprendimos al practicar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la demostración de reanimación ante el curso, paso por paso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la demostración de reanimación ante el curso, paso por paso. (Producción)');
-- tema: Material, locales y tipos de riesgo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Identificamos los tipos de riesgo del laboratorio y verificamos que la ducha y el lavaojos funcionen. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Identificamos los tipos de riesgo del laboratorio y verificamos que la ducha y el lavaojos funcionen. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el material y los locales de primeros auxilios y los tipos de riesgo químico. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el material y los locales de primeros auxilios y los tipos de riesgo químico. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos nombrar el riesgo como primer paso para evitarlo, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos nombrar el riesgo como primer paso para evitarlo, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el mapa de riesgos del laboratorio con la ubicación de sus elementos de emergencia. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el mapa de riesgos del laboratorio con la ubicación de sus elementos de emergencia. (Producción)');

-- DERECHO LABORAL
-- tema: Derecho al trabajo y al empleo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Entrevistamos a alguien que trabaje en una industria o laboratorio de nuestra zona sobre sus condiciones de trabajo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Entrevistamos a alguien que trabaje en una industria o laboratorio de nuestra zona sobre sus condiciones de trabajo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos el derecho al trabajo y al empleo y su reconocimiento en la Constitución y en la ley. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos el derecho al trabajo y al empleo y su reconocimiento en la Constitución y en la ley. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el trabajo digno como un derecho de toda la comunidad, y evaluamos qué aprendimos en la entrevista. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el trabajo digno como un derecho de toda la comunidad, y evaluamos qué aprendimos en la entrevista. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el informe de las entrevistas con lo encontrado sobre el rubro en nuestra zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el informe de las entrevistas con lo encontrado sobre el rubro en nuestra zona. (Producción)');
-- tema: Ley General del Trabajo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Comparamos lo que cuentan los trabajadores entrevistados con lo que establece la Ley General del Trabajo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Comparamos lo que cuentan los trabajadores entrevistados con lo que establece la Ley General del Trabajo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la Ley General del Trabajo en lo que toca al trabajo industrial: jornada, riesgos y seguridad social. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la Ley General del Trabajo en lo que toca al trabajo industrial: jornada, riesgos y seguridad social. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos conocer la ley como forma de no quedar a merced de nadie, y evaluamos qué aprendimos al compararla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos conocer la ley como forma de no quedar a merced de nadie, y evaluamos qué aprendimos al compararla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el cuadro comparativo entre la ley y la práctica en las industrias visitadas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el cuadro comparativo entre la ley y la práctica en las industrias visitadas. (Producción)');
-- tema: Responsabilidades y derechos del trabajador y empleador
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Analizamos un caso de riesgo laboral en la industria química y determinamos qué correspondía a cada parte. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Analizamos un caso de riesgo laboral en la industria química y determinamos qué correspondía a cada parte. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos las responsabilidades y los derechos que la ley asigna al trabajador y al empleador. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos las responsabilidades y los derechos que la ley asigna al trabajador y al empleador. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que en la industria química la seguridad es obligación del empleador y derecho de quien trabaja, y evaluamos qué aprendimos al analizar el caso. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que en la industria química la seguridad es obligación del empleador y derecho de quien trabaja, y evaluamos qué aprendimos al analizar el caso. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Redactamos la cartilla de derechos y obligaciones del trabajador de la industria química. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='DERECHO LABORAL' limit 1),
       array['d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Redactamos la cartilla de derechos y obligaciones del trabajador de la industria química. (Producción)');

-- SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001
-- tema: Sistemas de gestión ambiental ISO 14001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Registramos durante una semana qué residuos genera el laboratorio y los clasificamos por tipo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Registramos durante una semana qué residuos genera el laboratorio y los clasificamos por tipo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos qué es un sistema de gestión ambiental y qué exige la norma ISO 14001 a una industria química. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos qué es un sistema de gestión ambiental y qué exige la norma ISO 14001 a una industria química. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que un laboratorio también contamina y que sus residuos son especialmente delicados, y evaluamos qué aprendimos al medirlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que un laboratorio también contamina y que sus residuos son especialmente delicados, y evaluamos qué aprendimos al medirlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el diagnóstico ambiental del laboratorio con sus residuos y su destino actual. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el diagnóstico ambiental del laboratorio con sus residuos y su destino actual. (Producción)');
-- tema: Consumo responsable del agua y la energía
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Medimos el consumo de agua y de energía del laboratorio durante una práctica completa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Medimos el consumo de agua y de energía del laboratorio durante una práctica completa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el uso responsable de los recursos naturales, el manejo del agua y el ahorro de energía. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el uso responsable de los recursos naturales, el manejo del agua y el ahorro de energía. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que el agua que sale del laboratorio llega al mismo río que usa la comunidad, y evaluamos qué aprendimos al medir. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que el agua que sale del laboratorio llega al mismo río que usa la comunidad, y evaluamos qué aprendimos al medir. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el plan de ahorro de agua y energía del laboratorio con metas medibles. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el plan de ahorro de agua y energía del laboratorio con metas medibles. (Producción)');
-- tema: Manejo de residuos sólidos y líquidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Separamos y neutralizamos los residuos de una práctica antes de desecharlos, siguiendo su hoja de seguridad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Separamos y neutralizamos los residuos de una práctica antes de desecharlos, siguiendo su hoja de seguridad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos el manejo de residuos sólidos y líquidos y las políticas ambientales acústicas, visuales y respiratorias. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos el manejo de residuos sólidos y líquidos y las políticas ambientales acústicas, visuales y respiratorias. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos neutralizar antes de desechar, aunque lleve más tiempo, y evaluamos qué aprendimos al hacerlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos neutralizar antes de desechar, aunque lleve más tiempo, y evaluamos qué aprendimos al hacerlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Implementamos el procedimiento de disposición de residuos del laboratorio, con su registro. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Implementamos el procedimiento de disposición de residuos del laboratorio, con su registro. (Producción)');
-- tema: Contaminación y empresas que cumplen la ISO 14001 en Bolivia
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Investigamos qué industrias químicas de Bolivia cumplen la ISO 14001 y qué hacen distinto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Investigamos qué industrias químicas de Bolivia cumplen la ISO 14001 y qué hacen distinto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la contaminación que genera la industria química y los casos de empresas certificadas en el país. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la contaminación que genera la industria química y los casos de empresas certificadas en el país. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que producir sin contaminar es posible y ya se hace en Bolivia, y evaluamos qué aprendimos al investigarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que producir sin contaminar es posible y ya se hace en Bolivia, y evaluamos qué aprendimos al investigarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el informe con los casos encontrados y lo aplicable a nuestro laboratorio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el informe con los casos encontrados y lo aplicable a nuestro laboratorio. (Producción)');

-- MATEMÁTICA PARA QUÍMICA INDUSTRIAL
-- tema: Proporcionalidad y porcentaje
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Resolvemos problemas de proporcionalidad con las concentraciones y cantidades de una formulación real. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Resolvemos problemas de proporcionalidad con las concentraciones y cantidades de una formulación real. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la proporcionalidad, las razones, la regla de tres y el porcentaje aplicados a la química. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la proporcionalidad, las razones, la regla de tres y el porcentaje aplicados a la química. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el cálculo exacto, del que depende que una formulación funcione o se pierda, y evaluamos qué aprendimos al resolverlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el cálculo exacto, del que depende que una formulación funcione o se pierda, y evaluamos qué aprendimos al resolverlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el cuadernillo de problemas resueltos con formulaciones del laboratorio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el cuadernillo de problemas resueltos con formulaciones del laboratorio. (Producción)');
-- tema: Determinación de costos unitarios y de producción
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Calculamos el costo de producir un lote de un producto del laboratorio, insumo por insumo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Calculamos el costo de producir un lote de un producto del laboratorio, insumo por insumo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la determinación del costo unitario y del costo de producción en la industria química. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la determinación del costo unitario y del costo de producción en la industria química. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos conocer el costo real antes de ofrecer un producto, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos conocer el costo real antes de ofrecer un producto, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la hoja de costos del producto elaborado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la hoja de costos del producto elaborado. (Producción)');
-- tema: Determinación del punto de equilibrio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Calculamos cuántas unidades hay que vender para cubrir los costos de una pequeña producción. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Calculamos cuántas unidades hay que vender para cubrir los costos de una pequeña producción. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos el punto de equilibrio y su lectura para una unidad productiva. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos el punto de equilibrio y su lectura para una unidad productiva. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos saber desde qué punto un emprendimiento se sostiene, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos saber desde qué punto un emprendimiento se sostiene, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el gráfico del punto de equilibrio de la producción analizada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el gráfico del punto de equilibrio de la producción analizada. (Producción)');
-- tema: Manejo de costos con hojas de cálculo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Armamos en la computadora la hoja de costos del laboratorio, con sus fórmulas funcionando. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Armamos en la computadora la hoja de costos del laboratorio, con sus fórmulas funcionando. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el manejo de costos en hojas de cálculo aplicado a la producción química. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el manejo de costos en hojas de cálculo aplicado a la producción química. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la herramienta que recalcula sola cuando cambia el precio de un reactivo, y evaluamos qué aprendimos al armarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la herramienta que recalcula sola cuando cambia el precio de un reactivo, y evaluamos qué aprendimos al armarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos la hoja de cálculo de costos lista para usar con cualquier producto. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATEMÁTICA PARA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos la hoja de cálculo de costos lista para usar con cualquier producto. (Producción)');

-- QUÍMICA GENERAL
-- tema: Mezclas químicas y soluciones ideales
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Preparamos mezclas y soluciones de distinta concentración y las rotulamos con su composición. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Preparamos mezclas y soluciones de distinta concentración y las rotulamos con su composición. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos las mezclas químicas y las soluciones ideales y sus propiedades. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos las mezclas químicas y las soluciones ideales y sus propiedades. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos rotular toda solución preparada, porque una sin rótulo es un peligro, y evaluamos qué aprendimos al prepararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos rotular toda solución preparada, porque una sin rótulo es un peligro, y evaluamos qué aprendimos al prepararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el registro de soluciones del laboratorio con su rotulado completo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el registro de soluciones del laboratorio con su rotulado completo. (Producción)');
-- tema: Procesos físicos y químicos en la industria
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Identificamos en un proceso industrial de nuestra región qué cambios son físicos y cuáles químicos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Identificamos en un proceso industrial de nuestra región qué cambios son físicos y cuáles químicos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos los procesos físicos y químicos que intervienen en la industria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos los procesos físicos y químicos que intervienen en la industria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos entender qué ocurre realmente en el reactor antes de operarlo, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos entender qué ocurre realmente en el reactor antes de operarlo, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el esquema del proceso con sus cambios físicos y químicos señalados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el esquema del proceso con sus cambios físicos y químicos señalados. (Producción)');
-- tema: Conservantes y tensoactivos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Comparamos el efecto de un conservante natural y uno químico, y probamos el poder de un tensoactivo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Comparamos el efecto de un conservante natural y uno químico, y probamos el poder de un tensoactivo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos los conservantes químicos y naturales y los tensoactivos y su función. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos los conservantes químicos y naturales y los tensoactivos y su función. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos conocer lo que se agrega a los productos que consume nuestra familia, y evaluamos qué aprendimos en las pruebas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos conocer lo que se agrega a los productos que consume nuestra familia, y evaluamos qué aprendimos en las pruebas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el informe comparativo de los conservantes y del tensoactivo probados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el informe comparativo de los conservantes y del tensoactivo probados. (Producción)');
-- tema: Transferencia de masa, calentamiento y separación de mezclas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Separamos una mezcla por los métodos que correspondan y medimos la temperatura en cada etapa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Separamos una mezcla por los métodos que correspondan y medimos la temperatura en cada etapa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos los métodos de transferencia de masa, de calentamiento y de separación de mezclas, y la diferencia entre calor y temperatura. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos los métodos de transferencia de masa, de calentamiento y de separación de mezclas, y la diferencia entre calor y temperatura. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el control de la temperatura, que define si el proceso funciona o se arruina, y evaluamos qué aprendimos al separar la mezcla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el control de la temperatura, que define si el proceso funciona o se arruina, y evaluamos qué aprendimos al separar la mezcla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el informe de separación con los métodos aplicados y sus rendimientos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el informe de separación con los métodos aplicados y sus rendimientos. (Producción)');

-- MATERIALES Y EQUIPOS DE LABORATORIO
-- tema: Normas de seguridad e higiene en el laboratorio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Aplicamos el procedimiento de ingreso, trabajo y salida del laboratorio durante una práctica completa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Aplicamos el procedimiento de ingreso, trabajo y salida del laboratorio durante una práctica completa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos las normas de seguridad e higiene propias del laboratorio de química. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos las normas de seguridad e higiene propias del laboratorio de química. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el procedimiento que protege a todo el grupo, y evaluamos qué aprendimos al aplicarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el procedimiento que protege a todo el grupo, y evaluamos qué aprendimos al aplicarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el instructivo de ingreso y trabajo del laboratorio y lo fijamos en la puerta. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['c76f86cf-d859-41b8-8e24-439db1183c02'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el instructivo de ingreso y trabajo del laboratorio y lo fijamos en la puerta. (Producción)');
-- tema: Reconocimiento y clasificación de los materiales
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Reconocemos y clasificamos el material de vidrio y de metal del laboratorio, y lo ordenamos en su lugar. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Reconocemos y clasificamos el material de vidrio y de metal del laboratorio, y lo ordenamos en su lugar. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el reconocimiento y la clasificación de los materiales de laboratorio. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el reconocimiento y la clasificación de los materiales de laboratorio. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el cuidado del material de vidrio, que es caro y se rompe con un descuido, y evaluamos qué aprendimos al clasificarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el cuidado del material de vidrio, que es caro y se rompe con un descuido, y evaluamos qué aprendimos al clasificarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el inventario del laboratorio con el material clasificado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el inventario del laboratorio con el material clasificado. (Producción)');
-- tema: Limpieza de los materiales de laboratorio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Lavamos y secamos el material siguiendo el procedimiento según el residuo que contuvo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Lavamos y secamos el material siguiendo el procedimiento según el residuo que contuvo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos las técnicas de limpieza del material de laboratorio y sus criterios. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos las técnicas de limpieza del material de laboratorio y sus criterios. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el material limpio, sin el cual el análisis siguiente mide nuestra suciedad, y evaluamos qué aprendimos al lavarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el material limpio, sin el cual el análisis siguiente mide nuestra suciedad, y evaluamos qué aprendimos al lavarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el procedimiento de limpieza del material del laboratorio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el procedimiento de limpieza del material del laboratorio. (Producción)');
-- tema: Función de los equipos y lectura de sus datos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Operamos los equipos del laboratorio y leemos e interpretamos los datos que entregan. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Operamos los equipos del laboratorio y leemos e interpretamos los datos que entregan. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la función de los equipos de laboratorio y la lectura e interpretación de sus datos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la función de los equipos de laboratorio y la lectura e interpretación de sus datos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos leer bien el dato que da el equipo, porque de él sale toda la conclusión, y evaluamos qué aprendimos al operarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos leer bien el dato que da el equipo, porque de él sale toda la conclusión, y evaluamos qué aprendimos al operarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la ficha de cada equipo con su función y la lectura de sus datos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MATERIALES Y EQUIPOS DE LABORATORIO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la ficha de cada equipo con su función y la lectura de sus datos. (Producción)');

-- QUÍMICA INORGÁNICA
-- tema: Estructura atómica
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Construimos modelos de átomos y los relacionamos con su posición en la tabla periódica. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Construimos modelos de átomos y los relacionamos con su posición en la tabla periódica. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la estructura atómica y su relación con las propiedades de los elementos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la estructura atómica y su relación con las propiedades de los elementos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos entender de qué está hecho aquello con lo que trabajamos, y evaluamos qué aprendimos al construir los modelos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos entender de qué está hecho aquello con lo que trabajamos, y evaluamos qué aprendimos al construir los modelos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el mural de estructura atómica con los elementos de uso industrial. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el mural de estructura atómica con los elementos de uso industrial. (Producción)');
-- tema: Enlace químico
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Identificamos el tipo de enlace en muestras reales observando su comportamiento al disolverse y conducir. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Identificamos el tipo de enlace en muestras reales observando su comportamiento al disolverse y conducir. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos los tipos de enlace químico y las propiedades que cada uno da a la sustancia. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos los tipos de enlace químico y las propiedades que cada uno da a la sustancia. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos explicar el comportamiento de una sustancia por su enlace y no por costumbre, y evaluamos qué aprendimos en las pruebas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos explicar el comportamiento de una sustancia por su enlace y no por costumbre, y evaluamos qué aprendimos en las pruebas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la tabla de muestras con su tipo de enlace y la prueba que lo demuestra. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la tabla de muestras con su tipo de enlace y la prueba que lo demuestra. (Producción)');
-- tema: Nomenclatura de compuestos complejos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Nombramos y formulamos los compuestos de los reactivos que hay en el laboratorio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Nombramos y formulamos los compuestos de los reactivos que hay en el laboratorio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la nomenclatura de los compuestos complejos y sus reglas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la nomenclatura de los compuestos complejos y sus reglas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos nombrar bien un compuesto, porque un error de nombre puede ser un accidente, y evaluamos qué aprendimos al formularlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos nombrar bien un compuesto, porque un error de nombre puede ser un accidente, y evaluamos qué aprendimos al formularlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el listado de reactivos del laboratorio con su nombre y su fórmula correctos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el listado de reactivos del laboratorio con su nombre y su fórmula correctos. (Producción)');
-- tema: Estequiometría y principales compuestos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Calculamos las cantidades de una reacción y comprobamos el rendimiento real en el laboratorio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Calculamos las cantidades de una reacción y comprobamos el rendimiento real en el laboratorio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la estequiometría y el estudio de los principales compuestos de C, H, O, N y S. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la estequiometría y el estudio de los principales compuestos de C, H, O, N y S. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la diferencia entre el rendimiento teórico y el real, que es donde se aprende, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la diferencia entre el rendimiento teórico y el real, que es donde se aprende, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe de la reacción con su cálculo estequiométrico y su rendimiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA INORGÁNICA' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe de la reacción con su cálculo estequiométrico y su rendimiento. (Producción)');

-- INGLÉS TÉCNICO MACHINES AND EQUIPMENTS
-- tema: Types of machines and equipments
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Rotulamos en inglés los equipos del laboratorio con tarjetas sobre cada uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Rotulamos en inglés los equipos del laboratorio con tarjetas sobre cada uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos el vocabulario en inglés de las máquinas y equipos de la industria química. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos el vocabulario en inglés de las máquinas y equipos de la industria química. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que el manual de un equipo importado viene en inglés y leerlo nos hace autónomos, y evaluamos qué aprendimos al rotular. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que el manual de un equipo importado viene en inglés y leerlo nos hace autónomos, y evaluamos qué aprendimos al rotular. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el glosario ilustrado inglés-español de los equipos del laboratorio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el glosario ilustrado inglés-español de los equipos del laboratorio. (Producción)');
-- tema: Specific information and special vocabulary
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Leemos la ficha técnica en inglés de un equipo o un reactivo y ubicamos los datos que se nos piden. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Leemos la ficha técnica en inglés de un equipo o un reactivo y ubicamos los datos que se nos piden. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el vocabulario específico de fichas técnicas y hojas de seguridad en inglés. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el vocabulario específico de fichas técnicas y hojas de seguridad en inglés. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos leer una hoja de seguridad en su idioma original, y evaluamos qué aprendimos al buscar los datos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos leer una hoja de seguridad en su idioma original, y evaluamos qué aprendimos al buscar los datos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la ficha técnica traducida de un equipo o reactivo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la ficha técnica traducida de un equipo o reactivo. (Producción)');
-- tema: Maintenance and procedures
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Seguimos en inglés las instrucciones de mantenimiento de un equipo y ejecutamos el procedimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Seguimos en inglés las instrucciones de mantenimiento de un equipo y ejecutamos el procedimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos el lenguaje de los procedimientos e instrucciones de mantenimiento en inglés. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos el lenguaje de los procedimientos e instrucciones de mantenimiento en inglés. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos seguir el procedimiento tal como está escrito, y evaluamos qué aprendimos al ejecutarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos seguir el procedimiento tal como está escrito, y evaluamos qué aprendimos al ejecutarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos la hoja de mantenimiento bilingüe del equipo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos la hoja de mantenimiento bilingüe del equipo. (Producción)');
-- tema: Technical worksheets and processes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Completamos en inglés la hoja de trabajo del proceso que realizamos esa semana. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Completamos en inglés la hoja de trabajo del proceso que realizamos esa semana. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la estructura de las technical worksheets y el vocabulario de los procesos técnicos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la estructura de las technical worksheets y el vocabulario de los procesos técnicos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos dejar el trabajo documentado para quien lo continúe, y evaluamos qué aprendimos al completarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos dejar el trabajo documentado para quien lo continúe, y evaluamos qué aprendimos al completarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos la carpeta de technical worksheets del trimestre. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos la carpeta de technical worksheets del trimestre. (Producción)');

-- ANÁLISIS QUÍMICO CUALITATIVO
-- tema: Introducción y propiedades organolépticas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Describimos las propiedades organolépticas de varias muestras y registramos lo observado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Describimos las propiedades organolépticas de varias muestras y registramos lo observado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la introducción al análisis cualitativo y las propiedades organolépticas de la materia. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la introducción al análisis cualitativo y las propiedades organolépticas de la materia. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos describir lo que se observa y no lo que se espera observar, y evaluamos qué aprendimos al registrarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos describir lo que se observa y no lo que se espera observar, y evaluamos qué aprendimos al registrarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos la ficha de observación de las muestras analizadas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos la ficha de observación de las muestras analizadas. (Producción)');
-- tema: Potencial hidrógeno
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Medimos el pH de muestras del entorno —agua, suelo, productos de limpieza— y comparamos los resultados. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Medimos el pH de muestras del entorno —agua, suelo, productos de limpieza— y comparamos los resultados. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el potencial hidrógeno, su escala y su significado en los procesos industriales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el potencial hidrógeno, su escala y su significado en los procesos industriales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos conocer la acidez del agua de nuestra comunidad, y evaluamos qué aprendimos al medirla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos conocer la acidez del agua de nuestra comunidad, y evaluamos qué aprendimos al medirla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la tabla de pH de las muestras del entorno con su interpretación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la tabla de pH de las muestras del entorno con su interpretación. (Producción)');
-- tema: Operaciones generales y ensayos por vía seca y húmeda
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Realizamos ensayos por vía seca y por vía húmeda sobre las muestras, siguiendo el procedimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Realizamos ensayos por vía seca y por vía húmeda sobre las muestras, siguiendo el procedimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos las operaciones generales del análisis cualitativo y los ensayos por vía seca y húmeda. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos las operaciones generales del análisis cualitativo y los ensayos por vía seca y húmeda. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el método ordenado que permite repetir el ensayo y obtener lo mismo, y evaluamos qué aprendimos al realizarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el método ordenado que permite repetir el ensayo y obtener lo mismo, y evaluamos qué aprendimos al realizarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el informe de los ensayos con sus resultados y sus condiciones. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el informe de los ensayos con sus resultados y sus condiciones. (Producción)');
-- tema: Clasificación de cationes y control de calidad cualitativo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Identificamos los cationes de una muestra siguiendo la marcha analítica de los grupos I a V. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Identificamos los cationes de una muestra siguiendo la marcha analítica de los grupos I a V. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la clasificación analítica de los cationes de los grupos I a V y el control de calidad cualitativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la clasificación analítica de los cationes de los grupos I a V y el control de calidad cualitativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el análisis que confirma lo que un producto dice tener, y evaluamos qué aprendimos en la marcha analítica. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el análisis que confirma lo que un producto dice tener, y evaluamos qué aprendimos en la marcha analítica. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe de identificación de cationes con su marcha analítica documentada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS QUÍMICO CUALITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe de identificación de cationes con su marcha analítica documentada. (Producción)');

-- OPERACIONES Y PROCESOS UNITARIOS
-- tema: Destilación y evaporación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Destilamos una mezcla y concentramos otra por evaporación, controlando la temperatura. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Destilamos una mezcla y concentramos otra por evaporación, controlando la temperatura. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la destilación y la evaporación como operaciones unitarias y sus parámetros. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la destilación y la evaporación como operaciones unitarias y sus parámetros. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el control de la temperatura, del que depende la pureza del producto, y evaluamos qué aprendimos al destilar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el control de la temperatura, del que depende la pureza del producto, y evaluamos qué aprendimos al destilar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el destilado obtenido con su registro de temperatura y su rendimiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el destilado obtenido con su registro de temperatura y su rendimiento. (Producción)');
-- tema: Absorción y extracción
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Realizamos una extracción de un principio activo de una planta de nuestra región. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Realizamos una extracción de un principio activo de una planta de nuestra región. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la absorción y la extracción como operaciones de separación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la absorción y la extracción como operaciones de separación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos aprovechar las plantas de nuestra región con técnica y no por ensayo, y evaluamos qué aprendimos en la extracción. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos aprovechar las plantas de nuestra región con técnica y no por ensayo, y evaluamos qué aprendimos en la extracción. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el extracto obtenido con su ficha de proceso y su rendimiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el extracto obtenido con su ficha de proceso y su rendimiento. (Producción)');
-- tema: Oxidación, reducción y cristalización
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Realizamos una reacción de óxido-reducción y cristalizamos el producto obtenido. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Realizamos una reacción de óxido-reducción y cristalizamos el producto obtenido. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la oxidación y la reducción y la cristalización como operación unitaria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la oxidación y la reducción y la cristalización como operación unitaria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la paciencia que exige una buena cristalización, y evaluamos qué aprendimos al obtener los cristales. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la paciencia que exige una buena cristalización, y evaluamos qué aprendimos al obtener los cristales. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos los cristales obtenidos con su informe de proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos los cristales obtenidos con su informe de proceso. (Producción)');
-- tema: Combustión, fermentación y saponificación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Elaboramos jabón por saponificación y seguimos una fermentación, registrando sus condiciones. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Elaboramos jabón por saponificación y seguimos una fermentación, registrando sus condiciones. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la combustión, la fermentación y la saponificación y sus aplicaciones industriales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la combustión, la fermentación y la saponificación y sus aplicaciones industriales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que con estos procesos se puede producir algo vendible en nuestra propia comunidad, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que con estos procesos se puede producir algo vendible en nuestra propia comunidad, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el jabón elaborado y el informe de la fermentación con sus registros. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OPERACIONES Y PROCESOS UNITARIOS' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el jabón elaborado y el informe de la fermentación con sus registros. (Producción)');

-- APLICACIÓN DE LA QUÍMICA INDUSTRIAL
-- tema: Diagramas de flujo y tratamiento de aguas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Dibujamos el diagrama de flujo de un proceso y analizamos el agua de nuestra comunidad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Dibujamos el diagrama de flujo de un proceso y analizamos el agua de nuestra comunidad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos los métodos de la industria química en diagramas de flujo y el tratamiento de aguas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos los métodos de la industria química en diagramas de flujo y el tratamiento de aguas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el agua tratada como derecho de la comunidad y no como lujo, y evaluamos qué aprendimos al analizarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el agua tratada como derecho de la comunidad y no como lujo, y evaluamos qué aprendimos al analizarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe del análisis del agua con el tratamiento que necesitaría. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe del análisis del agua con el tratamiento que necesitaría. (Producción)');
-- tema: Industrias del cemento, la cerámica y el vidrio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Visitamos o documentamos una industria de materiales de nuestra región y seguimos su proceso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Visitamos o documentamos una industria de materiales de nuestra región y seguimos su proceso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos las industrias del cemento, la cerámica y el vidrio y sus procesos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos las industrias del cemento, la cerámica y el vidrio y sus procesos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos las industrias que dan empleo en nuestra región y lo que exigen de quien trabaja en ellas, y evaluamos qué aprendimos al documentarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos las industrias que dan empleo en nuestra región y lo que exigen de quien trabaja en ellas, y evaluamos qué aprendimos al documentarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el diagrama de flujo de la industria visitada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el diagrama de flujo de la industria visitada. (Producción)');
-- tema: Industrias de ácidos y del amoniaco
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Estudiamos la hoja de seguridad de los ácidos industriales y las precauciones que exige cada uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Estudiamos la hoja de seguridad de los ácidos industriales y las precauciones que exige cada uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos las industrias del ácido sulfúrico, clorhídrico y nítrico y la del amoniaco. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos las industrias del ácido sulfúrico, clorhídrico y nítrico y la del amoniaco. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el respeto por sustancias que en la industria se manejan por toneladas, y evaluamos qué aprendimos al leer sus hojas de seguridad. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el respeto por sustancias que en la industria se manejan por toneladas, y evaluamos qué aprendimos al leer sus hojas de seguridad. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el cuadro de los ácidos industriales con su riesgo y su manejo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el cuadro de los ácidos industriales con su riesgo y su manejo. (Producción)');
-- tema: Abonos y productos de limpieza según las vocaciones productivas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Elaboramos un producto de limpieza o un abono con insumos accesibles y calculamos su costo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Elaboramos un producto de limpieza o un abono con insumos accesibles y calculamos su costo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la industria de abonos químicos y de productos de limpieza y las vocaciones productivas de la región. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la industria de abonos químicos y de productos de limpieza y las vocaciones productivas de la región. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos producir lo que nuestra comunidad compra afuera, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos producir lo que nuestra comunidad compra afuera, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el producto elaborado con su formulación, su rotulado y su costo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='APLICACIÓN DE LA QUÍMICA INDUSTRIAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el producto elaborado con su formulación, su rotulado y su costo. (Producción)');

-- OFIMÁTICA APLICADA
-- tema: Procesadores de texto
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Redactamos en el procesador de texto el informe de una práctica con su formato y sus tablas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Redactamos en el procesador de texto el informe de una práctica con su formato y sus tablas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos las herramientas del procesador de texto aplicadas al informe técnico. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos las herramientas del procesador de texto aplicadas al informe técnico. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos presentar un informe que cualquiera pueda leer y archivar, y evaluamos qué aprendimos al redactarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos presentar un informe que cualquiera pueda leer y archivar, y evaluamos qué aprendimos al redactarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el informe de la práctica con formato profesional. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el informe de la práctica con formato profesional. (Producción)');
-- tema: Hojas de cálculo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Armamos la planilla de resultados del laboratorio con fórmulas que calculan promedios y desviaciones. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Armamos la planilla de resultados del laboratorio con fórmulas que calculan promedios y desviaciones. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos las hojas de cálculo y sus funciones aplicadas al tratamiento de datos de laboratorio. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos las hojas de cálculo y sus funciones aplicadas al tratamiento de datos de laboratorio. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la fórmula que evita el error de cálculo al repetir, y evaluamos qué aprendimos al armar la planilla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la fórmula que evita el error de cálculo al repetir, y evaluamos qué aprendimos al armar la planilla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la planilla de resultados funcionando con datos reales. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la planilla de resultados funcionando con datos reales. (Producción)');
-- tema: Presentaciones multimedia
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Preparamos la presentación de los resultados de una práctica con sus gráficos y fotos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Preparamos la presentación de los resultados de una práctica con sus gráficos y fotos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la construcción de presentaciones multimedia para exponer un trabajo técnico. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la construcción de presentaciones multimedia para exponer un trabajo técnico. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos saber mostrar lo que hicimos, porque un buen trabajo mal expuesto no se reconoce, y evaluamos qué aprendimos al prepararla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos saber mostrar lo que hicimos, porque un buen trabajo mal expuesto no se reconoce, y evaluamos qué aprendimos al prepararla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Exponemos la presentación de la práctica ante el curso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Exponemos la presentación de la práctica ante el curso. (Producción)');
-- tema: Aplicaciones de la ofimática
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Resolvemos con la herramienta adecuada una tarea real del laboratorio: un inventario, un informe, un cálculo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Resolvemos con la herramienta adecuada una tarea real del laboratorio: un inventario, un informe, un cálculo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos las aplicaciones de la ofimática en la gestión de un laboratorio. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos las aplicaciones de la ofimática en la gestión de un laboratorio. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos elegir la herramienta adecuada en vez de hacerlo todo a mano, y evaluamos qué aprendimos al resolver la tarea. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos elegir la herramienta adecuada en vez de hacerlo todo a mano, y evaluamos qué aprendimos al resolver la tarea. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el inventario y el informe del laboratorio elaborados con herramientas ofimáticas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='OFIMÁTICA APLICADA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el inventario y el informe del laboratorio elaborados con herramientas ofimáticas. (Producción)');

-- QUÍMICA ORGÁNICA I
-- tema: Hidrocarburos lineales y cíclicos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Construimos modelos de hidrocarburos lineales y cíclicos y los nombramos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Construimos modelos de hidrocarburos lineales y cíclicos y los nombramos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos los hidrocarburos lineales y cíclicos, su estructura y su nomenclatura. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos los hidrocarburos lineales y cíclicos, su estructura y su nomenclatura. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos entender la base de todo lo que sale del petróleo, que es la principal industria del país, y evaluamos qué aprendimos al construirlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos entender la base de todo lo que sale del petróleo, que es la principal industria del país, y evaluamos qué aprendimos al construirlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el muestrario de modelos de hidrocarburos con su nombre. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el muestrario de modelos de hidrocarburos con su nombre. (Producción)');
-- tema: Aminas, amidas y alcoholes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Identificamos la presencia de alcoholes en productos comerciales mediante pruebas de laboratorio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Identificamos la presencia de alcoholes en productos comerciales mediante pruebas de laboratorio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos las aminas, las amidas y los alcoholes, sus grupos funcionales y sus usos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos las aminas, las amidas y los alcoholes, sus grupos funcionales y sus usos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos reconocer los grupos funcionales de lo que usamos a diario, y evaluamos qué aprendimos en las pruebas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos reconocer los grupos funcionales de lo que usamos a diario, y evaluamos qué aprendimos en las pruebas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe de identificación de los grupos funcionales encontrados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe de identificación de los grupos funcionales encontrados. (Producción)');
-- tema: Polímeros y plásticos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Clasificamos plásticos de uso común por su tipo y comprobamos su comportamiento al calor. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Clasificamos plásticos de uso común por su tipo y comprobamos su comportamiento al calor. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos los polímeros y los plásticos, su clasificación y sus propiedades. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos los polímeros y los plásticos, su clasificación y sus propiedades. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos que el plástico que se desecha permanece en el suelo por generaciones, y evaluamos qué aprendimos al clasificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos que el plástico que se desecha permanece en el suelo por generaciones, y evaluamos qué aprendimos al clasificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el muestrario de plásticos con su tipo y su posibilidad de reciclaje. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el muestrario de plásticos con su tipo y su posibilidad de reciclaje. (Producción)');
-- tema: Craqueo y biomasa
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Analizamos el aprovechamiento de un residuo de biomasa de nuestra región como materia prima. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Analizamos el aprovechamiento de un residuo de biomasa de nuestra región como materia prima. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el craqueo y el uso de la biomasa como fuente de productos químicos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el craqueo y el uso de la biomasa como fuente de productos químicos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos aprovechar como materia prima lo que hoy se quema o se bota, y evaluamos qué aprendimos al analizarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos aprovechar como materia prima lo que hoy se quema o se bota, y evaluamos qué aprendimos al analizarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la propuesta de aprovechamiento del residuo de biomasa estudiado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA I' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la propuesta de aprovechamiento del residuo de biomasa estudiado. (Producción)');

-- MICROBIOLOGÍA INDUSTRIAL
-- tema: Microbiología general
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Preparamos medios de cultivo y sembramos muestras, cuidando la asepsia en todo momento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Preparamos medios de cultivo y sembramos muestras, cuidando la asepsia en todo momento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la microbiología general y los microorganismos de interés industrial. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la microbiología general y los microorganismos de interés industrial. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la asepsia, sin la cual el cultivo mide nuestra contaminación y no la muestra, y evaluamos qué aprendimos al sembrar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la asepsia, sin la cual el cultivo mide nuestra contaminación y no la muestra, y evaluamos qué aprendimos al sembrar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el procedimiento de preparación de medios y siembra del laboratorio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c76f86cf-d859-41b8-8e24-439db1183c02'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el procedimiento de preparación de medios y siembra del laboratorio. (Producción)');
-- tema: Influencia del medio sobre los microorganismos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Cultivamos la misma muestra a distintas temperaturas y pH y comparamos el crecimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Cultivamos la misma muestra a distintas temperaturas y pH y comparamos el crecimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la influencia del medio —temperatura, pH, nutrientes— sobre los microorganismos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la influencia del medio —temperatura, pH, nutrientes— sobre los microorganismos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos controlar las condiciones para que el proceso se pueda repetir, y evaluamos qué aprendimos al comparar los cultivos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos controlar las condiciones para que el proceso se pueda repetir, y evaluamos qué aprendimos al comparar los cultivos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe del ensayo con las condiciones y el crecimiento obtenido. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe del ensayo con las condiciones y el crecimiento obtenido. (Producción)');
-- tema: Fermentación alcohólica y láctica
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Seguimos una fermentación alcohólica y una láctica midiendo su pH y su densidad en el tiempo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Seguimos una fermentación alcohólica y una láctica midiendo su pH y su densidad en el tiempo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la fermentación alcohólica y la láctica y sus aplicaciones industriales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la fermentación alcohólica y la láctica y sus aplicaciones industriales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos los procesos fermentativos que sostienen productos de nuestra tierra, y evaluamos qué aprendimos al seguirlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos los procesos fermentativos que sostienen productos de nuestra tierra, y evaluamos qué aprendimos al seguirlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el informe de las dos fermentaciones con sus curvas de pH. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el informe de las dos fermentaciones con sus curvas de pH. (Producción)');
-- tema: Microbiología y análisis de alimentos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Realizamos el análisis microbiológico de un alimento del mercado local y lo comparamos con la norma. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Realizamos el análisis microbiológico de un alimento del mercado local y lo comparamos con la norma. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la microbiología de alimentos y los métodos de su análisis microbiológico. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la microbiología de alimentos y los métodos de su análisis microbiológico. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el análisis que protege la salud de quien compra en nuestro mercado, y evaluamos qué aprendimos al realizarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el análisis que protege la salud de quien compra en nuestro mercado, y evaluamos qué aprendimos al realizarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe microbiológico del alimento con su dictamen de aptitud. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='MICROBIOLOGÍA INDUSTRIAL' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe microbiológico del alimento con su dictamen de aptitud. (Producción)');

-- FISICOQUÍMICA APLICADA
-- tema: Estudio de gases reales
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Comprobamos experimentalmente la relación entre presión, volumen y temperatura de un gas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Comprobamos experimentalmente la relación entre presión, volumen y temperatura de un gas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos el comportamiento de los gases reales y su desviación del modelo ideal. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos el comportamiento de los gases reales y su desviación del modelo ideal. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el respeto por los gases a presión, que en la industria se manejan a diario, y evaluamos qué aprendimos en la comprobación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el respeto por los gases a presión, que en la industria se manejan a diario, y evaluamos qué aprendimos en la comprobación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe del ensayo con los datos y su gráfica. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe del ensayo con los datos y su gráfica. (Producción)');
-- tema: Propiedades de líquidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Medimos densidad, viscosidad y tensión superficial de líquidos industriales. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Medimos densidad, viscosidad y tensión superficial de líquidos industriales. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos las propiedades de los líquidos y su importancia en el proceso industrial. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos las propiedades de los líquidos y su importancia en el proceso industrial. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la medición cuidadosa, de la que dependen los cálculos del proceso, y evaluamos qué aprendimos al medirlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la medición cuidadosa, de la que dependen los cálculos del proceso, y evaluamos qué aprendimos al medirlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos la tabla de propiedades de los líquidos analizados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos la tabla de propiedades de los líquidos analizados. (Producción)');
-- tema: Calorimetría
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Determinamos el calor de una reacción con el calorímetro y registramos cada medición. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Determinamos el calor de una reacción con el calorímetro y registramos cada medición. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la calorimetría y la medición del calor en los procesos químicos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la calorimetría y la medición del calor en los procesos químicos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el registro riguroso del dato en el momento en que se obtiene, y evaluamos qué aprendimos al medir. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el registro riguroso del dato en el momento en que se obtiene, y evaluamos qué aprendimos al medir. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe calorimétrico de la reacción estudiada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe calorimétrico de la reacción estudiada. (Producción)');
-- tema: Espectroscopia y fotoquímica
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Observamos los espectros de emisión de distintas sustancias y los comparamos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Observamos los espectros de emisión de distintas sustancias y los comparamos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos los fundamentos de la espectroscopia y de la fotoquímica y sus usos analíticos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos los fundamentos de la espectroscopia y de la fotoquímica y sus usos analíticos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la técnica que identifica una sustancia sin destruirla, y evaluamos qué aprendimos al observar los espectros. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la técnica que identifica una sustancia sin destruirla, y evaluamos qué aprendimos al observar los espectros. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el informe de los espectros observados con su identificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='FISICOQUÍMICA APLICADA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el informe de los espectros observados con su identificación. (Producción)');

-- QUÍMICA GENERAL II
-- tema: Propiedades coligativas de la materia
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Comprobamos el descenso crioscópico y el ascenso ebulloscópico en soluciones que preparamos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Comprobamos el descenso crioscópico y el ascenso ebulloscópico en soluciones que preparamos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos las propiedades coligativas de la materia y su dependencia de la concentración. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos las propiedades coligativas de la materia y su dependencia de la concentración. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos entender por qué el agua con sal hierve distinto, más allá de saber que lo hace, y evaluamos qué aprendimos en la comprobación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos entender por qué el agua con sal hierve distinto, más allá de saber que lo hace, y evaluamos qué aprendimos en la comprobación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe del ensayo con sus mediciones y su explicación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'74f7c759-0831-45d7-a046-a5245d3adea4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe del ensayo con sus mediciones y su explicación. (Producción)');
-- tema: Equilibrio químico
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Provocamos el desplazamiento de un equilibrio químico cambiando concentración y temperatura. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Provocamos el desplazamiento de un equilibrio químico cambiando concentración y temperatura. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el equilibrio químico y los factores que lo desplazan. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el equilibrio químico y los factores que lo desplazan. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos predecir el efecto de un cambio antes de hacerlo en el reactor, y evaluamos qué aprendimos al desplazar el equilibrio. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos predecir el efecto de un cambio antes de hacerlo en el reactor, y evaluamos qué aprendimos al desplazar el equilibrio. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el informe del ensayo con el efecto de cada factor. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el informe del ensayo con el efecto de cada factor. (Producción)');
-- tema: Equilibrio iónico
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Preparamos una solución amortiguadora y comprobamos cómo resiste el cambio de pH. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Preparamos una solución amortiguadora y comprobamos cómo resiste el cambio de pH. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos el equilibrio iónico, las soluciones amortiguadoras y su función. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos el equilibrio iónico, las soluciones amortiguadoras y su función. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el control del pH, del que dependen tantos procesos de la industria, y evaluamos qué aprendimos al preparar el amortiguador. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el control del pH, del que dependen tantos procesos de la industria, y evaluamos qué aprendimos al preparar el amortiguador. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la solución amortiguadora con su ficha de preparación y su comportamiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'0ee345d3-4410-4e1e-960f-55dbe1cab00d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la solución amortiguadora con su ficha de preparación y su comportamiento. (Producción)');
-- tema: Electroquímica
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Armamos una celda electroquímica y medimos su potencial, observando qué ocurre en cada electrodo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Armamos una celda electroquímica y medimos su potencial, observando qué ocurre en cada electrodo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la electroquímica, las celdas y sus aplicaciones industriales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la electroquímica, las celdas y sus aplicaciones industriales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la electroquímica que está detrás de la batería de cualquier vehículo, y evaluamos qué aprendimos al armar la celda. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la electroquímica que está detrás de la batería de cualquier vehículo, y evaluamos qué aprendimos al armar la celda. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el informe de la celda con su esquema y su potencial medido. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA GENERAL II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el informe de la celda con su esquema y su potencial medido. (Producción)');

-- TERMODINÁMICA
-- tema: Principios de la termodinámica
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Comprobamos en el laboratorio la conservación de la energía en un proceso con intercambio de calor. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Comprobamos en el laboratorio la conservación de la energía en un proceso con intercambio de calor. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos los principios de la termodinámica y su aplicación a los procesos industriales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos los principios de la termodinámica y su aplicación a los procesos industriales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos entender que la energía no se pierde sino que se transforma, también en la industria, y evaluamos qué aprendimos en la comprobación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos entender que la energía no se pierde sino que se transforma, también en la industria, y evaluamos qué aprendimos en la comprobación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe del ensayo con su balance de energía. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe del ensayo con su balance de energía. (Producción)');
-- tema: Equilibrio termodinámico
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Seguimos un sistema hasta que alcanza el equilibrio térmico y registramos su evolución. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Seguimos un sistema hasta que alcanza el equilibrio térmico y registramos su evolución. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el equilibrio termodinámico y las condiciones que lo definen. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el equilibrio termodinámico y las condiciones que lo definen. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la paciencia de esperar el equilibrio antes de medir, y evaluamos qué aprendimos al seguir el sistema. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la paciencia de esperar el equilibrio antes de medir, y evaluamos qué aprendimos al seguir el sistema. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos la curva de temperatura del sistema hasta su equilibrio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos la curva de temperatura del sistema hasta su equilibrio. (Producción)');
-- tema: Conductores y aislantes térmicos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Comparamos cómo conducen el calor distintos materiales disponibles en nuestra región. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Comparamos cómo conducen el calor distintos materiales disponibles en nuestra región. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos los conductores y los aislantes térmicos y sus usos en la industria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos los conductores y los aislantes térmicos y sus usos en la industria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el aislamiento que ahorra energía y dinero en un proceso, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el aislamiento que ahorra energía y dinero en un proceso, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe comparativo de los materiales con su recomendación de uso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe comparativo de los materiales con su recomendación de uso. (Producción)');
-- tema: Transferencia de calor y refrigeración en la industria
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Analizamos el sistema de calentamiento o refrigeración de una industria de nuestra región. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Analizamos el sistema de calentamiento o refrigeración de una industria de nuestra región. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos la transferencia de calor y los sistemas de refrigeración en la industria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos la transferencia de calor y los sistemas de refrigeración en la industria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el uso eficiente de la energía, que es costo de la empresa y huella en el ambiente, y evaluamos qué aprendimos al analizarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el uso eficiente de la energía, que es costo de la empresa y huella en el ambiente, y evaluamos qué aprendimos al analizarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el esquema del sistema estudiado con su propuesta de mejora. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='TERMODINÁMICA' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el esquema del sistema estudiado con su propuesta de mejora. (Producción)');

-- ANÁLISIS CUANTITATIVO
-- tema: Introducción al análisis cuantitativo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Preparamos y rotulamos las muestras para su análisis cuantitativo, registrando su procedencia. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Preparamos y rotulamos las muestras para su análisis cuantitativo, registrando su procedencia. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos qué es el análisis cuantitativo y en qué se diferencia del cualitativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos qué es el análisis cuantitativo y en qué se diferencia del cualitativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la muestra bien tomada, de la que depende todo el resultado, y evaluamos qué aprendimos al prepararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la muestra bien tomada, de la que depende todo el resultado, y evaluamos qué aprendimos al prepararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el registro de muestras con su codificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el registro de muestras con su codificación. (Producción)');
-- tema: Análisis gravimétrico
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Determinamos por gravimetría el contenido de un componente, pesando hasta masa constante. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Determinamos por gravimetría el contenido de un componente, pesando hasta masa constante. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos el análisis gravimétrico y sus condiciones de exactitud. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos el análisis gravimétrico y sus condiciones de exactitud. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la exigencia de pesar hasta masa constante aunque lleve tiempo, y evaluamos qué aprendimos en la determinación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la exigencia de pesar hasta masa constante aunque lleve tiempo, y evaluamos qué aprendimos en la determinación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el informe gravimétrico con sus pesadas y su resultado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['74f7c759-0831-45d7-a046-a5245d3adea4'::uuid,'5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el informe gravimétrico con sus pesadas y su resultado. (Producción)');
-- tema: Análisis volumétrico y reacciones de precipitación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Realizamos una titulación y una precipitación, determinando el punto final con precisión. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Realizamos una titulación y una precipitación, determinando el punto final con precisión. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos el análisis volumétrico y las reacciones de precipitación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos el análisis volumétrico y las reacciones de precipitación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el punto final leído con honestidad, y evaluamos qué aprendimos en la titulación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el punto final leído con honestidad, y evaluamos qué aprendimos en la titulación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el informe volumétrico con sus cálculos y su resultado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el informe volumétrico con sus cálculos y su resultado. (Producción)');
-- tema: Óxido reducción y control de calidad cuantitativo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Realizamos una titulación óxido-reducción para controlar la calidad de un producto comercial. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Realizamos una titulación óxido-reducción para controlar la calidad de un producto comercial. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos las titulaciones óxido-reducción y el control de calidad cuantitativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos las titulaciones óxido-reducción y el control de calidad cuantitativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el análisis que verifica si un producto tiene lo que su etiqueta promete, y evaluamos qué aprendimos al analizarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el análisis que verifica si un producto tiene lo que su etiqueta promete, y evaluamos qué aprendimos al analizarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el informe de control de calidad del producto con su dictamen. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='ANÁLISIS CUANTITATIVO' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el informe de control de calidad del producto con su dictamen. (Producción)');

-- PROYECTOS
-- tema: Técnicas de investigación y recolección de datos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Diseñamos y aplicamos el instrumento de recolección de datos de nuestro proyecto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PROYECTOS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Diseñamos y aplicamos el instrumento de recolección de datos de nuestro proyecto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos las técnicas de investigación y de recolección de datos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PROYECTOS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos las técnicas de investigación y de recolección de datos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el dato recogido con método, que es lo que sostiene una conclusión, y evaluamos qué aprendimos al aplicarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PROYECTOS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el dato recogido con método, que es lo que sostiene una conclusión, y evaluamos qué aprendimos al aplicarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos los datos recolectados con su instrumento y su registro. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PROYECTOS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos los datos recolectados con su instrumento y su registro. (Producción)');
-- tema: Tipos de proyecto
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Elegimos el tipo de proyecto que corresponde a nuestra idea y justificamos la elección. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PROYECTOS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Elegimos el tipo de proyecto que corresponde a nuestra idea y justificamos la elección. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos los tipos de proyecto y sus características. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PROYECTOS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos los tipos de proyecto y sus características. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos elegir el camino adecuado antes de empezar a caminar, y evaluamos qué aprendimos al justificar la elección. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PROYECTOS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos elegir el camino adecuado antes de empezar a caminar, y evaluamos qué aprendimos al justificar la elección. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el perfil de nuestro proyecto con su tipo y su justificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='PROYECTOS' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el perfil de nuestro proyecto con su tipo y su justificación. (Producción)');

-- QUÍMICA ORGÁNICA II
-- tema: Petroquímica, gas natural y petróleo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Seguimos el camino de un derivado del gas natural desde el pozo hasta el producto que usamos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Seguimos el camino de un derivado del gas natural desde el pozo hasta el producto que usamos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos la petroquímica y el procesamiento del gas natural y el petróleo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos la petroquímica y el procesamiento del gas natural y el petróleo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el gas y el petróleo como recursos del país que se agotan, y evaluamos qué aprendimos al seguir su cadena. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el gas y el petróleo como recursos del país que se agotan, y evaluamos qué aprendimos al seguir su cadena. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Elaboramos el esquema de la cadena petroquímica con los productos que llegan a nuestra casa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['b2c6e8f1-3a74-4d95-8c16-9e0b5d7a2f43'::uuid,'321b1dde-f9fd-4a08-b6ba-1987a2f18d2a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Elaboramos el esquema de la cadena petroquímica con los productos que llegan a nuestra casa. (Producción)');
-- tema: Aceites, grasas, éteres y ésteres
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Obtenemos un éster de aroma conocido y comparamos aceites y grasas de nuestra región. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Obtenemos un éster de aroma conocido y comparamos aceites y grasas de nuestra región. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos los aceites y grasas y los éteres y ésteres, su estructura y sus usos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos los aceites y grasas y los éteres y ésteres, su estructura y sus usos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos la química que explica los aromas y sabores de lo que comemos, y evaluamos qué aprendimos al obtener el éster. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos la química que explica los aromas y sabores de lo que comemos, y evaluamos qué aprendimos al obtener el éster. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos el éster obtenido con su ficha de síntesis. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos el éster obtenido con su ficha de síntesis. (Producción)');
-- tema: Ácidos sulfónicos, hidratos de carbono y proteínas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Identificamos hidratos de carbono y proteínas en alimentos mediante pruebas de laboratorio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Identificamos hidratos de carbono y proteínas en alimentos mediante pruebas de laboratorio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Estudiamos los ácidos sulfónicos y derivados, los hidratos de carbono y los aminoácidos, péptidos y proteínas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Estudiamos los ácidos sulfónicos y derivados, los hidratos de carbono y los aminoácidos, péptidos y proteínas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos reconocer en el laboratorio lo que compone nuestra alimentación, y evaluamos qué aprendimos en las pruebas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos reconocer en el laboratorio lo que compone nuestra alimentación, y evaluamos qué aprendimos en las pruebas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Entregamos el informe de identificación con los resultados de cada prueba. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['5cdbf68a-dc1b-4ff3-97be-09afa3e320d2'::uuid,'c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Entregamos el informe de identificación con los resultados de cada prueba. (Producción)');
-- tema: Contaminantes orgánicos y aplicaciones en la productividad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Práctica', 'Analizamos una fuente de contaminación orgánica de nuestra zona y proponemos su tratamiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Práctica' and texto='Analizamos una fuente de contaminación orgánica de nuestra zona y proponemos su tratamiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Teoría', 'Analizamos los contaminantes orgánicos, sus tratamientos y las aplicaciones de la química orgánica en la productividad. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Teoría' and texto='Analizamos los contaminantes orgánicos, sus tratamientos y las aplicaciones de la química orgánica en la productividad. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Valoración', 'Valoramos el conocimiento que sirve para reparar el daño y no sólo para producir, y evaluamos qué aprendimos al proponer el tratamiento. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Valoración' and texto='Valoramos el conocimiento que sirve para reparar el daño y no sólo para producir, y evaluamos qué aprendimos al proponer el tratamiento. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Química Industrial', 'Producción', 'Presentamos la propuesta de tratamiento del contaminante estudiado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Química Industrial' and titulo='QUÍMICA ORGÁNICA II' limit 1),
       array['c3d7f9a2-4b85-4e06-9d27-0f1c6e8b3a54'::uuid,'d4e8a0b3-5c96-4f17-8e38-1a2d7f9c4b65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Química Industrial'
                      and momento='Producción' and texto='Presentamos la propuesta de tratamiento del contaminante estudiado. (Producción)');

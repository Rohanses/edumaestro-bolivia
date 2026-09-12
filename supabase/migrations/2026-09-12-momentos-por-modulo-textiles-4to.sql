-- Textiles y Confecciones · Paso 2 · momentos atados a su módulo (4° año)
-- Receta: docs/RUTA-CARRERA-BTH.md · continúa 2026-09-12-desglose-numerado-textiles.sql
--
-- Los momentos del ÁREA hablan en abstracto porque uno solo tiene que servir a
-- los 23 módulos. Éstos nombran lo que se ve esa semana y enganchan su recurso.
--
-- Hasta CUATRO por módulo, uno por tema de primer nivel (agrupando cuando el
-- módulo trae ocho o diez): con cuatro, un PDC de cuatro semanas del mismo
-- módulo ya no repite ningún texto, y pasar de ahí sólo engorda la tabla.
-- Insertados agrupados por tema y en el mismo orden en los cuatro tipos, que es
-- lo que hace que la Práctica y la Valoración de una semana hablen de lo mismo.
--
-- Se quedan con los momentos del área los tres módulos que son iguales en las
-- 37 carreras: Creatividad e innovación, Modalidades de graduación y Defensa de
-- grado.

-- ── Tres recursos que faltaban ──────────────────────────────────────────────
-- El banco del área tenía cinco y ninguno servía para seguridad, laboratorio ni
-- software: la columna Recursos de esas semanas quedaba con material de costura.
insert into cat_recursos_didacticos (id, nivel, area, titulo, tipo)
select * from (values
  ('b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid, 'BTH', 'Textiles y Confecciones',
   'Equipo de protección personal del taller textil (mandil, lentes y mascarilla)', 'material'),
  ('c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid, 'BTH', 'Textiles y Confecciones',
   'Material de laboratorio y muestras de fibra', 'material'),
  ('d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid, 'BTH', 'Textiles y Confecciones',
   'Computadora con software de diseño y patronaje', 'digital')
) as v(id, nivel, area, titulo, tipo)
 where not exists (select 1 from cat_recursos_didacticos r
                    where r.nivel='BTH' and r.area='Textiles y Confecciones' and r.titulo = v.titulo);

-- SEGURIDAD Y SALUD OCUPACIONAL
-- tema: Normas de seguridad industrial
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Recorremos el taller de confección con una lista de verificación y señalamos los riesgos de cada puesto: agujas, tijeras, planchas y cables. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid,'cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Recorremos el taller de confección con una lista de verificación y señalamos los riesgos de cada puesto: agujas, tijeras, planchas y cables. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos la norma ISO 45001 y las normas técnicas que debe cumplir un ambiente de trabajo textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid,'cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos la norma ISO 45001 y las normas técnicas que debe cumplir un ambiente de trabajo textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que la seguridad del taller es un acuerdo del grupo y no una orden de afuera, y evaluamos qué aprendimos al revisar cada puesto. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid,'cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que la seguridad del taller es un acuerdo del grupo y no una orden de afuera, y evaluamos qué aprendimos al revisar cada puesto. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el reglamento de seguridad del taller de confección y lo firmamos entre todas y todos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid,'cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el reglamento de seguridad del taller de confección y lo firmamos entre todas y todos. (Producción)');
-- tema: Indumentaria e implementos de seguridad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Nos equipamos con el mandil, los lentes y la mascarilla, y trabajamos una jornada completa comprobando su uso correcto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Nos equipamos con el mandil, los lentes y la mascarilla, y trabajamos una jornada completa comprobando su uso correcto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos los equipos de protección personal y los protectores corporales que exige el trabajo con máquinas de confección. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos los equipos de protección personal y los protectores corporales que exige el trabajo con máquinas de confección. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el cuidado del propio cuerpo como parte del oficio y no como un estorbo, y evaluamos qué aprendimos al usar el equipo completo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el cuidado del propio cuerpo como parte del oficio y no como un estorbo, y evaluamos qué aprendimos al usar el equipo completo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Armamos el puesto de equipo de protección del taller, con su lugar y su responsable. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Armamos el puesto de equipo de protección del taller, con su lugar y su responsable. (Producción)');
-- tema: Señalización de seguridad industrial
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Colocamos la señalización que falta en el taller siguiendo el código de colores, y marcamos las salidas y el extintor. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Colocamos la señalización que falta en el taller siguiendo el código de colores, y marcamos las salidas y el extintor. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos la señalización de seguridad industrial y el significado de cada color y cada forma. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos la señalización de seguridad industrial y el significado de cada color y cada forma. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que una señal bien puesta avisa a quien no conoce el taller, y evaluamos qué aprendimos al señalizarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que una señal bien puesta avisa a quien no conoce el taller, y evaluamos qué aprendimos al señalizarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el plano señalizado del taller de confección a la dirección de la unidad educativa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el plano señalizado del taller de confección a la dirección de la unidad educativa. (Producción)');
-- tema: Código de colores de seguridad industrial
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Clasificamos por color los envases, cables y zonas del taller según el código de seguridad industrial. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Clasificamos por color los envases, cables y zonas del taller según el código de seguridad industrial. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el código de colores de seguridad industrial y su aplicación en un taller textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el código de colores de seguridad industrial y su aplicación en un taller textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el orden visual como una forma de cuidar a quien entra por primera vez, y evaluamos qué aprendimos al aplicar el código. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el orden visual como una forma de cuidar a quien entra por primera vez, y evaluamos qué aprendimos al aplicar el código. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos la cartilla del código de colores y la fijamos a la entrada del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos la cartilla del código de colores y la fijamos a la entrada del taller. (Producción)');

-- PRIMEROS AUXILIOS
-- tema: Los primeros auxilios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Revisamos el botiquín del taller, comprobamos su contenido y sus fechas, y reponemos lo que falta. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Revisamos el botiquín del taller, comprobamos su contenido y sus fechas, y reponemos lo que falta. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos qué son los primeros auxilios y los principios básicos de actuación ante un accidente. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos qué son los primeros auxilios y los principios básicos de actuación ante un accidente. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el cuidado de la vida como el primer deber en el taller, y evaluamos qué aprendimos al revisar el botiquín. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el cuidado de la vida como el primer deber en el taller, y evaluamos qué aprendimos al revisar el botiquín. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Armamos el botiquín del taller de confección con su lista de contenido y el directorio de emergencias de la zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Armamos el botiquín del taller de confección con su lista de contenido y el directorio de emergencias de la zona. (Producción)');
-- tema: Normas de actuación en primeros auxilios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Simulamos un accidente del taller —un pinchazo de aguja, una quemadura de plancha— y aplicamos el procedimiento que corresponde. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Simulamos un accidente del taller —un pinchazo de aguja, una quemadura de plancha— y aplicamos el procedimiento que corresponde. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos las normas de actuación y la secuencia de atención ante los accidentes más frecuentes del taller textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos las normas de actuación y la secuencia de atención ante los accidentes más frecuentes del taller textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la serenidad para ayudar sin empeorar la situación, y evaluamos qué aprendimos en la simulación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la serenidad para ayudar sin empeorar la situación, y evaluamos qué aprendimos en la simulación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos la cartilla de primeros auxilios del taller con los tres accidentes más probables y su atención. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos la cartilla de primeros auxilios del taller con los tres accidentes más probables y su atención. (Producción)');
-- tema: Reconocimiento de signos vitales y reanimación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Practicamos el reconocimiento de signos vitales y las maniobras de reanimación por turnos, sobre un maniquí o entre compañeros. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Practicamos el reconocimiento de signos vitales y las maniobras de reanimación por turnos, sobre un maniquí o entre compañeros. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos los signos vitales, su reconocimiento y el procedimiento de reanimación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos los signos vitales, su reconocimiento y el procedimiento de reanimación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que saber reanimar puede devolver una vida a una familia, y evaluamos qué aprendimos al practicar las maniobras. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que saber reanimar puede devolver una vida a una familia, y evaluamos qué aprendimos al practicar las maniobras. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la demostración de reanimación ante el curso, paso por paso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la demostración de reanimación ante el curso, paso por paso. (Producción)');
-- tema: Tipos de riesgos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Identificamos los tipos de riesgo presentes en el taller textil y los clasificamos por su gravedad y su frecuencia. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid,'cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Identificamos los tipos de riesgo presentes en el taller textil y los clasificamos por su gravedad y su frecuencia. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos los tipos de riesgo —mecánico, eléctrico, térmico, ergonómico— del trabajo en confección. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid,'cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos los tipos de riesgo —mecánico, eléctrico, térmico, ergonómico— del trabajo en confección. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que nombrar el riesgo es el primer paso para evitarlo, y evaluamos qué aprendimos al clasificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid,'cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que nombrar el riesgo es el primer paso para evitarlo, y evaluamos qué aprendimos al clasificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el mapa de riesgos del taller con su clasificación y las medidas para cada uno. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS'),
       array['b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid,'cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el mapa de riesgos del taller con su clasificación y las medidas para cada uno. (Producción)');

-- DERECHO LABORAL
-- tema: Derecho al trabajo y al empleo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Entrevistamos a una costurera o sastre de nuestro barrio sobre sus condiciones de trabajo y cómo consiguió su empleo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Entrevistamos a una costurera o sastre de nuestro barrio sobre sus condiciones de trabajo y cómo consiguió su empleo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el derecho al trabajo y al empleo y su reconocimiento en la Constitución y en la ley. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el derecho al trabajo y al empleo y su reconocimiento en la Constitución y en la ley. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el trabajo digno como un derecho de toda la comunidad, y evaluamos qué aprendimos en la entrevista. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el trabajo digno como un derecho de toda la comunidad, y evaluamos qué aprendimos en la entrevista. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el informe de las entrevistas con lo que encontramos sobre las condiciones del rubro en nuestra zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el informe de las entrevistas con lo que encontramos sobre las condiciones del rubro en nuestra zona. (Producción)');
-- tema: Ley General del Trabajo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Comparamos lo que cuentan los talleres visitados con lo que establece la Ley General del Trabajo, artículo por artículo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Comparamos lo que cuentan los talleres visitados con lo que establece la Ley General del Trabajo, artículo por artículo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la Ley General del Trabajo en lo que toca al rubro textil: jornada, aguinaldo, vacación y seguridad social. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la Ley General del Trabajo en lo que toca al rubro textil: jornada, aguinaldo, vacación y seguridad social. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos conocer la ley como una forma de no quedar a merced de nadie, y evaluamos qué aprendimos al compararla con la práctica. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos conocer la ley como una forma de no quedar a merced de nadie, y evaluamos qué aprendimos al compararla con la práctica. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el cuadro comparativo entre lo que dice la ley y lo que ocurre en los talleres de nuestra zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el cuadro comparativo entre lo que dice la ley y lo que ocurre en los talleres de nuestra zona. (Producción)');
-- tema: Responsabilidades y derechos del trabajador y empleador
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Representamos en grupos una negociación entre trabajadora y empleador sobre un caso real del rubro. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Representamos en grupos una negociación entre trabajadora y empleador sobre un caso real del rubro. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos las responsabilidades y los derechos que la ley asigna a cada parte en una relación laboral. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos las responsabilidades y los derechos que la ley asigna a cada parte en una relación laboral. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que los derechos vienen con responsabilidades para ambos lados, y evaluamos qué aprendimos en la representación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que los derechos vienen con responsabilidades para ambos lados, y evaluamos qué aprendimos en la representación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Redactamos la cartilla de derechos y obligaciones de la trabajadora textil y la compartimos con los talleres visitados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Redactamos la cartilla de derechos y obligaciones de la trabajadora textil y la compartimos con los talleres visitados. (Producción)');

-- SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001
-- tema: Sistemas de gestión ambiental ISO 14001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Revisamos qué residuos genera el taller de confección en una semana y los pesamos por tipo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Revisamos qué residuos genera el taller de confección en una semana y los pesamos por tipo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos qué es un sistema de gestión ambiental y qué exige la norma ISO 14001 a una empresa textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos qué es un sistema de gestión ambiental y qué exige la norma ISO 14001 a una empresa textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que el taller es parte del barrio y lo que sale de él llega a todos, y evaluamos qué aprendimos al medir los residuos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que el taller es parte del barrio y lo que sale de él llega a todos, y evaluamos qué aprendimos al medir los residuos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el diagnóstico ambiental del taller con los residuos medidos y su destino actual. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el diagnóstico ambiental del taller con los residuos medidos y su destino actual. (Producción)');
-- tema: Consumo responsable de los recursos y manejo del agua
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Medimos el consumo de agua y de energía del taller durante una jornada de trabajo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Medimos el consumo de agua y de energía del taller durante una jornada de trabajo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el uso responsable de los recursos naturales, el manejo eficiente del agua y el ahorro de energía en la industria textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el uso responsable de los recursos naturales, el manejo eficiente del agua y el ahorro de energía en la industria textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que el agua que usa el teñido es la misma que bebe la comunidad, y evaluamos qué aprendimos al medir el consumo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que el agua que usa el teñido es la misma que bebe la comunidad, y evaluamos qué aprendimos al medir el consumo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el plan de ahorro de agua y energía del taller con metas medibles. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el plan de ahorro de agua y energía del taller con metas medibles. (Producción)');
-- tema: Manejo de residuos sólidos y líquidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Clasificamos los retazos, hilos, envases y residuos líquidos del taller en los recipientes que les corresponden. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Clasificamos los retazos, hilos, envases y residuos líquidos del taller en los recipientes que les corresponden. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el manejo de residuos sólidos y líquidos y las políticas ambientales acústicas, visuales y respiratorias. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el manejo de residuos sólidos y líquidos y las políticas ambientales acústicas, visuales y respiratorias. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que el retazo que hoy se bota puede ser la materia prima de mañana, y evaluamos qué aprendimos al clasificar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que el retazo que hoy se bota puede ser la materia prima de mañana, y evaluamos qué aprendimos al clasificar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Implementamos el punto de acopio y reaprovechamiento de retazos del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Implementamos el punto de acopio y reaprovechamiento de retazos del taller. (Producción)');
-- tema: Análisis de la contaminación y empresas que cumplen la ISO 14001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Investigamos qué empresas textiles de Bolivia cumplen la ISO 14001 y qué hacen distinto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Investigamos qué empresas textiles de Bolivia cumplen la ISO 14001 y qué hacen distinto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la contaminación que genera la industria textil y los casos de empresas certificadas en el país. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la contaminación que genera la industria textil y los casos de empresas certificadas en el país. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que producir sin contaminar es posible y ya se hace en Bolivia, y evaluamos qué aprendimos al investigarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que producir sin contaminar es posible y ya se hace en Bolivia, y evaluamos qué aprendimos al investigarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el informe con los casos encontrados y lo que podríamos aplicar en nuestro taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el informe con los casos encontrados y lo que podríamos aplicar en nuestro taller. (Producción)');

-- HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN
-- tema: Tipos de máquinas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Reconocemos las máquinas del taller una por una, las encendemos y observamos qué hace cada una. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Reconocemos las máquinas del taller una por una, las encendemos y observamos qué hace cada una. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos los tipos de máquina de la industria textil y de la confección y para qué sirve cada una. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos los tipos de máquina de la industria textil y de la confección y para qué sirve cada una. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el cuidado de las máquinas del taller, que son de todo el curso, y evaluamos qué aprendimos al reconocerlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el cuidado de las máquinas del taller, que son de todo el curso, y evaluamos qué aprendimos al reconocerlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos la ficha de cada máquina del taller con su nombre, su función y su cuidado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos la ficha de cada máquina del taller con su nombre, su función y su cuidado. (Producción)');
-- tema: Herramientas, materiales y accesorios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Organizamos las herramientas, materiales y accesorios del taller por tipo de trabajo, en su lugar y con su nombre. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Organizamos las herramientas, materiales y accesorios del taller por tipo de trabajo, en su lugar y con su nombre. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos las herramientas, los materiales y los accesorios de la confección y el uso correcto de cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos las herramientas, los materiales y los accesorios de la confección y el uso correcto de cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que la herramienta guardada en su sitio está lista para el que venga después, y evaluamos qué aprendimos al organizarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que la herramienta guardada en su sitio está lista para el que venga después, y evaluamos qué aprendimos al organizarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el inventario del taller con el estado de cada herramienta y lo que hace falta reponer. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el inventario del taller con el estado de cada herramienta y lo que hace falta reponer. (Producción)');

-- INTRODUCCIÓN A LA INDUSTRIA TEXTIL
-- tema: Definición de hilatura
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Observamos con lupa hilos de distinto grosor y torsión y describimos en qué se diferencian. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Observamos con lupa hilos de distinto grosor y torsión y describimos en qué se diferencian. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos qué es la hilatura y cómo se transforma la fibra en hilo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos qué es la hilatura y cómo se transforma la fibra en hilo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el saber hilar de nuestras abuelas como el origen de esta industria, y evaluamos qué aprendimos al observar los hilos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el saber hilar de nuestras abuelas como el origen de esta industria, y evaluamos qué aprendimos al observar los hilos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el muestrario de hilos del curso con su descripción técnica. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el muestrario de hilos del curso con su descripción técnica. (Producción)');
-- tema: Clasificación de fibras por su origen
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Clasificamos muestras de fibra por su origen —animal, vegetal, mineral y manufacturada— y las identificamos al tacto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Clasificamos muestras de fibra por su origen —animal, vegetal, mineral y manufacturada— y las identificamos al tacto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la clasificación de las fibras según su origen y las propiedades de cada grupo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la clasificación de las fibras según su origen y las propiedades de cada grupo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos las fibras de nuestra región —alpaca, llama, algodón— como riqueza propia, y evaluamos qué aprendimos al clasificarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos las fibras de nuestra región —alpaca, llama, algodón— como riqueza propia, y evaluamos qué aprendimos al clasificarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el muestrario de fibras clasificado por origen, con su procedencia en Bolivia. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el muestrario de fibras clasificado por origen, con su procedencia en Bolivia. (Producción)');
-- tema: Proceso de hilatura y tipos de teñido
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Seguimos el proceso de hilatura paso a paso sobre una muestra y teñimos una madeja con tintes naturales. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Seguimos el proceso de hilatura paso a paso sobre una muestra y teñimos una madeja con tintes naturales. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el proceso de hilatura y los tipos de teñido que se usan en la industria y en el taller artesanal. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el proceso de hilatura y los tipos de teñido que se usan en la industria y en el taller artesanal. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el teñido natural como alternativa a los químicos que van al río, y evaluamos qué aprendimos al teñir la madeja. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el teñido natural como alternativa a los químicos que van al río, y evaluamos qué aprendimos al teñir la madeja. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos la carta de colores obtenidos con tintes naturales de nuestra zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos la carta de colores obtenidos con tintes naturales de nuestra zona. (Producción)');
-- tema: Clasificación de tejidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Identificamos en muestras reales el tejido de punto, el tejido plano y el no tejido, y explicamos cómo los reconocimos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Identificamos en muestras reales el tejido de punto, el tejido plano y el no tejido, y explicamos cómo los reconocimos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la clasificación de los tejidos: tejido punto, tejido plano y no tejido. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la clasificación de los tejidos: tejido punto, tejido plano y no tejido. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la precisión al nombrar un tejido, porque de eso depende cómo se corta y se cose, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la precisión al nombrar un tejido, porque de eso depende cómo se corta y se cose, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el muestrario de tejidos clasificado, con la prenda a la que conviene cada uno. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el muestrario de tejidos clasificado, con la prenda a la que conviene cada uno. (Producción)');

-- OPERATIVIDAD DE MÁQUINAS INDUSTRIALES
-- tema: Máquina recta
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Enhebramos la máquina recta y cosemos costuras rectas, curvas y esquinas sobre retazos hasta lograr una costura pareja. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Enhebramos la máquina recta y cosemos costuras rectas, curvas y esquinas sobre retazos hasta lograr una costura pareja. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos las partes de la máquina recta, su funcionamiento y su uso en la confección. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos las partes de la máquina recta, su funcionamiento y su uso en la confección. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la constancia que exige dominar una máquina, y evaluamos qué aprendimos al coser las primeras costuras. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la constancia que exige dominar una máquina, y evaluamos qué aprendimos al coser las primeras costuras. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la muestra de costuras rectas, curvas y esquinas hecha en máquina recta. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la muestra de costuras rectas, curvas y esquinas hecha en máquina recta. (Producción)');
-- tema: Overlock, elastiquera, collareta y ojaladora
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Operamos la overlock, la elastiquera, la collareta y la ojaladora sobre muestras, una máquina por turno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Operamos la overlock, la elastiquera, la collareta y la ojaladora sobre muestras, una máquina por turno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la función de la overlock, la elastiquera, la collareta y la ojaladora y en qué prenda interviene cada una. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la función de la overlock, la elastiquera, la collareta y la ojaladora y en qué prenda interviene cada una. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el trabajo por turnos que permite que todas y todos usen las máquinas, y evaluamos qué aprendimos con cada una. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el trabajo por turnos que permite que todas y todos usen las máquinas, y evaluamos qué aprendimos con cada una. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el muestrario de acabados obtenidos con cada máquina industrial. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el muestrario de acabados obtenidos con cada máquina industrial. (Producción)');
-- tema: Nomenclatura y enhebrado de las máquinas industriales
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Enhebramos cada máquina industrial siguiendo su recorrido de hilo y nombramos sus partes en voz alta. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Enhebramos cada máquina industrial siguiendo su recorrido de hilo y nombramos sus partes en voz alta. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos la nomenclatura de las máquinas industriales y el recorrido de enhebrado de cada una. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos la nomenclatura de las máquinas industriales y el recorrido de enhebrado de cada una. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos llamar a cada pieza por su nombre para poder pedir ayuda o repuesto, y evaluamos qué aprendimos al enhebrar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos llamar a cada pieza por su nombre para poder pedir ayuda o repuesto, y evaluamos qué aprendimos al enhebrar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la lámina de enhebrado de cada máquina, dibujada y rotulada por nosotros. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la lámina de enhebrado de cada máquina, dibujada y rotulada por nosotros. (Producción)');
-- tema: Regulación y tensión de hilos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Regulamos la tensión de los hilos hasta que la costura quede pareja por las dos caras de la tela. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Regulamos la tensión de los hilos hasta que la costura quede pareja por las dos caras de la tela. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la regulación de la máquina y la tensión de los hilos según el tipo de tela y de hilo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la regulación de la máquina y la tensión de los hilos según el tipo de tela y de hilo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el ajuste paciente frente al apuro que arruina la tela, y evaluamos qué aprendimos al regular la tensión. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el ajuste paciente frente al apuro que arruina la tela, y evaluamos qué aprendimos al regular la tensión. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos las muestras de costura en tres telas distintas con su tensión correctamente regulada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos las muestras de costura en tres telas distintas con su tensión correctamente regulada. (Producción)');

-- INGLÉS TÉCNICO MACHINES AND EQUIPMENTS
-- tema: Types of machines and equipments
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Rotulamos en inglés las máquinas y equipos del taller con tarjetas que colocamos sobre cada una. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Rotulamos en inglés las máquinas y equipos del taller con tarjetas que colocamos sobre cada una. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el vocabulario en inglés de los tipos de máquina y equipo de la industria textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el vocabulario en inglés de los tipos de máquina y equipo de la industria textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que el manual de una máquina importada viene en inglés y saber leerlo nos hace autónomos, y evaluamos qué aprendimos al rotular. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que el manual de una máquina importada viene en inglés y saber leerlo nos hace autónomos, y evaluamos qué aprendimos al rotular. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el glosario ilustrado inglés-español de las máquinas del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el glosario ilustrado inglés-español de las máquinas del taller. (Producción)');
-- tema: Specific information and special vocabulary
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Leemos la ficha técnica en inglés de una máquina del taller y ubicamos los datos que nos piden. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Leemos la ficha técnica en inglés de una máquina del taller y ubicamos los datos que nos piden. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el vocabulario específico de las fichas técnicas y los manuales de equipos textiles. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el vocabulario específico de las fichas técnicas y los manuales de equipos textiles. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la paciencia para leer en otro idioma un texto que nos sirve, y evaluamos qué aprendimos al buscar los datos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la paciencia para leer en otro idioma un texto que nos sirve, y evaluamos qué aprendimos al buscar los datos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la ficha técnica traducida de una máquina del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la ficha técnica traducida de una máquina del taller. (Producción)');
-- tema: Maintenance and procedures
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Seguimos en inglés las instrucciones de mantenimiento de una máquina y ejecutamos el procedimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Seguimos en inglés las instrucciones de mantenimiento de una máquina y ejecutamos el procedimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el lenguaje de los procedimientos e instrucciones de mantenimiento en inglés. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el lenguaje de los procedimientos e instrucciones de mantenimiento en inglés. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos seguir un procedimiento tal como está escrito, y evaluamos qué aprendimos al ejecutarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos seguir un procedimiento tal como está escrito, y evaluamos qué aprendimos al ejecutarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos la hoja de mantenimiento bilingüe de una máquina del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos la hoja de mantenimiento bilingüe de una máquina del taller. (Producción)');
-- tema: Technical worksheets and processes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Completamos en inglés una hoja de trabajo con el proceso de confección que realizamos esa semana. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Completamos en inglés una hoja de trabajo con el proceso de confección que realizamos esa semana. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la estructura de las technical worksheets y el vocabulario de los procesos técnicos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la estructura de las technical worksheets y el vocabulario de los procesos técnicos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos dejar el trabajo documentado para quien lo continúe, y evaluamos qué aprendimos al completar la hoja. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos dejar el trabajo documentado para quien lo continúe, y evaluamos qué aprendimos al completar la hoja. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la carpeta de technical worksheets del trimestre. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la carpeta de technical worksheets del trimestre. (Producción)');

-- CONFECCIÓN BÁSICA DE PRENDAS
-- tema: Técnicas de costura
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Practicamos las técnicas básicas de costura —pespunte, sobrehilado, dobladillo, pinza— sobre retazos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Practicamos las técnicas básicas de costura —pespunte, sobrehilado, dobladillo, pinza— sobre retazos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos las técnicas de costura básicas y en qué parte de la prenda se usa cada una. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos las técnicas de costura básicas y en qué parte de la prenda se usa cada una. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la prolijidad en lo que no se ve, que es lo que distingue el trabajo bien hecho, y evaluamos qué aprendimos al practicar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la prolijidad en lo que no se ve, que es lo que distingue el trabajo bien hecho, y evaluamos qué aprendimos al practicar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el muestrario de técnicas de costura con su nombre y su aplicación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el muestrario de técnicas de costura con su nombre y su aplicación. (Producción)');
-- tema: Almohadas y cortinas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Confeccionamos una almohada y una cortina midiendo, cortando y cosiendo de principio a fin. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Confeccionamos una almohada y una cortina midiendo, cortando y cosiendo de principio a fin. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el trazo, el cálculo de tela y el proceso de confección de almohadas y cortinas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el trazo, el cálculo de tela y el proceso de confección de almohadas y cortinas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el cálculo previo que evita desperdiciar tela que cuesta, y evaluamos qué aprendimos al confeccionarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el cálculo previo que evita desperdiciar tela que cuesta, y evaluamos qué aprendimos al confeccionarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la almohada y la cortina terminadas, con su ficha de consumo de material. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la almohada y la cortina terminadas, con su ficha de consumo de material. (Producción)');
-- tema: Diferentes tipos de fundas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Confeccionamos fundas de distintos tipos, comparando sus cierres y acabados. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Confeccionamos fundas de distintos tipos, comparando sus cierres y acabados. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos los tipos de funda y el acabado que corresponde a cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos los tipos de funda y el acabado que corresponde a cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el acabado como la firma de quien confecciona, y evaluamos qué aprendimos al comparar los tipos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el acabado como la firma de quien confecciona, y evaluamos qué aprendimos al comparar los tipos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el juego de fundas terminado con su control de calidad. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el juego de fundas terminado con su control de calidad. (Producción)');
-- tema: Juego de sábanas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Confeccionamos un juego de sábanas tomando las medidas reales de una cama. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Confeccionamos un juego de sábanas tomando las medidas reales de una cama. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el cálculo de tela, el trazo y el proceso de confección de un juego de sábanas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el cálculo de tela, el trazo y el proceso de confección de un juego de sábanas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos entregar un producto completo y listo para usar en una casa, y evaluamos qué aprendimos al confeccionarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos entregar un producto completo y listo para usar en una casa, y evaluamos qué aprendimos al confeccionarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos el juego de sábanas terminado, con su ficha de medidas y de costos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos el juego de sábanas terminado, con su ficha de medidas y de costos. (Producción)');

-- ELABORACIÓN DE PRENDAS TEJIDAS
-- tema: Chalinas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Tejemos una chalina aplicando el punto elegido y manteniendo parejo el ancho de la pieza. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Tejemos una chalina aplicando el punto elegido y manteniendo parejo el ancho de la pieza. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos los puntos básicos del tejido y el cálculo de puntos y vueltas para una chalina. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos los puntos básicos del tejido y el cálculo de puntos y vueltas para una chalina. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el tejido como saber heredado de nuestras familias, y evaluamos qué aprendimos al tejer la chalina. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el tejido como saber heredado de nuestras familias, y evaluamos qué aprendimos al tejer la chalina. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la chalina terminada con su ficha de punto, material y tiempo empleado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la chalina terminada con su ficha de punto, material y tiempo empleado. (Producción)');
-- tema: Guantes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Tejemos un par de guantes tomando la medida de la mano y ajustando el número de puntos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Tejemos un par de guantes tomando la medida de la mano y ajustando el número de puntos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el trazo del guante, la medida de la mano y el tejido de los dedos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el trazo del guante, la medida de la mano y el tejido de los dedos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la paciencia que exige una pieza pequeña y exacta, y evaluamos qué aprendimos al tejer los guantes. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la paciencia que exige una pieza pequeña y exacta, y evaluamos qué aprendimos al tejer los guantes. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos el par de guantes terminado, del mismo tamaño y acabado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos el par de guantes terminado, del mismo tamaño y acabado. (Producción)');
-- tema: Ponchos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Tejemos un poncho por grupos, repartiendo las partes y uniéndolas al final. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Tejemos un poncho por grupos, repartiendo las partes y uniéndolas al final. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el poncho como prenda de nuestra cultura: sus medidas, sus colores y su significado. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el poncho como prenda de nuestra cultura: sus medidas, sus colores y su significado. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el poncho como identidad que se teje y no sólo como prenda que abriga, y evaluamos qué aprendimos al tejerlo en grupo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el poncho como identidad que se teje y no sólo como prenda que abriga, y evaluamos qué aprendimos al tejerlo en grupo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el poncho terminado a la comunidad educativa, contando el significado de sus colores. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el poncho terminado a la comunidad educativa, contando el significado de sus colores. (Producción)');

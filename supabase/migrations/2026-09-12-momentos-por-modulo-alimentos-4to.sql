-- Transformación de Alimentos · Paso 2 · momentos atados a su módulo (4° año)
-- Receta: docs/RUTA-CARRERA-BTH.md
-- Continúa 2026-09-12-desglose-numerado-transformacion-alimentos.sql
--
-- Hasta cuatro por módulo, uno por tema de primer nivel (agrupando los afines
-- cuando el módulo trae ocho o nueve), insertados agrupados por tema y en el
-- mismo orden en los cuatro tipos: con cuatro, un PDC de cuatro semanas del
-- mismo módulo ya no repite ningún texto, y la Práctica y la Valoración de una
-- semana hablan del mismo asunto.

-- ── Tres recursos de planta que faltaban ────────────────────────────────────
-- El banco tenía cinco y los cinco eran de laboratorio químico: las semanas de
-- proceso mostraban material de vidrio y hojas de seguridad de reactivos.
insert into cat_recursos_didacticos (id, nivel, area, titulo, tipo)
select * from (values
  ('e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid, 'BTH', 'Transformación de Alimentos',
   'Materia prima e insumos del proceso', 'material'),
  ('f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid, 'BTH', 'Transformación de Alimentos',
   'Equipos de proceso de la planta piloto', 'material'),
  ('a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid, 'BTH', 'Transformación de Alimentos',
   'Termómetro, pH-metro y refractómetro', 'material')
) as v(id, nivel, area, titulo, tipo)
 where not exists (select 1 from cat_recursos_didacticos r
                    where r.nivel='BTH' and r.area='Transformación de Alimentos' and r.titulo = v.titulo);

-- SEGURIDAD Y SALUD OCUPACIONAL
-- tema: Normas de seguridad industrial ISO 45001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Recorremos el taller de alimentos con una lista de verificación y anotamos los riesgos de cada puesto: fuego, vapor, filos y pisos mojados. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Recorremos el taller de alimentos con una lista de verificación y anotamos los riesgos de cada puesto: fuego, vapor, filos y pisos mojados. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la norma ISO 45001 y las normas técnicas que debe cumplir un ambiente de trabajo donde se manipulan alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la norma ISO 45001 y las normas técnicas que debe cumplir un ambiente de trabajo donde se manipulan alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que la seguridad del taller es un acuerdo del grupo y no una orden de afuera, y evaluamos qué aprendimos al revisar cada puesto. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que la seguridad del taller es un acuerdo del grupo y no una orden de afuera, y evaluamos qué aprendimos al revisar cada puesto. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el reglamento de seguridad del taller de alimentos y lo firmamos entre todas y todos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el reglamento de seguridad del taller de alimentos y lo firmamos entre todas y todos. (Producción)');
-- tema: Indumentaria e implementos de seguridad y bioseguridad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Nos equipamos con mandil, cofia, barbijo y guantes, y trabajamos una jornada comprobando el uso correcto de cada uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Nos equipamos con mandil, cofia, barbijo y guantes, y trabajamos una jornada comprobando el uso correcto de cada uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los equipos de protección personal y los protectores corporales propios de la industria alimentaria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los equipos de protección personal y los protectores corporales propios de la industria alimentaria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que la indumentaria protege al trabajador y también al alimento que va a comer otra familia, y evaluamos qué aprendimos al usarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que la indumentaria protege al trabajador y también al alimento que va a comer otra familia, y evaluamos qué aprendimos al usarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Armamos el puesto de equipo de protección del taller, con su lugar, su reposición y su responsable. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Armamos el puesto de equipo de protección del taller, con su lugar, su reposición y su responsable. (Producción)');
-- tema: Señalización de seguridad industrial
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Colocamos la señalización que falta en el taller y marcamos las salidas, el extintor y las zonas de riesgo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Colocamos la señalización que falta en el taller y marcamos las salidas, el extintor y las zonas de riesgo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la señalización de seguridad industrial y el significado de cada forma y cada color. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la señalización de seguridad industrial y el significado de cada forma y cada color. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que una señal bien puesta avisa a quien entra por primera vez al taller, y evaluamos qué aprendimos al señalizarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que una señal bien puesta avisa a quien entra por primera vez al taller, y evaluamos qué aprendimos al señalizarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el plano señalizado del taller de alimentos a la dirección de la unidad educativa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el plano señalizado del taller de alimentos a la dirección de la unidad educativa. (Producción)');
-- tema: Código de colores de seguridad industrial
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Aplicamos el código de colores a envases, tuberías y zonas del taller, y comprobamos que nada quede sin identificar. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Aplicamos el código de colores a envases, tuberías y zonas del taller, y comprobamos que nada quede sin identificar. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el código de colores de seguridad industrial y su uso en una planta de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el código de colores de seguridad industrial y su uso en una planta de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el orden visual que evita confundir un producto de limpieza con un insumo, y evaluamos qué aprendimos al aplicar el código. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el orden visual que evita confundir un producto de limpieza con un insumo, y evaluamos qué aprendimos al aplicar el código. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la cartilla del código de colores del taller y la fijamos a la entrada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD Y SALUD OCUPACIONAL' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la cartilla del código de colores del taller y la fijamos a la entrada. (Producción)');

-- PRIMEROS AUXILIOS
-- tema: Los primeros auxilios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Revisamos el botiquín del taller, comprobamos su contenido y sus fechas de vencimiento y reponemos lo que falta. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Revisamos el botiquín del taller, comprobamos su contenido y sus fechas de vencimiento y reponemos lo que falta. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos qué son los primeros auxilios y los principios básicos de actuación ante un accidente. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos qué son los primeros auxilios y los principios básicos de actuación ante un accidente. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el cuidado de la vida como el primer deber del taller, y evaluamos qué aprendimos al revisar el botiquín. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el cuidado de la vida como el primer deber del taller, y evaluamos qué aprendimos al revisar el botiquín. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Armamos el botiquín del taller con su lista de contenido y el directorio de emergencias de nuestra zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Armamos el botiquín del taller con su lista de contenido y el directorio de emergencias de nuestra zona. (Producción)');
-- tema: Normas de actuación en primeros auxilios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Simulamos los accidentes más probables del taller de alimentos —una quemadura con vapor, un corte— y aplicamos la atención que corresponde. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Simulamos los accidentes más probables del taller de alimentos —una quemadura con vapor, un corte— y aplicamos la atención que corresponde. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las normas de actuación y la secuencia de atención ante quemaduras, cortes e intoxicaciones. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las normas de actuación y la secuencia de atención ante quemaduras, cortes e intoxicaciones. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la serenidad para ayudar sin empeorar la situación, y evaluamos qué aprendimos en la simulación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la serenidad para ayudar sin empeorar la situación, y evaluamos qué aprendimos en la simulación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la cartilla de primeros auxilios del taller con los tres accidentes más probables. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la cartilla de primeros auxilios del taller con los tres accidentes más probables. (Producción)');
-- tema: Reconocimiento de signos vitales y reanimación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Practicamos el reconocimiento de signos vitales y las maniobras de reanimación por turnos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Practicamos el reconocimiento de signos vitales y las maniobras de reanimación por turnos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los signos vitales, su reconocimiento y el procedimiento de reanimación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los signos vitales, su reconocimiento y el procedimiento de reanimación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que saber reanimar puede devolver una vida a una familia, y evaluamos qué aprendimos al practicar las maniobras. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que saber reanimar puede devolver una vida a una familia, y evaluamos qué aprendimos al practicar las maniobras. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la demostración de reanimación ante el curso, paso por paso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la demostración de reanimación ante el curso, paso por paso. (Producción)');
-- tema: Material, locales y tipos de riesgo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Identificamos los tipos de riesgo del taller de alimentos y comprobamos que el local de primeros auxilios esté señalizado y accesible. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Identificamos los tipos de riesgo del taller de alimentos y comprobamos que el local de primeros auxilios esté señalizado y accesible. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el material y los locales de primeros auxilios y los tipos de riesgo propios del procesamiento de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el material y los locales de primeros auxilios y los tipos de riesgo propios del procesamiento de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que nombrar el riesgo es el primer paso para evitarlo, y evaluamos qué aprendimos al clasificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que nombrar el riesgo es el primer paso para evitarlo, y evaluamos qué aprendimos al clasificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el mapa de riesgos del taller con la ubicación del botiquín y de las salidas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRIMEROS AUXILIOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el mapa de riesgos del taller con la ubicación del botiquín y de las salidas. (Producción)');

-- DERECHO LABORAL
-- tema: Derecho al trabajo y al empleo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Entrevistamos a alguien que trabaje en una panadería, quesería o planta de alimentos de nuestra zona sobre sus condiciones de trabajo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Entrevistamos a alguien que trabaje en una panadería, quesería o planta de alimentos de nuestra zona sobre sus condiciones de trabajo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos el derecho al trabajo y al empleo y su reconocimiento en la Constitución y en la ley. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos el derecho al trabajo y al empleo y su reconocimiento en la Constitución y en la ley. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el trabajo digno como un derecho de toda la comunidad, y evaluamos qué aprendimos en la entrevista. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el trabajo digno como un derecho de toda la comunidad, y evaluamos qué aprendimos en la entrevista. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de las entrevistas con lo que encontramos sobre el rubro alimentario en nuestra zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de las entrevistas con lo que encontramos sobre el rubro alimentario en nuestra zona. (Producción)');
-- tema: Ley General del Trabajo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Comparamos lo que cuentan los talleres visitados con lo que establece la Ley General del Trabajo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Comparamos lo que cuentan los talleres visitados con lo que establece la Ley General del Trabajo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la Ley General del Trabajo en lo que toca al rubro: jornada, aguinaldo, vacación y seguridad social. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la Ley General del Trabajo en lo que toca al rubro: jornada, aguinaldo, vacación y seguridad social. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos conocer la ley como una forma de no quedar a merced de nadie, y evaluamos qué aprendimos al compararla con la práctica. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos conocer la ley como una forma de no quedar a merced de nadie, y evaluamos qué aprendimos al compararla con la práctica. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el cuadro comparativo entre lo que dice la ley y lo que ocurre en los talleres visitados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el cuadro comparativo entre lo que dice la ley y lo que ocurre en los talleres visitados. (Producción)');
-- tema: Responsabilidades y derechos del trabajador y empleador
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Representamos en grupos una negociación entre trabajadora y empleador sobre un caso real del rubro alimentario. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Representamos en grupos una negociación entre trabajadora y empleador sobre un caso real del rubro alimentario. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las responsabilidades y los derechos que la ley asigna a cada parte de la relación laboral. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las responsabilidades y los derechos que la ley asigna a cada parte de la relación laboral. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que los derechos vienen con responsabilidades para ambos lados, y evaluamos qué aprendimos en la representación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que los derechos vienen con responsabilidades para ambos lados, y evaluamos qué aprendimos en la representación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Redactamos la cartilla de derechos y obligaciones del trabajador de alimentos y la compartimos con los talleres visitados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DERECHO LABORAL' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Redactamos la cartilla de derechos y obligaciones del trabajador de alimentos y la compartimos con los talleres visitados. (Producción)');

-- SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001
-- tema: Sistemas de gestión ambiental ISO 14001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Registramos durante una semana qué residuos genera el taller de alimentos y los pesamos por tipo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Registramos durante una semana qué residuos genera el taller de alimentos y los pesamos por tipo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos qué es un sistema de gestión ambiental y qué exige la norma ISO 14001 a una planta de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos qué es un sistema de gestión ambiental y qué exige la norma ISO 14001 a una planta de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que el taller es parte del barrio y lo que sale de él llega a todos, y evaluamos qué aprendimos al medir los residuos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que el taller es parte del barrio y lo que sale de él llega a todos, y evaluamos qué aprendimos al medir los residuos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el diagnóstico ambiental del taller con los residuos medidos y su destino actual. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el diagnóstico ambiental del taller con los residuos medidos y su destino actual. (Producción)');
-- tema: Consumo responsable del agua y la energía
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Medimos el consumo de agua y de energía del taller durante una jornada de proceso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Medimos el consumo de agua y de energía del taller durante una jornada de proceso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el uso responsable de los recursos naturales, el manejo eficiente del agua y el ahorro de energía en la industria alimentaria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el uso responsable de los recursos naturales, el manejo eficiente del agua y el ahorro de energía en la industria alimentaria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que el agua que usa el lavado de materia prima es la misma que bebe la comunidad, y evaluamos qué aprendimos al medir el consumo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que el agua que usa el lavado de materia prima es la misma que bebe la comunidad, y evaluamos qué aprendimos al medir el consumo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el plan de ahorro de agua y energía del taller, con metas medibles. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el plan de ahorro de agua y energía del taller, con metas medibles. (Producción)');
-- tema: Manejo de residuos sólidos y líquidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Clasificamos los residuos del proceso —cáscaras, sueros, envases, aceites— en los recipientes que les corresponden. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Clasificamos los residuos del proceso —cáscaras, sueros, envases, aceites— en los recipientes que les corresponden. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos el manejo de residuos sólidos y líquidos y las políticas ambientales acústicas, visuales y respiratorias. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos el manejo de residuos sólidos y líquidos y las políticas ambientales acústicas, visuales y respiratorias. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que la cáscara que hoy se bota puede ser alimento de animales o abono, y evaluamos qué aprendimos al clasificar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que la cáscara que hoy se bota puede ser alimento de animales o abono, y evaluamos qué aprendimos al clasificar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Implementamos el punto de acopio y aprovechamiento de residuos orgánicos del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Implementamos el punto de acopio y aprovechamiento de residuos orgánicos del taller. (Producción)');
-- tema: Contaminación y empresas que cumplen la ISO 14001 en Bolivia
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Investigamos qué empresas alimentarias de Bolivia cumplen la ISO 14001 y qué hacen distinto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Investigamos qué empresas alimentarias de Bolivia cumplen la ISO 14001 y qué hacen distinto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la contaminación que genera la industria de alimentos y los casos de empresas certificadas en el país. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la contaminación que genera la industria de alimentos y los casos de empresas certificadas en el país. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que producir sin contaminar es posible y ya se hace en Bolivia, y evaluamos qué aprendimos al investigarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que producir sin contaminar es posible y ya se hace en Bolivia, y evaluamos qué aprendimos al investigarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe con los casos encontrados y lo aplicable a nuestro taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe con los casos encontrados y lo aplicable a nuestro taller. (Producción)');

-- OPERACIONES UNITARIAS I
-- tema: Introducción a las operaciones unitarias
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Recorremos un proceso completo del taller e identificamos qué operación unitaria ocurre en cada etapa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Recorremos un proceso completo del taller e identificamos qué operación unitaria ocurre en cada etapa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos qué es una operación unitaria y cuáles intervienen en la transformación de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos qué es una operación unitaria y cuáles intervienen en la transformación de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos entender el proceso como una secuencia y no como una receta suelta, y evaluamos qué aprendimos al identificarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos entender el proceso como una secuencia y no como una receta suelta, y evaluamos qué aprendimos al identificarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la lista de las operaciones unitarias del taller con un ejemplo real de cada una. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la lista de las operaciones unitarias del taller con un ejemplo real de cada una. (Producción)');
-- tema: Diagramas de flujo para la producción
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Dibujamos el diagrama de flujo de un producto que elaboramos, con sus entradas, salidas y tiempos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS I' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Dibujamos el diagrama de flujo de un producto que elaboramos, con sus entradas, salidas y tiempos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la interpretación y el análisis de diagramas de flujo para la producción de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS I' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la interpretación y el análisis de diagramas de flujo para la producción de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el diagrama que permite a otro repetir el proceso sin preguntarnos, y evaluamos qué aprendimos al dibujarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS I' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el diagrama que permite a otro repetir el proceso sin preguntarnos, y evaluamos qué aprendimos al dibujarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el diagrama de flujo del producto, revisado por otro grupo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS I' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el diagrama de flujo del producto, revisado por otro grupo. (Producción)');

-- BALANCE DE MATERIA
-- tema: Introducción al balance de materia
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Pesamos todo lo que entra y todo lo que sale de una elaboración del taller y comparamos los totales. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Pesamos todo lo que entra y todo lo que sale de una elaboración del taller y comparamos los totales. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos qué es un balance de materia y por qué lo que entra tiene que dar cuenta de lo que sale. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos qué es un balance de materia y por qué lo que entra tiene que dar cuenta de lo que sale. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el registro honesto de las cantidades, también cuando revelan una pérdida, y evaluamos qué aprendimos al pesar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el registro honesto de las cantidades, también cuando revelan una pérdida, y evaluamos qué aprendimos al pesar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el balance de materia de la elaboración, con sus entradas, salidas y mermas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el balance de materia de la elaboración, con sus entradas, salidas y mermas. (Producción)');
-- tema: Procesos continuos e intermitentes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Comparamos una elaboración por lotes con una continua y registramos las diferencias de tiempo y rendimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Comparamos una elaboración por lotes con una continua y registramos las diferencias de tiempo y rendimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los procesos continuos y los intermitentes y en qué conviene cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los procesos continuos y los intermitentes y en qué conviene cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos elegir el proceso según lo que el taller puede sostener, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos elegir el proceso según lo que el taller puede sostener, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el cuadro comparativo de los dos procesos con datos del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el cuadro comparativo de los dos procesos con datos del taller. (Producción)');
-- tema: Balance general de materia
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Calculamos el balance general de materia de un producto y determinamos su rendimiento real. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Calculamos el balance general de materia de un producto y determinamos su rendimiento real. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos el balance general de materia, sus entradas y salidas y el cálculo del rendimiento. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos el balance general de materia, sus entradas y salidas y el cálculo del rendimiento. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos conocer el rendimiento real antes de prometer una producción, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos conocer el rendimiento real antes de prometer una producción, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la planilla de balance con el rendimiento del producto elaborado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BALANCE DE MATERIA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la planilla de balance con el rendimiento del producto elaborado. (Producción)');

-- BUENAS PRÁCTICAS DE MANUFACTURA (BPM)
-- tema: Definiciones, infraestructura e instalaciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Evaluamos la infraestructura del taller con la lista de verificación de BPM y anotamos qué cumple y qué no. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Evaluamos la infraestructura del taller con la lista de verificación de BPM y anotamos qué cumple y qué no. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las definiciones, el objetivo y el ámbito de las Buenas Prácticas de Manufactura y los requisitos de infraestructura. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las definiciones, el objetivo y el ámbito de las Buenas Prácticas de Manufactura y los requisitos de infraestructura. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que las BPM existen para que nadie se enferme con lo que producimos, y evaluamos qué aprendimos al evaluar el taller. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que las BPM existen para que nadie se enferme con lo que producimos, y evaluamos qué aprendimos al evaluar el taller. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de cumplimiento de BPM del taller con sus observaciones. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de cumplimiento de BPM del taller con sus observaciones. (Producción)');
-- tema: Materias primas, procesos y producto terminado
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Recibimos y controlamos una materia prima aplicando los criterios de aceptación, y la registramos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Recibimos y controlamos una materia prima aplicando los criterios de aceptación, y la registramos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los requisitos de BPM para materias primas e insumos, para el proceso y para el producto terminado. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los requisitos de BPM para materias primas e insumos, para el proceso y para el producto terminado. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos rechazar una materia prima que no cumple, aunque implique parar la producción, y evaluamos qué aprendimos al controlarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos rechazar una materia prima que no cumple, aunque implique parar la producción, y evaluamos qué aprendimos al controlarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el registro de recepción de materia prima con sus criterios de aceptación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el registro de recepción de materia prima con sus criterios de aceptación. (Producción)');
-- tema: Maquinaria, equipos, utensilios y personal
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Aplicamos el procedimiento de higiene personal y de manejo de utensilios durante toda una jornada de proceso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Aplicamos el procedimiento de higiene personal y de manejo de utensilios durante toda una jornada de proceso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los requisitos de BPM para maquinaria, equipos y utensilios y las prácticas de higiene del personal. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los requisitos de BPM para maquinaria, equipos y utensilios y las prácticas de higiene del personal. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que la higiene de las manos es parte del oficio y no un trámite, y evaluamos qué aprendimos al aplicarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que la higiene de las manos es parte del oficio y no un trámite, y evaluamos qué aprendimos al aplicarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el procedimiento de higiene del personal del taller y lo fijamos en el lavamanos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el procedimiento de higiene del personal del taller y lo fijamos en el lavamanos. (Producción)');
-- tema: Control de aguas, plagas, desechos, transporte y limpieza
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Aplicamos el procedimiento de limpieza y desinfección del taller y verificamos el resultado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Aplicamos el procedimiento de limpieza y desinfección del taller y verificamos el resultado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el control de aguas, el control de plagas, el manejo de desechos, el transporte y la limpieza y desinfección. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el control de aguas, el control de plagas, el manejo de desechos, el transporte y la limpieza y desinfección. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el taller limpio como la primera garantía de un alimento inocuo, y evaluamos qué aprendimos al aplicar el procedimiento. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el taller limpio como la primera garantía de un alimento inocuo, y evaluamos qué aprendimos al aplicar el procedimiento. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el programa de limpieza y desinfección del taller, con su frecuencia y sus responsables. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='BUENAS PRÁCTICAS DE MANUFACTURA (BPM)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el programa de limpieza y desinfección del taller, con su frecuencia y sus responsables. (Producción)');

-- MÁQUINAS Y EQUIPOS I
-- tema: Introducción a máquinas, equipos e instrumentos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Reconocemos las máquinas, equipos e instrumentos del taller y señalamos las partes de cada uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Reconocemos las máquinas, equipos e instrumentos del taller y señalamos las partes de cada uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las máquinas, equipos e instrumentos de la industria alimentaria y la función de sus partes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las máquinas, equipos e instrumentos de la industria alimentaria y la función de sus partes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el cuidado de equipos que son de todo el curso, y evaluamos qué aprendimos al reconocerlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el cuidado de equipos que son de todo el curso, y evaluamos qué aprendimos al reconocerlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la ficha de cada equipo del taller, con su función y su cuidado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la ficha de cada equipo del taller, con su función y su cuidado. (Producción)');
-- tema: Uso correcto de equipos industriales alimentarios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Operamos los equipos del taller siguiendo su procedimiento de encendido, uso y apagado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Operamos los equipos del taller siguiendo su procedimiento de encendido, uso y apagado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el uso correcto de los equipos industriales alimentarios y los riesgos de operarlos mal. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el uso correcto de los equipos industriales alimentarios y los riesgos de operarlos mal. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos seguir el procedimiento aunque parezca lento, y evaluamos qué aprendimos al operar los equipos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos seguir el procedimiento aunque parezca lento, y evaluamos qué aprendimos al operar los equipos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la hoja de operación segura de cada equipo, junto a la máquina que le corresponde. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la hoja de operación segura de cada equipo, junto a la máquina que le corresponde. (Producción)');
-- tema: Controles de monitoreo y suministro de agua y vapor
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Verificamos los controles de monitoreo de los equipos y el suministro de agua y vapor antes de iniciar el proceso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Verificamos los controles de monitoreo de los equipos y el suministro de agua y vapor antes de iniciar el proceso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los controles de monitoreo de los equipos y los sistemas de suministro de agua y vapor. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los controles de monitoreo de los equipos y los sistemas de suministro de agua y vapor. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos comprobar antes de encender, que es lo que evita accidentes y pérdidas, y evaluamos qué aprendimos al verificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos comprobar antes de encender, que es lo que evita accidentes y pérdidas, y evaluamos qué aprendimos al verificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la lista de verificación previa al proceso y la aplicamos en cada práctica. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la lista de verificación previa al proceso y la aplicamos en cada práctica. (Producción)');
-- tema: Equipos de operaciones preliminares y de esterilización
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Operamos los equipos de las operaciones preliminares y el equipo de esterilización sobre una elaboración real. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Operamos los equipos de las operaciones preliminares y el equipo de esterilización sobre una elaboración real. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los equipos de la sección de operaciones preliminares y los equipos de esterilización. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los equipos de la sección de operaciones preliminares y los equipos de esterilización. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la esterilización bien hecha, de la que depende que el producto no enferme a nadie, y evaluamos qué aprendimos al operarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la esterilización bien hecha, de la que depende que el producto no enferme a nadie, y evaluamos qué aprendimos al operarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el producto procesado con el registro de su tratamiento térmico. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS I' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el producto procesado con el registro de su tratamiento térmico. (Producción)');

-- ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)
-- tema: Introducción y definiciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Identificamos los peligros biológicos, químicos y físicos de un proceso del taller, etapa por etapa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Identificamos los peligros biológicos, químicos y físicos de un proceso del taller, etapa por etapa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las definiciones del sistema HACCP y los tipos de peligro en la cadena alimentaria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las definiciones del sistema HACCP y los tipos de peligro en la cadena alimentaria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos anticipar el peligro en vez de lamentarlo, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos anticipar el peligro en vez de lamentarlo, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la tabla de peligros del proceso elegido, con su origen y su gravedad. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la tabla de peligros del proceso elegido, con su origen y su gravedad. (Producción)');
-- tema: Beneficios de la aplicación del sistema HACCP
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Comparamos un proceso con control HACCP y otro sin él, y registramos qué cambia en el resultado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Comparamos un proceso con control HACCP y otro sin él, y registramos qué cambia en el resultado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los beneficios de aplicar el sistema HACCP en una planta de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los beneficios de aplicar el sistema HACCP en una planta de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el sistema que protege al consumidor y también al productor, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el sistema que protege al consumidor y también al productor, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe con los beneficios observados en el proceso controlado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe con los beneficios observados en el proceso controlado. (Producción)');
-- tema: Principios del sistema HACCP
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Aplicamos los principios del HACCP a un proceso del taller, uno por uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Aplicamos los principios del HACCP a un proceso del taller, uno por uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los siete principios del sistema HACCP y su orden de aplicación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los siete principios del sistema HACCP y su orden de aplicación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el método que no depende de la memoria de nadie, y evaluamos qué aprendimos al aplicarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el método que no depende de la memoria de nadie, y evaluamos qué aprendimos al aplicarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el plan HACCP del proceso elegido. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el plan HACCP del proceso elegido. (Producción)');
-- tema: Puntos críticos de control, límites y monitoreo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Determinamos los puntos críticos de control del proceso, fijamos sus límites y los monitoreamos durante la elaboración. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Determinamos los puntos críticos de control del proceso, fijamos sus límites y los monitoreamos durante la elaboración. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los puntos críticos de control, los límites críticos y la vigilancia de los PCC. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los puntos críticos de control, los límites críticos y la vigilancia de los PCC. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el registro constante, sin el cual el control no existe aunque se haya hecho, y evaluamos qué aprendimos al monitorear. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el registro constante, sin el cual el control no existe aunque se haya hecho, y evaluamos qué aprendimos al monitorear. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la planilla de monitoreo de los PCC con los valores registrados en cada control. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la planilla de monitoreo de los PCC con los valores registrados en cada control. (Producción)');

-- SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000
-- tema: Inocuidad de los alimentos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Evaluamos la inocuidad de un alimento que se vende en nuestro entorno y anotamos lo que observamos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Evaluamos la inocuidad de un alimento que se vende en nuestro entorno y anotamos lo que observamos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos qué es la inocuidad de los alimentos y qué la pone en riesgo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos qué es la inocuidad de los alimentos y qué la pone en riesgo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que un alimento inocuo es un derecho de quien lo compra, y evaluamos qué aprendimos en la evaluación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que un alimento inocuo es un derecho de quien lo compra, y evaluamos qué aprendimos en la evaluación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de inocuidad del producto observado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de inocuidad del producto observado. (Producción)');
-- tema: Contaminación cruzada
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Reorganizamos el flujo del taller para separar lo crudo de lo cocido y lo limpio de lo sucio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Reorganizamos el flujo del taller para separar lo crudo de lo cocido y lo limpio de lo sucio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la contaminación cruzada, sus vías y cómo se evita en la planta. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la contaminación cruzada, sus vías y cómo se evita en la planta. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que un mismo cuchillo mal usado puede enfermar a una familia, y evaluamos qué aprendimos al reorganizar el flujo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que un mismo cuchillo mal usado puede enfermar a una familia, y evaluamos qué aprendimos al reorganizar el flujo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el plano del taller con el flujo que evita la contaminación cruzada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el plano del taller con el flujo que evita la contaminación cruzada. (Producción)');
-- tema: Enfermedades transmitidas por los alimentos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Investigamos casos de ETA ocurridos en nuestra región y reconstruimos qué falló en cada uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Investigamos casos de ETA ocurridos en nuestra región y reconstruimos qué falló en cada uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las enfermedades transmitidas por los alimentos, sus agentes y sus síntomas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las enfermedades transmitidas por los alimentos, sus agentes y sus síntomas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el peso real de nuestro trabajo, del que depende la salud de quien come, y evaluamos qué aprendimos al investigar los casos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el peso real de nuestro trabajo, del que depende la salud de quien come, y evaluamos qué aprendimos al investigar los casos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la cartilla de prevención de ETA para la comunidad educativa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la cartilla de prevención de ETA para la comunidad educativa. (Producción)');
-- tema: Cadena alimentaria y normas nacionales e internacionales
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Seguimos un alimento de nuestra zona desde su origen hasta la mesa y anotamos quién controla cada tramo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Seguimos un alimento de nuestra zona desde su origen hasta la mesa y anotamos quién controla cada tramo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la cadena alimentaria, la seguridad alimentaria y las normas del SENASAG, IBNORCA y el Codex Alimentarius. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la cadena alimentaria, la seguridad alimentaria y las normas del SENASAG, IBNORCA y el Codex Alimentarius. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la cadena que sostienen productores, transportistas y vendedores de nuestra región, y evaluamos qué aprendimos al recorrerla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la cadena que sostienen productores, transportistas y vendedores de nuestra región, y evaluamos qué aprendimos al recorrerla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el esquema de la cadena de ese alimento con la norma que aplica en cada tramo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el esquema de la cadena de ese alimento con la norma que aplica en cada tramo. (Producción)');

-- ANÁLISIS DE ALIMENTOS BROMATOLÓGICO
-- tema: Introducción al análisis de alimentos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Preparamos las muestras de alimento para su análisis, rotulándolas y registrando su procedencia. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Preparamos las muestras de alimento para su análisis, rotulándolas y registrando su procedencia. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos qué es el análisis bromatológico y para qué sirve en el control de un producto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos qué es el análisis bromatológico y para qué sirve en el control de un producto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la muestra bien tomada, de la que depende todo el resultado, y evaluamos qué aprendimos al prepararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la muestra bien tomada, de la que depende todo el resultado, y evaluamos qué aprendimos al prepararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el registro de muestras del laboratorio con su codificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el registro de muestras del laboratorio con su codificación. (Producción)');
-- tema: Análisis sensorial (organoléptico)
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Evaluamos color, olor, sabor y textura de varias muestras con una ficha de cata y comparamos resultados. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Evaluamos color, olor, sabor y textura de varias muestras con una ficha de cata y comparamos resultados. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el análisis sensorial y los criterios organolépticos de evaluación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el análisis sensorial y los criterios organolépticos de evaluación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la honestidad al describir lo que percibimos y no lo que se espera, y evaluamos qué aprendimos en la cata. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la honestidad al describir lo que percibimos y no lo que se espera, y evaluamos qué aprendimos en la cata. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la ficha de evaluación sensorial del grupo con sus resultados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la ficha de evaluación sensorial del grupo con sus resultados. (Producción)');
-- tema: Análisis fisicoquímico
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Realizamos el análisis fisicoquímico de una muestra siguiendo el procedimiento y anotando cada dato. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Realizamos el análisis fisicoquímico de una muestra siguiendo el procedimiento y anotando cada dato. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los análisis fisicoquímicos que se aplican a los alimentos y qué informa cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los análisis fisicoquímicos que se aplican a los alimentos y qué informa cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el dato registrado en el momento y no de memoria, y evaluamos qué aprendimos en el análisis. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el dato registrado en el momento y no de memoria, y evaluamos qué aprendimos en el análisis. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el informe fisicoquímico de la muestra con sus resultados y su interpretación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el informe fisicoquímico de la muestra con sus resultados y su interpretación. (Producción)');
-- tema: Mediciones de temperatura, pH, refractometría y densidad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Medimos temperatura, pH, grados Brix y densidad de las muestras con sus instrumentos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Medimos temperatura, pH, grados Brix y densidad de las muestras con sus instrumentos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la medición de temperatura, de pH, con refractómetro y de densidad, y su significado en el alimento. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la medición de temperatura, de pH, con refractómetro y de densidad, y su significado en el alimento. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el instrumento calibrado, porque una medida falsa es peor que ninguna, y evaluamos qué aprendimos al medir. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el instrumento calibrado, porque una medida falsa es peor que ninguna, y evaluamos qué aprendimos al medir. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la tabla de mediciones de las muestras con sus valores de referencia. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS DE ALIMENTOS BROMATOLÓGICO' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la tabla de mediciones de las muestras con sus valores de referencia. (Producción)');

-- ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS
-- tema: Criterios microbiológicos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Preparamos el material estéril y el medio de cultivo para el análisis, cuidando la asepsia. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Preparamos el material estéril y el medio de cultivo para el análisis, cuidando la asepsia. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los criterios microbiológicos que debe cumplir un alimento y de dónde salen. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los criterios microbiológicos que debe cumplir un alimento y de dónde salen. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la asepsia, sin la cual el análisis mide nuestra contaminación y no la del alimento, y evaluamos qué aprendimos al preparar el material. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la asepsia, sin la cual el análisis mide nuestra contaminación y no la del alimento, y evaluamos qué aprendimos al preparar el material. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el procedimiento de preparación de material estéril del laboratorio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el procedimiento de preparación de material estéril del laboratorio. (Producción)');
-- tema: Análisis de mohos, levaduras y coliformes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Sembramos muestras para mohos, levaduras y coliformes totales y las incubamos según el procedimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Sembramos muestras para mohos, levaduras y coliformes totales y las incubamos según el procedimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los mohos, las levaduras y los coliformes totales como indicadores de calidad e higiene. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los mohos, las levaduras y los coliformes totales como indicadores de calidad e higiene. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la paciencia de esperar la incubación sin adelantar conclusiones, y evaluamos qué aprendimos al sembrar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la paciencia de esperar la incubación sin adelantar conclusiones, y evaluamos qué aprendimos al sembrar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe con el recuento obtenido en cada placa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe con el recuento obtenido en cada placa. (Producción)');
-- tema: Análisis de patógenos: salmonella, E. coli y staphylococcus
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Realizamos el análisis de patógenos siguiendo estrictamente el procedimiento y las medidas de bioseguridad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Realizamos el análisis de patógenos siguiendo estrictamente el procedimiento y las medidas de bioseguridad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la salmonella, la E. coli y el staphylococcus aureus, su origen en el alimento y su riesgo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la salmonella, la E. coli y el staphylococcus aureus, su origen en el alimento y su riesgo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la bioseguridad al trabajar con patógenos, y evaluamos qué aprendimos durante el análisis. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la bioseguridad al trabajar con patógenos, y evaluamos qué aprendimos durante el análisis. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el informe de patógenos con su interpretación según la norma. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el informe de patógenos con su interpretación según la norma. (Producción)');
-- tema: Aerobios mesófilos y microorganismos anaerobios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Realizamos el recuento de aerobios mesófilos y observamos el comportamiento de los anaerobios en la muestra. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Realizamos el recuento de aerobios mesófilos y observamos el comportamiento de los anaerobios en la muestra. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los aerobios mesófilos y los microorganismos anaerobios y lo que revelan del proceso. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los aerobios mesófilos y los microorganismos anaerobios y lo que revelan del proceso. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el análisis que muestra si el proceso se hizo bien, más allá de lo que se ve, y evaluamos qué aprendimos al hacer el recuento. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el análisis que muestra si el proceso se hizo bien, más allá de lo que se ve, y evaluamos qué aprendimos al hacer el recuento. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe microbiológico completo de la muestra, con su conclusión de aptitud. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe microbiológico completo de la muestra, con su conclusión de aptitud. (Producción)');

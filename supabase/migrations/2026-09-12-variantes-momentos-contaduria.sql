-- Contaduría General · las variantes que faltaban en los 16 módulos originales
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- Contaduría fue la PRIMERA carrera de la ruta y se escribieron cuatro momentos
-- por módulo: uno por tipo. `secuenciasSinteticasSinCatalogo` toma
-- `arr[idx % N]` con el mismo idx para los cuatro tipos, así que con N = 1 un
-- PDC cuyas cuatro semanas salen del mismo módulo REPITE EL MISMO TEXTO las
-- cuatro veces. Mecánica, Textiles y Alimentos ya se hicieron con una variante
-- por tema; esto pone a Contaduría al mismo nivel.
--
-- Cada variante nueva toma un tema del módulo que la original no tocaba.

-- ADMINISTRACIÓN COMERCIAL
-- tema: La empresa y la responsabilidad social
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Averiguamos qué hace por su entorno una empresa de nuestra zona y qué esperan de ella los vecinos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ADMINISTRACIÓN COMERCIAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Averiguamos qué hace por su entorno una empresa de nuestra zona y qué esperan de ella los vecinos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la empresa y su responsabilidad social en la comunidad donde opera. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ADMINISTRACIÓN COMERCIAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la empresa y su responsabilidad social en la comunidad donde opera. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que una empresa vive del lugar donde está y le debe algo a ese lugar, y evaluamos qué aprendimos al averiguarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ADMINISTRACIÓN COMERCIAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que una empresa vive del lugar donde está y le debe algo a ese lugar, y evaluamos qué aprendimos al averiguarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el informe de responsabilidad social de la empresa estudiada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ADMINISTRACIÓN COMERCIAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el informe de responsabilidad social de la empresa estudiada. (Producción)');
-- tema: Proceso administrativo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Aplicamos las cuatro etapas del proceso administrativo a la organización de una actividad real del curso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ADMINISTRACIÓN COMERCIAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Aplicamos las cuatro etapas del proceso administrativo a la organización de una actividad real del curso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el proceso administrativo: planeación, organización, dirección y control. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ADMINISTRACIÓN COMERCIAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el proceso administrativo: planeación, organización, dirección y control. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos planificar antes de actuar, y evaluamos qué aprendimos al organizar la actividad. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ADMINISTRACIÓN COMERCIAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos planificar antes de actuar, y evaluamos qué aprendimos al organizar la actividad. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el plan de la actividad con sus cuatro etapas documentadas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ADMINISTRACIÓN COMERCIAL' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el plan de la actividad con sus cuatro etapas documentadas. (Producción)');

-- REALIDAD ECONÓMICA EN LAS SOCIEDADES
-- tema: Estructura del sistema económico y factores de producción
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Identificamos en nuestra región qué se produce, con qué recursos y quién lo trabaja. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REALIDAD ECONÓMICA EN LAS SOCIEDADES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Identificamos en nuestra región qué se produce, con qué recursos y quién lo trabaja. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la estructura del sistema económico boliviano y los factores de producción. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REALIDAD ECONÓMICA EN LAS SOCIEDADES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la estructura del sistema económico boliviano y los factores de producción. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos reconocer el trabajo de quienes producen en nuestra región, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REALIDAD ECONÓMICA EN LAS SOCIEDADES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos reconocer el trabajo de quienes producen en nuestra región, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el mapa productivo de nuestra zona con sus factores de producción. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REALIDAD ECONÓMICA EN LAS SOCIEDADES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el mapa productivo de nuestra zona con sus factores de producción. (Producción)');
-- tema: Tipos de sociedades según el Código de Comercio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Averiguamos bajo qué tipo de sociedad están constituidos los negocios de nuestro entorno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REALIDAD ECONÓMICA EN LAS SOCIEDADES' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Averiguamos bajo qué tipo de sociedad están constituidos los negocios de nuestro entorno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos los tipos de sociedad que reconoce el Código de Comercio y sus diferencias. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REALIDAD ECONÓMICA EN LAS SOCIEDADES' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos los tipos de sociedad que reconoce el Código de Comercio y sus diferencias. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos elegir la forma jurídica que protege a los socios y a quien contrata con ellos, y evaluamos qué aprendimos al averiguarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REALIDAD ECONÓMICA EN LAS SOCIEDADES' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos elegir la forma jurídica que protege a los socios y a quien contrata con ellos, y evaluamos qué aprendimos al averiguarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el cuadro de tipos de sociedad con un ejemplo real de cada uno. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REALIDAD ECONÓMICA EN LAS SOCIEDADES' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el cuadro de tipos de sociedad con un ejemplo real de cada uno. (Producción)');

-- DERECHO DE COMERCIO
-- tema: El comerciante, sus obligaciones y libros contables
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Verificamos qué libros lleva un comerciante de nuestra zona y si cumplen lo que exige la ley. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Verificamos qué libros lleva un comerciante de nuestra zona y si cumplen lo que exige la ley. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las obligaciones del comerciante y los libros contables que la ley le exige. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las obligaciones del comerciante y los libros contables que la ley le exige. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos llevar los libros al día como respeto por quien confía en el negocio, y evaluamos qué aprendimos al verificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos llevar los libros al día como respeto por quien confía en el negocio, y evaluamos qué aprendimos al verificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos la guía de obligaciones del comerciante para los negocios de nuestro barrio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos la guía de obligaciones del comerciante para los negocios de nuestro barrio. (Producción)');
-- tema: Los actos de comercio y el registro de comercio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Distinguimos en casos reales cuáles son actos de comercio y cuáles no, y revisamos un registro. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Distinguimos en casos reales cuáles son actos de comercio y cuáles no, y revisamos un registro. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos los actos de comercio y el funcionamiento del registro de comercio. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos los actos de comercio y el funcionamiento del registro de comercio. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la formalidad que da respaldo legal a lo que se acuerda, y evaluamos qué aprendimos al distinguirlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la formalidad que da respaldo legal a lo que se acuerda, y evaluamos qué aprendimos al distinguirlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el análisis de los casos con su clasificación fundamentada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el análisis de los casos con su clasificación fundamentada. (Producción)');
-- tema: Auxiliares del comercio y del comerciante
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Identificamos a los auxiliares del comercio que intervienen en la actividad de un negocio de la zona. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Identificamos a los auxiliares del comercio que intervienen en la actividad de un negocio de la zona. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los auxiliares del comercio y del comerciante y su función. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los auxiliares del comercio y del comerciante y su función. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el trabajo de quienes sostienen el comercio sin aparecer en el mostrador, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el trabajo de quienes sostienen el comercio sin aparecer en el mostrador, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el esquema de los auxiliares que intervienen en el negocio estudiado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DERECHO DE COMERCIO' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el esquema de los auxiliares que intervienen en el negocio estudiado. (Producción)');

-- DOCUMENTOS MERCANTILES
-- tema: El cheque
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Llenamos cheques con distintos casos y reconocemos los errores que los hacen rechazables. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Llenamos cheques con distintos casos y reconocemos los errores que los hacen rechazables. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el cheque, sus partes, sus clases y las causas de su rechazo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el cheque, sus partes, sus clases y las causas de su rechazo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el cuidado al girar un cheque, que compromete el nombre de quien firma, y evaluamos qué aprendimos al llenarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el cuidado al girar un cheque, que compromete el nombre de quien firma, y evaluamos qué aprendimos al llenarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el muestrario de cheques llenados con sus observaciones. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el muestrario de cheques llenados con sus observaciones. (Producción)');
-- tema: Letra de cambio y pagaré
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Llenamos una letra de cambio y un pagaré de un caso real y seguimos su vencimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Llenamos una letra de cambio y un pagaré de un caso real y seguimos su vencimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la letra de cambio y el pagaré, sus requisitos y sus diferencias. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la letra de cambio y el pagaré, sus requisitos y sus diferencias. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos entender lo que se firma antes de firmarlo, y evaluamos qué aprendimos al llenarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos entender lo que se firma antes de firmarlo, y evaluamos qué aprendimos al llenarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la letra y el pagaré llenados con su calendario de vencimiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la letra y el pagaré llenados con su calendario de vencimiento. (Producción)');
-- tema: Boleta de garantía, DUI y DUE
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Revisamos una boleta de garantía y una póliza de importación y ubicamos sus datos principales. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Revisamos una boleta de garantía y una póliza de importación y ubicamos sus datos principales. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la boleta de garantía y las pólizas de importación y exportación (DUI y DUE). (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la boleta de garantía y las pólizas de importación y exportación (DUI y DUE). (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos conocer los documentos del comercio exterior, que mueve buena parte de nuestra economía, y evaluamos qué aprendimos al revisarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos conocer los documentos del comercio exterior, que mueve buena parte de nuestra economía, y evaluamos qué aprendimos al revisarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos la ficha explicativa de cada documento con su uso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='DOCUMENTOS MERCANTILES' limit 1),
       array['0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos la ficha explicativa de cada documento con su uso. (Producción)');

-- MANUAL Y PLAN DE CUENTAS
-- tema: Definición y partes de una cuenta
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Armamos en el pizarrón la estructura de una cuenta T y registramos movimientos en ella. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Armamos en el pizarrón la estructura de una cuenta T y registramos movimientos en ella. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la definición de cuenta, sus partes y la función del manual de cuentas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la definición de cuenta, sus partes y la función del manual de cuentas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el lenguaje común que permite a dos contadores entenderse, y evaluamos qué aprendimos al armar las cuentas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el lenguaje común que permite a dos contadores entenderse, y evaluamos qué aprendimos al armar las cuentas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el ejercicio de cuentas T con sus movimientos registrados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el ejercicio de cuentas T con sus movimientos registrados. (Producción)');
-- tema: Reglas para el movimiento de las cuentas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Aplicamos las reglas de cargo y abono a operaciones de activo, pasivo, patrimonio, ingresos y egresos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Aplicamos las reglas de cargo y abono a operaciones de activo, pasivo, patrimonio, ingresos y egresos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos las reglas de movimiento de cada grupo de cuentas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos las reglas de movimiento de cada grupo de cuentas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la regla que ordena el registro y evita la interpretación libre, y evaluamos qué aprendimos al aplicarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la regla que ordena el registro y evita la interpretación libre, y evaluamos qué aprendimos al aplicarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la tabla de operaciones con su cargo y abono correctos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la tabla de operaciones con su cargo y abono correctos. (Producción)');
-- tema: Clasificación y nomenclatura de las cuentas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Clasificamos las cuentas de un negocio en reales y nominales y les asignamos su código. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Clasificamos las cuentas de un negocio en reales y nominales y les asignamos su código. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la clasificación de las cuentas y la nomenclatura del plan de cuentas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la clasificación de las cuentas y la nomenclatura del plan de cuentas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el plan de cuentas ordenado, que permite encontrar cualquier dato después, y evaluamos qué aprendimos al codificarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el plan de cuentas ordenado, que permite encontrar cualquier dato después, y evaluamos qué aprendimos al codificarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el plan de cuentas del negocio con su codificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='MANUAL Y PLAN DE CUENTAS' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el plan de cuentas del negocio con su codificación. (Producción)');

-- REGISTRO CONTABLES
-- tema: Libros que obliga el Código de Comercio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Revisamos los libros de un negocio y verificamos que cumplan las condiciones que exige la ley. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Revisamos los libros de un negocio y verificamos que cumplan las condiciones que exige la ley. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los libros principales y auxiliares y sus condiciones intrínsecas y extrínsecas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los libros principales y auxiliares y sus condiciones intrínsecas y extrínsecas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el libro llevado en forma, que es lo que da fe ante un tercero, y evaluamos qué aprendimos al revisarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el libro llevado en forma, que es lo que da fe ante un tercero, y evaluamos qué aprendimos al revisarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos la lista de verificación de los libros obligatorios del negocio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos la lista de verificación de los libros obligatorios del negocio. (Producción)');
-- tema: Libro mayor
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Trasladamos al libro mayor los asientos del diario y obtenemos los saldos de cada cuenta. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Trasladamos al libro mayor los asientos del diario y obtenemos los saldos de cada cuenta. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el libro mayor, sus partes y su relación con el libro diario. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el libro mayor, sus partes y su relación con el libro diario. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el traslado prolijo, porque un error aquí arrastra hasta el balance, y evaluamos qué aprendimos al mayorizar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el traslado prolijo, porque un error aquí arrastra hasta el balance, y evaluamos qué aprendimos al mayorizar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el libro mayor del período con sus saldos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el libro mayor del período con sus saldos. (Producción)');
-- tema: Balance de comprobación de sumas y saldos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Elaboramos el balance de comprobación y verificamos que sumas y saldos cuadren. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Elaboramos el balance de comprobación y verificamos que sumas y saldos cuadren. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el balance de comprobación de sumas y saldos y su función de control. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el balance de comprobación de sumas y saldos y su función de control. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la comprobación que detecta el error antes de que llegue al estado financiero, y evaluamos qué aprendimos al elaborarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la comprobación que detecta el error antes de que llegue al estado financiero, y evaluamos qué aprendimos al elaborarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el balance de comprobación cuadrado, con su verificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='REGISTRO CONTABLES' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el balance de comprobación cuadrado, con su verificación. (Producción)');

-- AJUSTE Y REGULARIZACIÓN DE CUENTAS
-- tema: Actualización y depreciación del activo fijo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos la depreciación y la actualización de los activos fijos de un negocio y registramos sus asientos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos la depreciación y la actualización de los activos fijos de un negocio y registramos sus asientos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la actualización y la depreciación del activo fijo y sus métodos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la actualización y la depreciación del activo fijo y sus métodos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos reconocer el desgaste real de lo que la empresa usa, y evaluamos qué aprendimos al calcular la depreciación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos reconocer el desgaste real de lo que la empresa usa, y evaluamos qué aprendimos al calcular la depreciación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la tabla de depreciación con sus asientos de ajuste. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la tabla de depreciación con sus asientos de ajuste. (Producción)');
-- tema: Ingresos y gastos acumulados y diferidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Identificamos los ingresos y gastos que corresponden a otro período y preparamos sus asientos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Identificamos los ingresos y gastos que corresponden a otro período y preparamos sus asientos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos los ingresos y gastos acumulados y los diferidos y su tratamiento. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos los ingresos y gastos acumulados y los diferidos y su tratamiento. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos poner cada gasto en el período que le toca, que es lo que hace comparables los resultados, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos poner cada gasto en el período que le toca, que es lo que hace comparables los resultados, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos los asientos de acumulados y diferidos con su justificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos los asientos de acumulados y diferidos con su justificación. (Producción)');
-- tema: Previsión para cuentas incobrables y hoja de trabajo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos la previsión para incobrables y armamos la hoja de trabajo de diez columnas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos la previsión para incobrables y armamos la hoja de trabajo de diez columnas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la previsión para cuentas incobrables y la hoja de trabajo de 10 y 12 columnas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la previsión para cuentas incobrables y la hoja de trabajo de 10 y 12 columnas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos reconocer lo que probablemente no se cobrará, en vez de inflar el resultado, y evaluamos qué aprendimos al calcular la previsión. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos reconocer lo que probablemente no se cobrará, en vez de inflar el resultado, y evaluamos qué aprendimos al calcular la previsión. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la hoja de trabajo completa con sus ajustes. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='AJUSTE Y REGULARIZACIÓN DE CUENTAS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la hoja de trabajo completa con sus ajustes. (Producción)');

-- TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES
-- tema: Registro de compras IVA
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Registramos las facturas de compra del mes en el libro de compras IVA y determinamos el crédito fiscal. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Registramos las facturas de compra del mes en el libro de compras IVA y determinamos el crédito fiscal. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el registro de compras IVA y la determinación del crédito fiscal. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el registro de compras IVA y la determinación del crédito fiscal. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos exigir factura en cada compra, que es lo que sostiene el crédito fiscal del negocio, y evaluamos qué aprendimos al registrarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos exigir factura en cada compra, que es lo que sostiene el crédito fiscal del negocio, y evaluamos qué aprendimos al registrarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el libro de compras IVA del mes con su total. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el libro de compras IVA del mes con su total. (Producción)');
-- tema: Registro de ventas IVA
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Registramos las facturas de venta del mes y determinamos el débito fiscal del período. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Registramos las facturas de venta del mes y determinamos el débito fiscal del período. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el registro de ventas IVA y la determinación del débito fiscal. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el registro de ventas IVA y la determinación del débito fiscal. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos emitir factura por cada venta como obligación y no como opción, y evaluamos qué aprendimos al registrarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos emitir factura por cada venta como obligación y no como opción, y evaluamos qué aprendimos al registrarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el libro de ventas IVA del mes con su total. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el libro de ventas IVA del mes con su total. (Producción)');

-- ESTADOS FINANCIEROS
-- tema: Estado de resultados
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Elaboramos el estado de resultados del negocio a partir de sus cuentas nominales. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Elaboramos el estado de resultados del negocio a partir de sus cuentas nominales. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el estado de resultados, sus partes y su importancia. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el estado de resultados, sus partes y su importancia. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el estado que muestra si el trabajo del año dejó ganancia o pérdida, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el estado que muestra si el trabajo del año dejó ganancia o pérdida, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el estado de resultados del período con su estructura completa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el estado de resultados del período con su estructura completa. (Producción)');
-- tema: Balance general
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Elaboramos el balance general del negocio con su activo, pasivo y patrimonio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Elaboramos el balance general del negocio con su activo, pasivo y patrimonio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el balance general, su concepto, su estructura y sus partes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el balance general, su concepto, su estructura y sus partes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el balance que dice la verdad sobre lo que la empresa tiene y debe, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el balance que dice la verdad sobre lo que la empresa tiene y debe, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el balance general del período, cuadrado y firmado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el balance general del período, cuadrado y firmado. (Producción)');
-- tema: Asientos de cierre preparatorios y definitivos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Registramos los asientos de cierre del período y dejamos los libros listos para la gestión siguiente. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Registramos los asientos de cierre del período y dejamos los libros listos para la gestión siguiente. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los asientos de cierre preparatorios y los definitivos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los asientos de cierre preparatorios y los definitivos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos cerrar bien un período para que el siguiente empiece limpio, y evaluamos qué aprendimos al registrarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos cerrar bien un período para que el siguiente empiece limpio, y evaluamos qué aprendimos al registrarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos los libros cerrados con sus asientos de cierre. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ESTADOS FINANCIEROS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos los libros cerrados con sus asientos de cierre. (Producción)');

-- SISTEMAS Y MÉTODOS DE INVENTARIOS
-- tema: Control periódico y control perpetuo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Aplicamos el control periódico y el perpetuo a la misma mercadería y comparamos los resultados. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Aplicamos el control periódico y el perpetuo a la misma mercadería y comparamos los resultados. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el control periódico y el control perpetuo de inventarios y sus diferencias. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el control periódico y el control perpetuo de inventarios y sus diferencias. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos elegir el sistema que el negocio puede sostener en la práctica, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos elegir el sistema que el negocio puede sostener en la práctica, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el cuadro comparativo de los dos sistemas con datos reales. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el cuadro comparativo de los dos sistemas con datos reales. (Producción)');
-- tema: Kárdex físico valorado
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Llevamos el kárdex de un producto durante varias operaciones con promedios ponderados. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Llevamos el kárdex de un producto durante varias operaciones con promedios ponderados. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el kárdex físico valorado y el método de promedios ponderados. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el kárdex físico valorado y el método de promedios ponderados. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el registro al día, sin el cual no se sabe qué hay ni cuánto vale, y evaluamos qué aprendimos al llevar el kárdex. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el registro al día, sin el cual no se sabe qué hay ni cuánto vale, y evaluamos qué aprendimos al llevar el kárdex. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el kárdex del producto con su valoración. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el kárdex del producto con su valoración. (Producción)');
-- tema: Métodos PEPS y UEPS
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Valoramos un mismo inventario por PEPS y por UEPS y comparamos el resultado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Valoramos un mismo inventario por PEPS y por UEPS y comparamos el resultado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los métodos PEPS y UEPS y su efecto en el costo de ventas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los métodos PEPS y UEPS y su efecto en el costo de ventas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos entender que el método elegido cambia el resultado que se informa, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos entender que el método elegido cambia el resultado que se informa, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el informe comparativo PEPS-UEPS con su conclusión. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMAS Y MÉTODOS DE INVENTARIOS' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el informe comparativo PEPS-UEPS con su conclusión. (Producción)');

-- PLANILLA DE SUELDOS
-- tema: Marco normativo para la elaboración de planillas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Revisamos la normativa vigente y anotamos qué debe contener obligatoriamente una planilla. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Revisamos la normativa vigente y anotamos qué debe contener obligatoriamente una planilla. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el marco normativo para la elaboración de planillas de sueldos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el marco normativo para la elaboración de planillas de sueldos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que detrás de cada planilla hay una familia que espera ese pago completo, y evaluamos qué aprendimos al revisar la norma. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que detrás de cada planilla hay una familia que espera ese pago completo, y evaluamos qué aprendimos al revisar la norma. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos la lista de requisitos legales de una planilla. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos la lista de requisitos legales de una planilla. (Producción)');
-- tema: Planilla de cargas sociales
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Elaboramos la planilla de cargas sociales del caso y calculamos los aportes que corresponden. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Elaboramos la planilla de cargas sociales del caso y calculamos los aportes que corresponden. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la planilla de cargas sociales y los aportes patronales y laborales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la planilla de cargas sociales y los aportes patronales y laborales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el aporte que sostiene la jubilación y la salud del trabajador, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el aporte que sostiene la jubilación y la salud del trabajador, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la planilla de cargas sociales con sus aportes calculados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la planilla de cargas sociales con sus aportes calculados. (Producción)');
-- tema: Planilla tributaria
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Elaboramos la planilla tributaria del caso y determinamos el impuesto que corresponde retener. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Elaboramos la planilla tributaria del caso y determinamos el impuesto que corresponde retener. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la planilla tributaria y la retención del impuesto sobre los ingresos del trabajador. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la planilla tributaria y la retención del impuesto sobre los ingresos del trabajador. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la exactitud de la retención, que de menos perjudica al fisco y de más al trabajador, y evaluamos qué aprendimos al calcularla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la exactitud de la retención, que de menos perjudica al fisco y de más al trabajador, y evaluamos qué aprendimos al calcularla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos la planilla tributaria con su cálculo verificado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='PLANILLA DE SUELDOS' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos la planilla tributaria con su cálculo verificado. (Producción)');

-- BURÓ DE CONTABILIDAD
-- tema: Aplicación práctica de llenado de formularios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Llenamos los formularios impositivos del caso que atendemos en el buró y los revisamos entre compañeros. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Llenamos los formularios impositivos del caso que atendemos en el buró y los revisamos entre compañeros. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el llenado de los formularios vigentes y sus plazos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el llenado de los formularios vigentes y sus plazos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la presentación en plazo, que evita multas a quien confió en nosotros, y evaluamos qué aprendimos al llenarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la presentación en plazo, que evita multas a quien confió en nosotros, y evaluamos qué aprendimos al llenarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos los formularios del caso listos para presentar. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos los formularios del caso listos para presentar. (Producción)');
-- tema: Aplicación práctica de libros de contabilidad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Llevamos los libros del caso del buró durante todo el período, con sus documentos de respaldo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Llevamos los libros del caso del buró durante todo el período, con sus documentos de respaldo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la llevanza práctica de los libros de contabilidad de un cliente. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la llevanza práctica de los libros de contabilidad de un cliente. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la constancia de registrar día a día en vez de acumular para el final, y evaluamos qué aprendimos al llevarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la constancia de registrar día a día en vez de acumular para el final, y evaluamos qué aprendimos al llevarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos los libros del caso al día y respaldados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'0cdbff6c-1677-4b16-ad3e-00351e706b2b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos los libros del caso al día y respaldados. (Producción)');
-- tema: Preparación de estados financieros y asientos de cierre
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Preparamos los estados financieros del caso del buró y registramos sus asientos de cierre. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Preparamos los estados financieros del caso del buró y registramos sus asientos de cierre. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la preparación de estados financieros y los asientos de cierre en la práctica del buró. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la preparación de estados financieros y los asientos de cierre en la práctica del buró. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos entregar al cliente un trabajo completo y comprensible, y evaluamos qué aprendimos al prepararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos entregar al cliente un trabajo completo y comprensible, y evaluamos qué aprendimos al prepararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos la carpeta final del caso con sus estados financieros. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='BURÓ DE CONTABILIDAD' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos la carpeta final del caso con sus estados financieros. (Producción)');

-- CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD
-- tema: Normas de contabilidad vigentes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Ubicamos en la normativa vigente la regla que aplica a tres casos contables concretos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Ubicamos en la normativa vigente la regla que aplica a tres casos contables concretos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las disposiciones técnicas y las normas de contabilidad vigentes en Bolivia. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las disposiciones técnicas y las normas de contabilidad vigentes en Bolivia. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos fundamentar cada decisión contable en una norma y no en la costumbre, y evaluamos qué aprendimos al ubicarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos fundamentar cada decisión contable en una norma y no en la costumbre, y evaluamos qué aprendimos al ubicarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos la ficha de los tres casos con la norma que los resuelve. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos la ficha de los tres casos con la norma que los resuelve. (Producción)');
-- tema: Estado de flujo de efectivo y evolución del patrimonio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Elaboramos el estado de flujo de efectivo y el de evolución del patrimonio de un caso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Elaboramos el estado de flujo de efectivo y el de evolución del patrimonio de un caso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el estado de flujo de efectivo y el de evolución del patrimonio neto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el estado de flujo de efectivo y el de evolución del patrimonio neto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos saber de dónde vino y a dónde fue el dinero, más allá de la utilidad, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos saber de dónde vino y a dónde fue el dinero, más allá de la utilidad, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos los dos estados con su interpretación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos los dos estados con su interpretación. (Producción)');
-- tema: Notas a los estados financieros
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Redactamos las notas que explican las cifras de los estados financieros del caso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Redactamos las notas que explican las cifras de los estados financieros del caso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos las notas a los estados financieros y su contenido obligatorio. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos las notas a los estados financieros y su contenido obligatorio. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos explicar las cifras para que las entienda quien no es contador, y evaluamos qué aprendimos al redactarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos explicar las cifras para que las entienda quien no es contador, y evaluamos qué aprendimos al redactarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos los estados financieros con sus notas explicativas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos los estados financieros con sus notas explicativas. (Producción)');

-- ECONOMÍA APLICADA
-- tema: Elección del consumidor y la demanda
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Encuestamos a compradores de la feria sobre qué eligen y por qué, y ordenamos sus razones. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Encuestamos a compradores de la feria sobre qué eligen y por qué, y ordenamos sus razones. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la elección del consumidor y la formación de la demanda. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la elección del consumidor y la formación de la demanda. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos entender las decisiones de quienes compran con poco, y evaluamos qué aprendimos en la encuesta. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos entender las decisiones de quienes compran con poco, y evaluamos qué aprendimos en la encuesta. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el informe de la encuesta con las razones de elección encontradas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el informe de la encuesta con las razones de elección encontradas. (Producción)');
-- tema: Producción y utilización de insumos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Analizamos qué insumos usa un pequeño productor de la zona y cuánto le rinde cada uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Analizamos qué insumos usa un pequeño productor de la zona y cuánto le rinde cada uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos la producción y la utilización de insumos en una unidad productiva. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos la producción y la utilización de insumos en una unidad productiva. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el aprovechamiento del insumo, que en un negocio pequeño decide si hay ganancia, y evaluamos qué aprendimos al analizarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el aprovechamiento del insumo, que en un negocio pequeño decide si hay ganancia, y evaluamos qué aprendimos al analizarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el informe de rendimiento de insumos del productor estudiado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el informe de rendimiento de insumos del productor estudiado. (Producción)');
-- tema: Maximización de las ganancias en las empresas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Calculamos a qué nivel de producción el negocio estudiado obtiene su mayor ganancia. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Calculamos a qué nivel de producción el negocio estudiado obtiene su mayor ganancia. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la maximización de las ganancias y sus límites. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la maximización de las ganancias y sus límites. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que ganar más no puede ser a costa de quien trabaja ni del entorno, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que ganar más no puede ser a costa de quien trabaja ni del entorno, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el análisis con la recomendación de producción para el negocio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='ECONOMÍA APLICADA' limit 1),
       array['fdf96ede-255c-4180-b2e0-859e3a7a5e3b'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el análisis con la recomendación de producción para el negocio. (Producción)');

-- SISTEMA FINANCIERO NACIONAL
-- tema: Sistema bancario
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Comparamos las condiciones de una cuenta de ahorro en dos bancos de nuestra ciudad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMA FINANCIERO NACIONAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Comparamos las condiciones de una cuenta de ahorro en dos bancos de nuestra ciudad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos la historia de la banca, la definición de banco y su función en la economía. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMA FINANCIERO NACIONAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos la historia de la banca, la definición de banco y su función en la economía. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos comparar antes de elegir dónde poner el dinero de la familia, y evaluamos qué aprendimos al comparar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMA FINANCIERO NACIONAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos comparar antes de elegir dónde poner el dinero de la familia, y evaluamos qué aprendimos al comparar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el cuadro comparativo de las condiciones de ahorro encontradas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMA FINANCIERO NACIONAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid,'d8f5a2b6-0e27-4d39-9b4a-5a7c9e1f3d04'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el cuadro comparativo de las condiciones de ahorro encontradas. (Producción)');
-- tema: Sistema no bancario
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Averiguamos qué ofrecen las cooperativas y mutuales de nuestra zona y a quiénes atienden. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMA FINANCIERO NACIONAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Averiguamos qué ofrecen las cooperativas y mutuales de nuestra zona y a quiénes atienden. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos los fondos financieros privados, las cooperativas de ahorro y crédito y las mutuales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMA FINANCIERO NACIONAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos los fondos financieros privados, las cooperativas de ahorro y crédito y las mutuales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos a las cooperativas que atienden a quien el banco no atiende, y evaluamos qué aprendimos al averiguarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMA FINANCIERO NACIONAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos a las cooperativas que atienden a quien el banco no atiende, y evaluamos qué aprendimos al averiguarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos el mapa de entidades financieras de nuestra zona con sus servicios. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='SISTEMA FINANCIERO NACIONAL' limit 1),
       array['57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos el mapa de entidades financieras de nuestra zona con sus servicios. (Producción)');

-- CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA
-- tema: Manual de cuentas y nomenclatura de una entidad financiera
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Comparamos el plan de cuentas de una entidad financiera con el de una empresa comercial. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Comparamos el plan de cuentas de una entidad financiera con el de una empresa comercial. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos el manual de cuentas y la nomenclatura propios de las entidades financieras. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos el manual de cuentas y la nomenclatura propios de las entidades financieras. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos que cada actividad exige su propio plan de cuentas, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos que cada actividad exige su propio plan de cuentas, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Elaboramos el cuadro comparativo de ambos planes de cuentas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['437013a7-fdc4-4acc-82e5-d8ac83c479a5'::uuid,'57ff5378-68fd-4c2d-a7d1-232c0435fd75'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Elaboramos el cuadro comparativo de ambos planes de cuentas. (Producción)');
-- tema: Ciclo contable de la entidad financiera
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Registramos operaciones típicas de una entidad financiera en su libro diario y mayor. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Registramos operaciones típicas de una entidad financiera en su libro diario y mayor. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Analizamos el ciclo contable de una entidad financiera, de los comprobantes al balance de comprobación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Analizamos el ciclo contable de una entidad financiera, de los comprobantes al balance de comprobación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos el registro riguroso en una entidad que maneja el dinero de mucha gente, y evaluamos qué aprendimos al registrarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos el registro riguroso en una entidad que maneja el dinero de mucha gente, y evaluamos qué aprendimos al registrarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Entregamos el ciclo contable completo de las operaciones registradas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['71ffc3fe-44b9-4f2a-95a4-f33cf771bdc8'::uuid,'b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Entregamos el ciclo contable completo de las operaciones registradas. (Producción)');
-- tema: Estados financieros y aspectos impositivos de las entidades financieras
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Práctica', 'Elaboramos los estados financieros de la entidad del caso y revisamos sus obligaciones impositivas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Práctica' and texto='Elaboramos los estados financieros de la entidad del caso y revisamos sus obligaciones impositivas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Teoría', 'Estudiamos los estados financieros de las entidades financieras y sus aspectos impositivos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Teoría' and texto='Estudiamos los estados financieros de las entidades financieras y sus aspectos impositivos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Valoración', 'Valoramos la transparencia de una entidad que responde por los ahorros de la comunidad, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Valoración' and texto='Valoramos la transparencia de una entidad que responde por los ahorros de la comunidad, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Contaduría General', 'Producción', 'Presentamos los estados financieros de la entidad con su resumen impositivo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Contaduría General' and titulo='CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA' limit 1),
       array['b90f78e7-f858-46c0-847b-a220bc0feb67'::uuid,'92e5c206-4fd9-49a9-b9a8-56bb213d075a'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Contaduría General'
                      and momento='Producción' and texto='Presentamos los estados financieros de la entidad con su resumen impositivo. (Producción)');

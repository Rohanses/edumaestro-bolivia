-- Mecánica Automotriz · Paso 2 · momentos atados a su módulo (4° año)
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- `cat_momentos_formativos.contenido_id` estaba sin usar en toda la carrera: los
-- 40 momentos eran del ÁREA y hablaban en abstracto («del contenido de la
-- semana»), porque uno solo tenía que servir a los 18 módulos.
--
-- Se escriben CUATRO por cada TEMA de primer nivel del módulo, y no cuatro por
-- módulo: `secuenciasSinteticasSinCatalogo` toma arr[idx % N] con el mismo idx
-- para los cuatro tipos, así que agrupados por tema y en el mismo orden, cada
-- semana recibe los cuatro momentos DEL MISMO tema y ninguna repite a otra. Con
-- cuatro por módulo, un PDC de cuatro semanas del mismo módulo habría repetido
-- el mismo texto cuatro veces.
--
-- Los transversales de todas las carreras —Creatividad y mirada empresarial,
-- Taller de modalidad de graduación— se quedan con los momentos del área: para
-- ellos son apropiados, no son contenido de la especialidad.

-- MOTORES A GASOLINA I
-- tema: Introducción a la mecánica automotriz
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Recorremos el taller del colegio y reconocemos sus áreas de trabajo, la prensa y los materiales que se usan en cada una, anotando para qué sirve cada puesto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Recorremos el taller del colegio y reconocemos sus áreas de trabajo, la prensa y los materiales que se usan en cada una, anotando para qué sirve cada puesto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos qué es la mecánica automotriz como oficio y qué propiedades tienen los materiales del taller, con ejemplos de los vehículos que circulan en nuestra comunidad. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos qué es la mecánica automotriz como oficio y qué propiedades tienen los materiales del taller, con ejemplos de los vehículos que circulan en nuestra comunidad. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el cuidado del espacio común del taller como una responsabilidad de todos y evaluamos qué aprendimos al reconocer cada área de trabajo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el cuidado del espacio común del taller como una responsabilidad de todos y evaluamos qué aprendimos al reconocer cada área de trabajo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos un plano del taller señalando las áreas, los equipos y las salidas de emergencia, y lo colocamos a la entrada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos un plano del taller señalando las áreas, los equipos y las salidas de emergencia, y lo colocamos a la entrada. (Producción)');
-- tema: Herramientas de uso automotriz
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Identificamos y clasificamos las llaves del taller por forma y medida, y practicamos el ajuste y aflojado en uniones roscadas reales. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Identificamos y clasificamos las llaves del taller por forma y medida, y practicamos el ajuste y aflojado en uniones roscadas reales. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos las llaves según su forma y medida, y las herramientas de desbaste y de golpe, reconociendo el uso correcto de cada una. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos las llaves según su forma y medida, y las herramientas de desbaste y de golpe, reconociendo el uso correcto de cada una. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que usar la herramienta correcta cuida la pieza y a quien trabaja, y evaluamos qué aprendimos al clasificar las llaves. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que usar la herramienta correcta cuida la pieza y a quien trabaja, y evaluamos qué aprendimos al clasificar las llaves. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Organizamos el tablero de herramientas del taller con la silueta y el nombre de cada una, para que se note de inmediato si falta alguna. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Organizamos el tablero de herramientas del taller con la silueta y el nombre de cada una, para que se note de inmediato si falta alguna. (Producción)');
-- tema: Equipos auxiliares del taller
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Operamos el taladro de mesa y el esmeril con las protecciones puestas, siguiendo el procedimiento de encendido, uso y apagado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Operamos el taladro de mesa y el esmeril con las protecciones puestas, siguiendo el procedimiento de encendido, uso y apagado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Describimos el taladro manual, el de pedestal y el esmeril: su clasificación, sus usos y la evolución del automóvil que los hizo necesarios. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Describimos el taladro manual, el de pedestal y el esmeril: su clasificación, sus usos y la evolución del automóvil que los hizo necesarios. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que ningún trabajo vale una lesión y evaluamos qué aprendimos al operar los equipos con sus protecciones. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que ningún trabajo vale una lesión y evaluamos qué aprendimos al operar los equipos con sus protecciones. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Redactamos la ficha de uso seguro de cada equipo auxiliar y la fijamos junto a la máquina que le corresponde. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Redactamos la ficha de uso seguro de cada equipo auxiliar y la fijamos junto a la máquina que le corresponde. (Producción)');

-- SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE
-- tema: Seguridad y salud ocupacional
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Recorremos el taller con una lista de verificación y señalamos los riesgos que encontramos, colocando la señalización que falta según el código de colores. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Recorremos el taller con una lista de verificación y señalamos los riesgos que encontramos, colocando la señalización que falta según el código de colores. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la norma ISO 45001, la indumentaria de seguridad y el significado del código de colores de la señalización industrial. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la norma ISO 45001, la indumentaria de seguridad y el significado del código de colores de la señalización industrial. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que la seguridad es un acuerdo del grupo y no una orden de afuera, y evaluamos qué aprendimos al identificar los riesgos del taller. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que la seguridad es un acuerdo del grupo y no una orden de afuera, y evaluamos qué aprendimos al identificar los riesgos del taller. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el mapa de riesgos del taller con su señalización y lo presentamos a la dirección de la unidad educativa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el mapa de riesgos del taller con su señalización y lo presentamos a la dirección de la unidad educativa. (Producción)');
-- tema: Primeros auxilios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Practicamos el reconocimiento de signos vitales y las maniobras de reanimación sobre un maniquí o entre compañeros, por turnos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Practicamos el reconocimiento de signos vitales y las maniobras de reanimación sobre un maniquí o entre compañeros, por turnos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos los principios básicos de los primeros auxilios, las normas de actuación y los tipos de riesgo propios del taller mecánico. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos los principios básicos de los primeros auxilios, las normas de actuación y los tipos de riesgo propios del taller mecánico. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el cuidado de la vida como el primer deber en el taller y evaluamos qué aprendimos al practicar las maniobras de reanimación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el cuidado de la vida como el primer deber en el taller y evaluamos qué aprendimos al practicar las maniobras de reanimación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Armamos el botiquín del taller con su lista de contenido y el directorio de emergencias de nuestra zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Armamos el botiquín del taller con su lista de contenido y el directorio de emergencias de nuestra zona. (Producción)');
-- tema: Derecho laboral
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Entrevistamos a un mecánico de un taller de nuestro barrio sobre sus condiciones de trabajo y las comparamos con lo que dice la ley. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Entrevistamos a un mecánico de un taller de nuestro barrio sobre sus condiciones de trabajo y las comparamos con lo que dice la ley. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la Ley General del Trabajo y las responsabilidades y derechos de trabajadores y empleadores en el rubro automotriz. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la Ley General del Trabajo y las responsabilidades y derechos de trabajadores y empleadores en el rubro automotriz. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el trabajo digno como un derecho de la comunidad y evaluamos qué aprendimos al comparar la práctica con la norma. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el trabajo digno como un derecho de la comunidad y evaluamos qué aprendimos al comparar la práctica con la norma. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Redactamos una cartilla de derechos y obligaciones del mecánico y la compartimos con los talleres visitados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Redactamos una cartilla de derechos y obligaciones del mecánico y la compartimos con los talleres visitados. (Producción)');
-- tema: Sistemas de gestión ambiental ISO 14001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Clasificamos los residuos que genera el taller —aceites, filtros, trapos, envases— en los recipientes que les corresponden. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Clasificamos los residuos que genera el taller —aceites, filtros, trapos, envases— en los recipientes que les corresponden. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la norma ISO 14001, el manejo de residuos sólidos y líquidos y el uso responsable del agua y la energía en el taller. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la norma ISO 14001, el manejo de residuos sólidos y líquidos y el uso responsable del agua y la energía en el taller. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que el aceite quemado que se tira al suelo llega al agua que bebe la comunidad, y evaluamos qué aprendimos al clasificar los residuos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que el aceite quemado que se tira al suelo llega al agua que bebe la comunidad, y evaluamos qué aprendimos al clasificar los residuos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Implementamos el punto de acopio de aceites y residuos del taller, con su registro de entrega a una empresa autorizada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Implementamos el punto de acopio de aceites y residuos del taller, con su registro de entrega a una empresa autorizada. (Producción)');

-- CHAPERÍA Y SOLDADURA I
-- tema: Soldadura eléctrica
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Preparamos las piezas y realizamos cordones de soldadura eléctrica en posición horizontal y vertical, con el equipo de protección completo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Preparamos las piezas y realizamos cordones de soldadura eléctrica en posición horizontal y vertical, con el equipo de protección completo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos los tipos de máquina de soldadura eléctrica, la clasificación de los electrodos y su revestimiento según el material a unir. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos los tipos de máquina de soldadura eléctrica, la clasificación de los electrodos y su revestimiento según el material a unir. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que el trabajo bien soldado sostiene la seguridad de quien después usa ese vehículo, y evaluamos qué aprendimos al ejecutar los cordones. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que el trabajo bien soldado sostiene la seguridad de quien después usa ese vehículo, y evaluamos qué aprendimos al ejecutar los cordones. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos una probeta con uniones en ángulo interior, exterior y a tope, con la ficha del electrodo y el amperaje usados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos una probeta con uniones en ángulo interior, exterior y a tope, con la ficha del electrodo y el amperaje usados. (Producción)');
-- tema: Soldadura oxiacetilénica
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Encendemos y regulamos el soplete oxiacetilénico reconociendo cada clase de llama, y fundimos una unión de prueba. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Encendemos y regulamos el soplete oxiacetilénico reconociendo cada clase de llama, y fundimos una unión de prueba. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la obtención del gas acetileno y del oxígeno, el concepto de fusión por llama autógena y las clases de llama. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la obtención del gas acetileno y del oxígeno, el concepto de fusión por llama autógena y las clases de llama. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el respeto por un equipo que puede causar daño grave y evaluamos qué aprendimos al regular la llama. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el respeto por un equipo que puede causar daño grave y evaluamos qué aprendimos al regular la llama. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos la ficha de procedimiento seguro del equipo oxiacetilénico y la colocamos junto a los botellones. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos la ficha de procedimiento seguro del equipo oxiacetilénico y la colocamos junto a los botellones. (Producción)');
-- tema: Válvulas, manómetros y accesorios de oxiacetileno
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Revisamos manómetros, llaves de paso y boquillas del equipo, y verificamos que no existan fugas antes de trabajar. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Revisamos manómetros, llaves de paso y boquillas del equipo, y verificamos que no existan fugas antes de trabajar. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos los manómetros de acetileno y oxígeno, los botellones y la clasificación de las boquillas según el trabajo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos los manómetros de acetileno y oxígeno, los botellones y la clasificación de las boquillas según el trabajo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que revisar antes de encender protege a todo el taller y evaluamos qué aprendimos al verificar las fugas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que revisar antes de encender protege a todo el taller y evaluamos qué aprendimos al verificar las fugas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos la lista de verificación previa al uso del equipo y la aplicamos en cada sesión de taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA I'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos la lista de verificación previa al uso del equipo y la aplicamos en cada sesión de taller. (Producción)');

-- DIBUJO TÉCNICO AUTOMOTRIZ
-- tema: Introducción al dibujo técnico
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Preparamos la hoja según normas DIN y trazamos construcciones geométricas con escuadra, compás y regla. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Preparamos la hoja según normas DIN y trazamos construcciones geométricas con escuadra, compás y regla. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos el concepto y las características del dibujo técnico, sus normas internacionales y los tamaños de hoja. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos el concepto y las características del dibujo técnico, sus normas internacionales y los tamaños de hoja. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el dibujo técnico como el idioma común entre quien diseña y quien repara, y evaluamos qué aprendimos al preparar la lámina. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el dibujo técnico como el idioma común entre quien diseña y quien repara, y evaluamos qué aprendimos al preparar la lámina. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Entregamos la primera lámina normalizada con su margen, su rótulo y sus construcciones geométricas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Entregamos la primera lámina normalizada con su margen, su rótulo y sus construcciones geométricas. (Producción)');
-- tema: Caligrafía normalizada
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Practicamos letras y números normalizados en estilo vertical e inclinado sobre las líneas de rotulación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Practicamos letras y números normalizados en estilo vertical e inclinado sobre las líneas de rotulación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la composición del rótulo y el uso de la letra normalizada en los planos de taller. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la composición del rótulo y el uso de la letra normalizada en los planos de taller. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que un plano que no se entiende no sirve a nadie, y evaluamos qué aprendimos al rotular. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que un plano que no se entiende no sirve a nadie, y evaluamos qué aprendimos al rotular. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el rótulo tipo del curso y lo aplicamos a todas nuestras láminas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el rótulo tipo del curso y lo aplicamos a todas nuestras láminas. (Producción)');
-- tema: Escalas de dibujo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Representamos una pieza del taller en escala natural, de ampliación y de reducción, midiéndola antes con el calibrador. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Representamos una pieza del taller en escala natural, de ampliación y de reducción, midiéndola antes con el calibrador. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos las clases de escala, su determinación y sus aplicaciones en el dibujo de piezas automotrices. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos las clases de escala, su determinación y sus aplicaciones en el dibujo de piezas automotrices. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la exactitud como una forma de respeto al trabajo del otro y evaluamos qué aprendimos al aplicar las escalas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la exactitud como una forma de respeto al trabajo del otro y evaluamos qué aprendimos al aplicar las escalas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Entregamos la lámina de una pieza real dibujada en tres escalas, con su factor indicado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Entregamos la lámina de una pieza real dibujada en tres escalas, con su factor indicado. (Producción)');
-- tema: Dimensionamiento y acotado
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Acotamos el dibujo de una pieza aplicando cotas en paralelo y en cadena, con sus diámetros y radios. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Acotamos el dibujo de una pieza aplicando cotas en paralelo y en cadena, con sus diámetros y radios. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos las clases de cota, las formas de acotado y los signos y símbolos normalizados. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos las clases de cota, las formas de acotado y los signos y símbolos normalizados. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que una cota mal puesta hace inservible una pieza cara, y evaluamos qué aprendimos al acotar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que una cota mal puesta hace inservible una pieza cara, y evaluamos qué aprendimos al acotar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Entregamos el plano acotado de una pieza del taller, listo para que otro pueda fabricarla. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Entregamos el plano acotado de una pieza del taller, listo para que otro pueda fabricarla. (Producción)');
-- tema: Proyección diédrica y ortogonal
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Dibujamos las vistas de una pieza automotriz en norma europea y en norma americana, a partir del objeto real. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Dibujamos las vistas de una pieza automotriz en norma europea y en norma americana, a partir del objeto real. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la teoría de la proyección, los cuadrantes, los giros y abatimientos, y las reglas de proyección. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la teoría de la proyección, los cuadrantes, los giros y abatimientos, y las reglas de proyección. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el trabajo paciente que exige representar bien un cuerpo, y evaluamos qué aprendimos al obtener las vistas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el trabajo paciente que exige representar bien un cuerpo, y evaluamos qué aprendimos al obtener las vistas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Entregamos la lámina con las tres vistas de una pieza del taller y su representación tridimensional. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='DIBUJO TÉCNICO AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Entregamos la lámina con las tres vistas de una pieza del taller y su representación tridimensional. (Producción)');

-- METROLOGÍA AUTOMOTRIZ I
-- tema: Fundamentos de mecánica de banco
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Sujetamos piezas en el tornillo de banco y realizamos trabajos de ajuste manual respetando las normas de seguridad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Sujetamos piezas en el tornillo de banco y realizamos trabajos de ajuste manual respetando las normas de seguridad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos las áreas del taller de ajuste, las herramientas manuales y las propiedades de los materiales que se trabajan. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos las áreas del taller de ajuste, las herramientas manuales y las propiedades de los materiales que se trabajan. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el orden del puesto de trabajo como parte del oficio y evaluamos qué aprendimos al trabajar en el banco. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el orden del puesto de trabajo como parte del oficio y evaluamos qué aprendimos al trabajar en el banco. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos una pieza ajustada a mano con su ficha de proceso y el tiempo empleado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos una pieza ajustada a mano con su ficha de proceso y el tiempo empleado. (Producción)');
-- tema: Fundamentos de la metrología
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Medimos una misma pieza varias veces y comparamos los resultados del grupo para reconocer el error de medición. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Medimos una misma pieza varias veces y comparamos los resultados del grupo para reconocer el error de medición. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos los conceptos de medida, medición y técnica de medir, y la clasificación de la metrología. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos los conceptos de medida, medición y técnica de medir, y la clasificación de la metrología. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la honestidad al informar una medida, aunque no sea la esperada, y evaluamos qué aprendimos al comparar resultados. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la honestidad al informar una medida, aunque no sea la esperada, y evaluamos qué aprendimos al comparar resultados. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos la tabla de mediciones del grupo con su promedio y su dispersión. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos la tabla de mediciones del grupo con su promedio y su dispersión. (Producción)');
-- tema: Sistemas y unidades de medida
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Convertimos medidas de pulgadas a milímetros sobre piezas reales del taller y verificamos con el instrumento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Convertimos medidas de pulgadas a milímetros sobre piezas reales del taller y verificamos con el instrumento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos el Sistema Internacional, el Sistema Inglés y las tablas de equivalencia que se usan en el taller. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos el Sistema Internacional, el Sistema Inglés y las tablas de equivalencia que se usan en el taller. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que confundir sistemas arruina una reparación, y evaluamos qué aprendimos al convertir medidas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que confundir sistemas arruina una reparación, y evaluamos qué aprendimos al convertir medidas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos la tabla de conversiones de uso frecuente del taller y la fijamos junto al banco de trabajo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos la tabla de conversiones de uso frecuente del taller y la fijamos junto al banco de trabajo. (Producción)');
-- tema: Instrumentos de medición
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Medimos diámetros, espesores y holguras con calibrador, micrómetro, reloj comparador y calibrador de láminas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Medimos diámetros, espesores y holguras con calibrador, micrómetro, reloj comparador y calibrador de láminas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la precisión y la exactitud de cada instrumento, y en qué trabajo del taller corresponde usar cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la precisión y la exactitud de cada instrumento, y en qué trabajo del taller corresponde usar cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el cuidado de instrumentos que son de todos y evaluamos qué aprendimos al medir con cada uno. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el cuidado de instrumentos que son de todos y evaluamos qué aprendimos al medir con cada uno. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos la ficha de mediciones de un conjunto mecánico, comparándolas con el manual del fabricante. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos la ficha de mediciones de un conjunto mecánico, comparándolas con el manual del fabricante. (Producción)');
-- tema: Calibrador vernier (pie de rey)
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Realizamos mediciones de exterior, interior y profundidad con el calibrador vernier en los dos sistemas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Realizamos mediciones de exterior, interior y profundidad con el calibrador vernier en los dos sistemas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la nomenclatura del calibrador, sus tipos y sus clases de precisión en el sistema inglés e internacional. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la nomenclatura del calibrador, sus tipos y sus clases de precisión en el sistema inglés e internacional. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la constancia que exige medir bien y evaluamos qué aprendimos al usar el vernier. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la constancia que exige medir bien y evaluamos qué aprendimos al usar el vernier. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la hoja de ejercicios de medición resuelta y verificada por un compañero. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la hoja de ejercicios de medición resuelta y verificada por un compañero. (Producción)');

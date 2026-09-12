-- Mecánica Automotriz · Paso 2 · momentos atados a su módulo (5° y 6° año)
-- Receta: docs/RUTA-CARRERA-BTH.md · continúa 2026-09-12-momentos-por-modulo-mecanica-4to.sql
--
-- Mismo criterio que 4°: cuatro momentos por TEMA de primer nivel, agrupados por
-- tema y en el mismo orden en los cuatro tipos, para que cada semana reciba los
-- cuatro momentos del mismo tema (arr[idx % N] con el mismo idx).
--
-- TRANSMISIONES I entra aquí con sus tres temas: su desglose se recuperó en
-- 2026-09-12-mecanica-automotriz-desglose-y-limpieza.sql, donde estaba en NULL.

-- METROLOGÍA AUTOMOTRIZ II
-- tema: El micrómetro
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Medimos espesores y diámetros de piezas del motor con el micrómetro, repitiendo cada medida tres veces para comprobar la constancia. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Medimos espesores y diámetros de piezas del motor con el micrómetro, repitiendo cada medida tres veces para comprobar la constancia. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la nomenclatura del micrómetro, su clasificación y las normas de uso y mantenimiento que alargan su vida. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la nomenclatura del micrómetro, su clasificación y las normas de uso y mantenimiento que alargan su vida. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que un instrumento mal guardado engaña a quien lo usa después, y evaluamos qué aprendimos al medir con el micrómetro. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que un instrumento mal guardado engaña a quien lo usa después, y evaluamos qué aprendimos al medir con el micrómetro. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la hoja de mediciones de un juego de piezas con su rango de tolerancia según el manual. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la hoja de mediciones de un juego de piezas con su rango de tolerancia según el manual. (Producción)');
-- tema: Instrumentos con indicadores de carátula
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Verificamos la ovalización de un cilindro con el alexómetro y el descentrado de un eje con el reloj comparador. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Verificamos la ovalización de un cilindro con el alexómetro y el descentrado de un eje con el reloj comparador. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos el reloj comparador, el alexómetro y los manómetros de presión: qué mide cada uno y con qué precisión. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos el reloj comparador, el alexómetro y los manómetros de presión: qué mide cada uno y con qué precisión. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la paciencia que pide una medición fina y evaluamos qué aprendimos al verificar la ovalización. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la paciencia que pide una medición fina y evaluamos qué aprendimos al verificar la ovalización. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el informe de verificación de un cilindro, indicando si está dentro de tolerancia o necesita rectificado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='METROLOGÍA AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el informe de verificación de un cilindro, indicando si está dentro de tolerancia o necesita rectificado. (Producción)');

-- MOTORES A GASOLINA II
-- tema: El motor y sus componentes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Desarmamos un motor didáctico e identificamos sus elementos fijos y móviles, ordenándolos por conjunto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'a39e6912-78d1-4df7-946b-f0419184f513'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Desarmamos un motor didáctico e identificamos sus elementos fijos y móviles, ordenándolos por conjunto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la clasificación de los motores y los principios de funcionamiento de los cuatro tiempos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'a39e6912-78d1-4df7-946b-f0419184f513'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la clasificación de los motores y los principios de funcionamiento de los cuatro tiempos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el trabajo ordenado al desarmar, porque de él depende que el motor vuelva a armarse, y evaluamos qué aprendimos al identificar sus elementos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'a39e6912-78d1-4df7-946b-f0419184f513'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el trabajo ordenado al desarmar, porque de él depende que el motor vuelva a armarse, y evaluamos qué aprendimos al identificar sus elementos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el despiece rotulado del motor con la función de cada elemento fijo y móvil. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'a39e6912-78d1-4df7-946b-f0419184f513'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el despiece rotulado del motor con la función de cada elemento fijo y móvil. (Producción)');
-- tema: Sistema de distribución
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Verificamos la sincronización de la distribución en un motor del taller y comprobamos el juego de válvulas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Verificamos la sincronización de la distribución en un motor del taller y comprobamos el juego de válvulas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la función y los componentes del sistema de distribución y los tipos que se usan en los vehículos del parque nacional. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la función y los componentes del sistema de distribución y los tipos que se usan en los vehículos del parque nacional. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la precisión como un cuidado hacia quien conducirá ese vehículo, y evaluamos qué aprendimos al sincronizar la distribución. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la precisión como un cuidado hacia quien conducirá ese vehículo, y evaluamos qué aprendimos al sincronizar la distribución. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la ficha de sincronización con las marcas de referencia y el juego de válvulas medido. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la ficha de sincronización con las marcas de referencia y el juego de válvulas medido. (Producción)');
-- tema: Sistema de lubricación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Cambiamos el aceite y el filtro de un motor, midiendo la cantidad y disponiendo el aceite usado en su recipiente. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Cambiamos el aceite y el filtro de un motor, midiendo la cantidad y disponiendo el aceite usado en su recipiente. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la función del sistema de lubricación, los tipos de lubricación y la clasificación de los lubricantes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la función del sistema de lubricación, los tipos de lubricación y la clasificación de los lubricantes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que el aceite usado que se derrama contamina el agua de la comunidad, y evaluamos qué aprendimos al hacer el cambio. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que el aceite usado que se derrama contamina el agua de la comunidad, y evaluamos qué aprendimos al hacer el cambio. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos la cartilla de mantenimiento de lubricación con los intervalos que recomienda el fabricante. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos la cartilla de mantenimiento de lubricación con los intervalos que recomienda el fabricante. (Producción)');
-- tema: Sistema de refrigeración del motor
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comprobamos el termostato, el radiador y las mangueras de un motor, buscando fugas y midiendo la temperatura de trabajo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comprobamos el termostato, el radiador y las mangueras de un motor, buscando fugas y midiendo la temperatura de trabajo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la función y los componentes del sistema de refrigeración y los tipos que existen. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la función y los componentes del sistema de refrigeración y los tipos que existen. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el diagnóstico honesto: informar la falla real y no la más fácil de cobrar, y evaluamos qué aprendimos al comprobar el sistema. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el diagnóstico honesto: informar la falla real y no la más fácil de cobrar, y evaluamos qué aprendimos al comprobar el sistema. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos el informe de diagnóstico del sistema de refrigeración con las fallas detectadas y su solución. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos el informe de diagnóstico del sistema de refrigeración con las fallas detectadas y su solución. (Producción)');
-- tema: Sistema de alimentación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Desmontamos y limpiamos los elementos del sistema de alimentación, revisando filtros y conductos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Desmontamos y limpiamos los elementos del sistema de alimentación, revisando filtros y conductos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la función y los componentes del sistema de alimentación y sus tipos según el motor. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la función y los componentes del sistema de alimentación y sus tipos según el motor. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el orden al manipular combustible por el riesgo que implica, y evaluamos qué aprendimos al limpiar el sistema. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el orden al manipular combustible por el riesgo que implica, y evaluamos qué aprendimos al limpiar el sistema. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos la guía de detección de fallas del sistema de alimentación con sus causas más frecuentes. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos la guía de detección de fallas del sistema de alimentación con sus causas más frecuentes. (Producción)');
-- tema: Sistema de encendido
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comprobamos bujías, bobina y cables de un motor con el multímetro, y medimos la chispa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comprobamos bujías, bobina y cables de un motor con el multímetro, y medimos la chispa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la función, los componentes y la clasificación de los sistemas de encendido. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la función, los componentes y la clasificación de los sistemas de encendido. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el trabajo metódico frente al ensayo y error, y evaluamos qué aprendimos al comprobar el encendido. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el trabajo metódico frente al ensayo y error, y evaluamos qué aprendimos al comprobar el encendido. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos el informe de diagnóstico del encendido con las mediciones y el estado de cada bujía. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos el informe de diagnóstico del encendido con las mediciones y el estado de cada bujía. (Producción)');

-- ELECTRICIDAD AUTOMOTRIZ I
-- tema: Fundamentos de electricidad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Realizamos empalmes y uniones soldadas de cables, eligiendo la sección según la intensidad que van a llevar. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Realizamos empalmes y uniones soldadas de cables, eligiendo la sección según la intensidad que van a llevar. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la corriente eléctrica, los conductores, aislantes y semiconductores, y la tabla de secciones de cable. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la corriente eléctrica, los conductores, aislantes y semiconductores, y la tabla de secciones de cable. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que un empalme mal hecho puede incendiar un vehículo, y evaluamos qué aprendimos al soldar los cables. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que un empalme mal hecho puede incendiar un vehículo, y evaluamos qué aprendimos al soldar los cables. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos un tablero de empalmes con los tipos de unión y la sección de cable que corresponde a cada consumo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos un tablero de empalmes con los tipos de unión y la sección de cable que corresponde a cada consumo. (Producción)');
-- tema: Magnitudes eléctricas e instrumentos de medición
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Medimos voltaje, amperaje y resistencia en circuitos del vehículo con el multímetro analógico y el digital. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Medimos voltaje, amperaje y resistencia en circuitos del vehículo con el multímetro analógico y el digital. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la Ley de Ohm y la ley de potencia eléctrica aplicadas a los circuitos del automóvil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la Ley de Ohm y la ley de potencia eléctrica aplicadas a los circuitos del automóvil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la exactitud al informar una medición eléctrica y evaluamos qué aprendimos al usar el multímetro. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la exactitud al informar una medición eléctrica y evaluamos qué aprendimos al usar el multímetro. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la tabla de mediciones del circuito con los valores obtenidos y los esperados según el manual. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la tabla de mediciones del circuito con los valores obtenidos y los esperados según el manual. (Producción)');
-- tema: Sistemas de arranque
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Desmontamos y comprobamos un motor de arranque, revisando su circuito y sus conexiones. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Desmontamos y comprobamos un motor de arranque, revisando su circuito y sus conexiones. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la función y los componentes del sistema de arranque y los tipos de motor de arranque. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la función y los componentes del sistema de arranque y los tipos de motor de arranque. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el cuidado al manipular la batería por el riesgo eléctrico y químico, y evaluamos qué aprendimos al comprobar el arranque. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el cuidado al manipular la batería por el riesgo eléctrico y químico, y evaluamos qué aprendimos al comprobar el arranque. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el esquema del circuito de arranque del vehículo con su diagnóstico de fallas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el esquema del circuito de arranque del vehículo con su diagnóstico de fallas. (Producción)');
-- tema: Sistemas de carga
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comprobamos el alternador y el regulador midiendo la tensión de carga con el motor en marcha. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comprobamos el alternador y el regulador midiendo la tensión de carga con el motor en marcha. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la función, los componentes y los tipos de sistema de carga del automóvil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la función, los componentes y los tipos de sistema de carga del automóvil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el trabajo en equipo cuando una comprobación exige dos personas, y evaluamos qué aprendimos al medir la carga. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el trabajo en equipo cuando una comprobación exige dos personas, y evaluamos qué aprendimos al medir la carga. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos el informe del sistema de carga con la tensión medida en vacío y con consumo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos el informe del sistema de carga con la tensión medida en vacío y con consumo. (Producción)');
-- tema: Sistemas de encendido
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Verificamos los componentes del sistema de encendido y su circuito, siguiendo el esquema del fabricante. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Verificamos los componentes del sistema de encendido y su circuito, siguiendo el esquema del fabricante. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la función y los componentes del sistema de encendido desde la parte eléctrica. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la función y los componentes del sistema de encendido desde la parte eléctrica. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la constancia al seguir un esquema completo en vez de adivinar, y evaluamos qué aprendimos al verificar el circuito. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la constancia al seguir un esquema completo en vez de adivinar, y evaluamos qué aprendimos al verificar el circuito. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el diagrama del sistema de encendido con los puntos de comprobación señalados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el diagrama del sistema de encendido con los puntos de comprobación señalados. (Producción)');

-- MATEMÁTICA AUTOMOTRIZ
-- tema: Aritmética y geometría
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Resolvemos problemas de regla de tres y cálculo de áreas y volúmenes con datos tomados de piezas del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Resolvemos problemas de regla de tres y cálculo de áreas y volúmenes con datos tomados de piezas del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la regla de tres simple y compuesta y el cálculo de área y volumen aplicados a la mecánica. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la regla de tres simple y compuesta y el cálculo de área y volumen aplicados a la mecánica. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que el cálculo evita el desperdicio de material, y evaluamos qué aprendimos al resolver los problemas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que el cálculo evita el desperdicio de material, y evaluamos qué aprendimos al resolver los problemas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el cuadernillo de problemas resueltos con datos reales del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el cuadernillo de problemas resueltos con datos reales del taller. (Producción)');
-- tema: Cálculos en el motor
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Calculamos la cilindrada y la relación de compresión de un motor del taller a partir de sus medidas reales. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Calculamos la cilindrada y la relación de compresión de un motor del taller a partir de sus medidas reales. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos el cálculo de la cilindrada, de la cámara de compresión y del par motor. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos el cálculo de la cilindrada, de la cámara de compresión y del par motor. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la exactitud del dato que se entrega al cliente, y evaluamos qué aprendimos al calcular la cilindrada. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la exactitud del dato que se entrega al cliente, y evaluamos qué aprendimos al calcular la cilindrada. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la ficha técnica calculada de un motor y la comparamos con la del fabricante. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la ficha técnica calculada de un motor y la comparamos con la del fabricante. (Producción)');
-- tema: Consumo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Calculamos el consumo de combustible de un vehículo de la comunidad con los datos de recorrido y carga. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Calculamos el consumo de combustible de un vehículo de la comunidad con los datos de recorrido y carga. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos el consumo de combustible y el poder calorífico de los combustibles que se venden en el país. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos el consumo de combustible y el poder calorífico de los combustibles que se venden en el país. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el ahorro de combustible como cuidado del bolsillo de la familia y del aire que respiramos, y evaluamos qué aprendimos al calcular el consumo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el ahorro de combustible como cuidado del bolsillo de la familia y del aire que respiramos, y evaluamos qué aprendimos al calcular el consumo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el informe de consumo del vehículo con recomendaciones para reducirlo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el informe de consumo del vehículo con recomendaciones para reducirlo. (Producción)');
-- tema: Cálculo de longitudes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Medimos y calculamos longitudes extendidas y longitudes de muelles de piezas reales del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Medimos y calculamos longitudes extendidas y longitudes de muelles de piezas reales del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos el Sistema Internacional de unidades, las escalas y la división de longitudes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos el Sistema Internacional de unidades, las escalas y la división de longitudes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la prolijidad en el cálculo previo al corte, y evaluamos qué aprendimos al calcular las longitudes. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la prolijidad en el cálculo previo al corte, y evaluamos qué aprendimos al calcular las longitudes. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la hoja de cálculo de longitudes con la comprobación hecha sobre la pieza. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MATEMÁTICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la hoja de cálculo de longitudes con la comprobación hecha sobre la pieza. (Producción)');

-- FISICOQUÍMICA AUTOMOTRIZ
-- tema: Introducción a la mecánica de fluidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comprobamos el funcionamiento de la prensa hidráulica del taller y medimos la presión que alcanza. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comprobamos el funcionamiento de la prensa hidráulica del taller y medimos la presión que alcanza. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la hidrostática, la densidad, la presión y el principio de Arquímedes aplicados al taller. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la hidrostática, la densidad, la presión y el principio de Arquímedes aplicados al taller. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el respeto por las presiones con que se trabaja en el taller, y evaluamos qué aprendimos al comprobar la prensa. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el respeto por las presiones con que se trabaja en el taller, y evaluamos qué aprendimos al comprobar la prensa. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el informe del ensayo con la prensa hidráulica y sus aplicaciones en el automóvil. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el informe del ensayo con la prensa hidráulica y sus aplicaciones en el automóvil. (Producción)');
-- tema: Calorimetría
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Medimos la temperatura del refrigerante en distintos puntos del motor y registramos su variación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Medimos la temperatura del refrigerante en distintos puntos del motor y registramos su variación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos el calor específico, el principio fundamental de la calorimetría y sus aplicaciones en mecánica automotriz. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos el calor específico, el principio fundamental de la calorimetría y sus aplicaciones en mecánica automotriz. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el rigor al registrar datos que después sustentan un diagnóstico, y evaluamos qué aprendimos al medir la temperatura. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el rigor al registrar datos que después sustentan un diagnóstico, y evaluamos qué aprendimos al medir la temperatura. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la tabla de temperaturas del motor con su interpretación técnica. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la tabla de temperaturas del motor con su interpretación técnica. (Producción)');
-- tema: Termometría
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comprobamos la dilatación de piezas metálicas calentadas y medimos el cambio con el calibrador. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comprobamos la dilatación de piezas metálicas calentadas y medimos el cambio con el calibrador. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos las escalas de temperatura, la dilatación de los cuerpos y sus aplicaciones en mecánica automotriz. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos las escalas de temperatura, la dilatación de los cuerpos y sus aplicaciones en mecánica automotriz. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la prudencia al trabajar con piezas calientes, y evaluamos qué aprendimos al medir la dilatación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la prudencia al trabajar con piezas calientes, y evaluamos qué aprendimos al medir la dilatación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el informe de dilatación con las medidas en frío y en caliente de cada pieza. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el informe de dilatación con las medidas en frío y en caliente de cada pieza. (Producción)');
-- tema: Química del petróleo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comparamos muestras de combustibles y lubricantes que se venden en nuestra zona, observando color, olor y viscosidad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comparamos muestras de combustibles y lubricantes que se venden en nuestra zona, observando color, olor y viscosidad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos el petróleo y sus propiedades, su destilación y sus aplicaciones en la industria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos el petróleo y sus propiedades, su destilación y sus aplicaciones en la industria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el petróleo como recurso del país que se agota, y evaluamos qué aprendimos al comparar las muestras. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el petróleo como recurso del país que se agota, y evaluamos qué aprendimos al comparar las muestras. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el cuadro de derivados del petróleo con el uso automotriz de cada uno. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el cuadro de derivados del petróleo con el uso automotriz de cada uno. (Producción)');
-- tema: Plásticos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Identificamos las piezas plásticas de un vehículo y clasificamos sus materiales por tipo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Identificamos las piezas plásticas de un vehículo y clasificamos sus materiales por tipo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la clasificación de los plásticos, los termoplásticos y los termofraguantes usados en el automóvil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la clasificación de los plásticos, los termoplásticos y los termofraguantes usados en el automóvil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que el plástico que se desecha permanece en el suelo por generaciones, y evaluamos qué aprendimos al clasificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que el plástico que se desecha permanece en el suelo por generaciones, y evaluamos qué aprendimos al clasificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos el muestrario de plásticos automotrices con su tipo y su posibilidad de reciclaje. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='FISICOQUÍMICA AUTOMOTRIZ'),
       array['df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos el muestrario de plásticos automotrices con su tipo y su posibilidad de reciclaje. (Producción)');

-- MOTORES A GASOLINA III
-- tema: Desgaste y averías del motor
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Medimos la compresión de cada cilindro de un motor y registramos el consumo de aceite para diagnosticar su desgaste. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Medimos la compresión de cada cilindro de un motor y registramos el consumo de aceite para diagnosticar su desgaste. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos las características de los motores gastados y la interpretación de la medición de compresión. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos las características de los motores gastados y la interpretación de la medición de compresión. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el diagnóstico honesto que no inventa averías, y evaluamos qué aprendimos al medir la compresión. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el diagnóstico honesto que no inventa averías, y evaluamos qué aprendimos al medir la compresión. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos el informe de diagnóstico del motor con la compresión de cada cilindro y su conclusión. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'be8f5760-1125-4602-b9bf-89ed51009623'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos el informe de diagnóstico del motor con la compresión de cada cilindro y su conclusión. (Producción)');
-- tema: Verificación de culatas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Verificamos la planitud de la culata y el estado de válvulas, asientos y guías, midiendo sus tolerancias. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Verificamos la planitud de la culata y el estado de válvulas, asientos y guías, midiendo sus tolerancias. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos las tolerancias de la culata y el procedimiento de verificación y reparación de válvulas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos las tolerancias de la culata y el procedimiento de verificación y reparación de válvulas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la exigencia de trabajar dentro de tolerancia aunque lleve más tiempo, y evaluamos qué aprendimos al verificar la culata. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la exigencia de trabajar dentro de tolerancia aunque lleve más tiempo, y evaluamos qué aprendimos al verificar la culata. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos la ficha de verificación de la culata con sus medidas y la decisión técnica tomada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos la ficha de verificación de la culata con sus medidas y la decisión técnica tomada. (Producción)');
-- tema: Reemplazo y armado de piezas del motor
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Armamos el motor montando sus piezas fijas y móviles con el torque indicado y sincronizamos la distribución. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Armamos el motor montando sus piezas fijas y móviles con el torque indicado y sincronizamos la distribución. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos el ensamblado y los torques, la sincronización de la distribución y el chequeo de válvulas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos el ensamblado y los torques, la sincronización de la distribución y el chequeo de válvulas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la responsabilidad de entregar un motor que otro va a conducir, y evaluamos qué aprendimos al armarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la responsabilidad de entregar un motor que otro va a conducir, y evaluamos qué aprendimos al armarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Entregamos el motor armado y afinado con su ficha de torques y su prueba de funcionamiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='MOTORES A GASOLINA III'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Entregamos el motor armado y afinado con su ficha de torques y su prueba de funcionamiento. (Producción)');

-- TRANSMISIONES I
-- tema: Sistema de dirección
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Revisamos el sistema de dirección de un vehículo comprobando juegos, rótulas y alineación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Revisamos el sistema de dirección de un vehículo comprobando juegos, rótulas y alineación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos los tipos de dirección y las tareas de mantenimiento que corresponden a cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos los tipos de dirección y las tareas de mantenimiento que corresponden a cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que la dirección es lo que sostiene la vida de quien va en el vehículo, y evaluamos qué aprendimos al revisarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que la dirección es lo que sostiene la vida de quien va en el vehículo, y evaluamos qué aprendimos al revisarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la ficha de mantenimiento del sistema de dirección con los juegos medidos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la ficha de mantenimiento del sistema de dirección con los juegos medidos. (Producción)');
-- tema: Sistema de frenos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Desmontamos, medimos y reponemos pastillas y zapatas de freno, y purgamos el circuito hidráulico. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Desmontamos, medimos y reponemos pastillas y zapatas de freno, y purgamos el circuito hidráulico. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos los tipos de freno y su mantenimiento, con las medidas mínimas que admite el fabricante. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos los tipos de freno y su mantenimiento, con las medidas mínimas que admite el fabricante. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que un freno mal reparado mata, y evaluamos qué aprendimos al realizar el mantenimiento. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que un freno mal reparado mata, y evaluamos qué aprendimos al realizar el mantenimiento. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Entregamos el vehículo con su informe de frenos, indicando el espesor medido y el repuesto colocado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'22b9e3c7-f28c-4f97-b0ed-f9eb352fffd6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Entregamos el vehículo con su informe de frenos, indicando el espesor medido y el repuesto colocado. (Producción)');
-- tema: Sistema de suspensión
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comprobamos amortiguadores, muelles y bujes de un vehículo, observando su comportamiento en la prueba de rebote. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comprobamos amortiguadores, muelles y bujes de un vehículo, observando su comportamiento en la prueba de rebote. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos los tipos de suspensión y el mantenimiento que necesita cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos los tipos de suspensión y el mantenimiento que necesita cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el cuidado de los caminos y vehículos de nuestra comunidad, y evaluamos qué aprendimos al comprobar la suspensión. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el cuidado de los caminos y vehículos de nuestra comunidad, y evaluamos qué aprendimos al comprobar la suspensión. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el informe del estado de la suspensión con la recomendación de cambio o conservación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='TRANSMISIONES I'),
       array['a39e6912-78d1-4df7-946b-f0419184f513'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el informe del estado de la suspensión con la recomendación de cambio o conservación. (Producción)');

-- CHAPERÍA Y SOLDADURA II
-- tema: Abrasivos y herramientas de acabado
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Preparamos una superficie aplicando masilla y lijando con herramienta manual y eléctrica hasta dejarla lista. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA II'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Preparamos una superficie aplicando masilla y lijando con herramienta manual y eléctrica hasta dejarla lista. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos los tipos de masilla y fibra y los elementos contaminantes que desprenden al trabajarlas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA II'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos los tipos de masilla y fibra y los elementos contaminantes que desprenden al trabajarlas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el uso del respirador y la captación del polvo como cuidado de la propia salud, y evaluamos qué aprendimos al preparar la superficie. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA II'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el uso del respirador y la captación del polvo como cuidado de la propia salud, y evaluamos qué aprendimos al preparar la superficie. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la pieza preparada con su ficha de proceso y los materiales empleados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA II'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'df9d865d-2562-47f9-bb4c-3d24751c23d0'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la pieza preparada con su ficha de proceso y los materiales empleados. (Producción)');
-- tema: Pintado y ajuste de acabado final
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Pintamos una pieza con pistola, regulando la presión y practicando el movimiento de pasada, y damos el acabado con pulimento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA II'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Pintamos una pieza con pistola, regulando la presión y practicando el movimiento de pasada, y damos el acabado con pulimento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos los tipos de pintura, la preparación de la carrocería y las condiciones que exige el pintado. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA II'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos los tipos de pintura, la preparación de la carrocería y las condiciones que exige el pintado. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el trabajo bien terminado como la firma del taller, y evaluamos qué aprendimos al pintar la pieza. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA II'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el trabajo bien terminado como la firma del taller, y evaluamos qué aprendimos al pintar la pieza. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Entregamos la pieza pintada y pulida con la ficha del tipo de pintura y las condiciones de aplicación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='CHAPERÍA Y SOLDADURA II'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Entregamos la pieza pintada y pulida con la ficha del tipo de pintura y las condiciones de aplicación. (Producción)');

-- ELECTRICIDAD AUTOMOTRIZ II
-- tema: Teoría básica de circuitos eléctricos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Armamos circuitos en serie y en paralelo sobre el tablero didáctico y medimos la caída de tensión en cada punto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Armamos circuitos en serie y en paralelo sobre el tablero didáctico y medimos la caída de tensión en cada punto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos los circuitos eléctricos automotrices, las cargas y consumidores y la caída de tensión. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos los circuitos eléctricos automotrices, las cargas y consumidores y la caída de tensión. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el método ordenado para encontrar una falla eléctrica, y evaluamos qué aprendimos al medir la caída de tensión. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el método ordenado para encontrar una falla eléctrica, y evaluamos qué aprendimos al medir la caída de tensión. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el tablero de circuitos del curso con sus mediciones rotuladas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'531cccfd-5c91-49e5-844f-b884a9d92ebf'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el tablero de circuitos del curso con sus mediciones rotuladas. (Producción)');
-- tema: Sistema de alumbrado y accesorios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comprobamos y reparamos el circuito de alumbrado de un vehículo, revisando fusibles, relés y conexiones. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comprobamos y reparamos el circuito de alumbrado de un vehículo, revisando fusibles, relés y conexiones. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos la función y los componentes del sistema de alumbrado y sus circuitos con accesorios. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos la función y los componentes del sistema de alumbrado y sus circuitos con accesorios. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que las luces en orden protegen a todos los que van por el camino, y evaluamos qué aprendimos al reparar el circuito. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que las luces en orden protegen a todos los que van por el camino, y evaluamos qué aprendimos al reparar el circuito. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos el vehículo con su alumbrado comprobado y el esquema del circuito reparado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos el vehículo con su alumbrado comprobado y el esquema del circuito reparado. (Producción)');
-- tema: Escáner para detectar fallas del automóvil
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Conectamos el escáner a un vehículo, leemos sus códigos de falla y los interpretamos con el manual. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Conectamos el escáner a un vehículo, leemos sus códigos de falla y los interpretamos con el manual. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la función del escáner, su manejo correcto y las precauciones que exige su uso. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la función del escáner, su manejo correcto y las precauciones que exige su uso. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos que el escáner orienta pero no reemplaza el criterio del mecánico, y evaluamos qué aprendimos al leer los códigos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos que el escáner orienta pero no reemplaza el criterio del mecánico, y evaluamos qué aprendimos al leer los códigos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el informe de diagnóstico con los códigos leídos y la verificación hecha sobre el vehículo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='ELECTRICIDAD AUTOMOTRIZ II'),
       array['e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el informe de diagnóstico con los códigos leídos y la verificación hecha sobre el vehículo. (Producción)');

-- INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR
-- tema: Evolución de la inyección a gasolina
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comparamos un motor a carburador y uno a inyección del taller, observando sus diferencias componente por componente. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comparamos un motor a carburador y uno a inyección del taller, observando sus diferencias componente por componente. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos las ventajas de la inyección a gasolina, su clasificación y los cuidados que exige el sistema. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos las ventajas de la inyección a gasolina, su clasificación y los cuidados que exige el sistema. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la actualización permanente que pide este oficio, y evaluamos qué aprendimos al comparar los dos motores. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la actualización permanente que pide este oficio, y evaluamos qué aprendimos al comparar los dos motores. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el cuadro comparativo entre carburador e inyección con sus ventajas y cuidados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el cuadro comparativo entre carburador e inyección con sus ventajas y cuidados. (Producción)');
-- tema: Sistema de alimentación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comprobamos la bomba, los filtros y el regulador de presión de un sistema de inyección, midiendo la presión de trabajo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comprobamos la bomba, los filtros y el regulador de presión de un sistema de inyección, midiendo la presión de trabajo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos el depósito, las bombas, los filtros, el inyector de arranque en frío y el regulador de presión. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos el depósito, las bombas, los filtros, el inyector de arranque en frío y el regulador de presión. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la prudencia al trabajar con combustible a presión, y evaluamos qué aprendimos al medir la presión del sistema. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la prudencia al trabajar con combustible a presión, y evaluamos qué aprendimos al medir la presión del sistema. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la ficha de comprobación del sistema de alimentación con las presiones medidas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la ficha de comprobación del sistema de alimentación con las presiones medidas. (Producción)');
-- tema: Sistema de control electrónico
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Medimos las señales de sensores y actuadores con el multímetro y el escáner, siguiendo el esquema del fabricante. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Medimos las señales de sensores y actuadores con el multímetro y el escáner, siguiendo el esquema del fabricante. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la unidad de control electrónico, los sensores, los actuadores y el diagnóstico del sistema. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la unidad de control electrónico, los sensores, los actuadores y el diagnóstico del sistema. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el cuidado al intervenir componentes electrónicos costosos, y evaluamos qué aprendimos al medir las señales. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el cuidado al intervenir componentes electrónicos costosos, y evaluamos qué aprendimos al medir las señales. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el informe de diagnóstico electrónico con los valores de cada sensor y su rango correcto. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['3980ec38-a63e-48ea-a3fd-a55e661e842f'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el informe de diagnóstico electrónico con los valores de cada sensor y su rango correcto. (Producción)');
-- tema: Sistema de alimentación de gas natural vehicular
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Reconocemos los componentes de un equipo de GNV instalado y verificamos su estado y sus fechas de prueba. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Reconocemos los componentes de un equipo de GNV instalado y verificamos su estado y sus fechas de prueba. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos el gas natural como combustible, el funcionamiento del sistema y los componentes del equipo de GNV. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos el gas natural como combustible, el funcionamiento del sistema y los componentes del equipo de GNV. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el GNV como recurso del país y las revisiones obligatorias que protegen a la familia que viaja, y evaluamos qué aprendimos al verificar el equipo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el GNV como recurso del país y las revisiones obligatorias que protegen a la familia que viaja, y evaluamos qué aprendimos al verificar el equipo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos la ficha de verificación del equipo de GNV con el estado de cada componente. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR'),
       array['5bcfe05b-213f-4376-a05f-18a7e1d73717'::uuid,'e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos la ficha de verificación del equipo de GNV con el estado de cada componente. (Producción)');

-- INTRODUCCIÓN A MOTORES A DIESEL I
-- tema: Principio de trabajo de los motores diésel
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Identificamos los componentes de un motor diésel del taller y los comparamos con los de uno a gasolina. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Identificamos los componentes de un motor diésel del taller y los comparamos con los de uno a gasolina. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos la historia y evolución del motor diésel, sus aplicaciones y sus principios de operación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos la historia y evolución del motor diésel, sus aplicaciones y sus principios de operación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos el aporte del motor diésel al transporte y la producción de nuestra región, y evaluamos qué aprendimos al identificar sus componentes. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos el aporte del motor diésel al transporte y la producción de nuestra región, y evaluamos qué aprendimos al identificar sus componentes. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos la lámina del motor diésel con sus componentes rotulados y su función. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos la lámina del motor diésel con sus componentes rotulados y su función. (Producción)');
-- tema: Ciclos de trabajo del motor a diésel
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Representamos el ciclo de cuatro tiempos del motor diésel sobre la maqueta, girando el cigüeñal paso a paso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Representamos el ciclo de cuatro tiempos del motor diésel sobre la maqueta, girando el cigüeñal paso a paso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Analizamos el motor de cuatro tiempos y la diferencia entre el diagrama teórico y el práctico. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Analizamos el motor de cuatro tiempos y la diferencia entre el diagrama teórico y el práctico. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la constancia que exige entender un ciclo antes de intervenirlo, y evaluamos qué aprendimos al representarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la constancia que exige entender un ciclo antes de intervenirlo, y evaluamos qué aprendimos al representarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Presentamos el diagrama del ciclo diésel con la explicación de cada tiempo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['be8f5760-1125-4602-b9bf-89ed51009623'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Presentamos el diagrama del ciclo diésel con la explicación de cada tiempo. (Producción)');
-- tema: Comparación de un motor Otto y diésel
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Práctica', 'Comparamos la relación volumétrica y el encendido de un motor Otto y uno diésel con datos tomados del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Práctica' and texto='Comparamos la relación volumétrica y el encendido de un motor Otto y uno diésel con datos tomados del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Teoría', 'Estudiamos las diferencias de relación volumétrica, combustible y encendido entre ambos motores. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Teoría' and texto='Estudiamos las diferencias de relación volumétrica, combustible y encendido entre ambos motores. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Valoración', 'Valoramos la elección responsable del vehículo según el trabajo y el combustible disponible en la zona, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Valoración' and texto='Valoramos la elección responsable del vehículo según el trabajo y el combustible disponible en la zona, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Mecánica Automotriz', 'Producción', 'Elaboramos el cuadro comparativo Otto–diésel con las ventajas de cada uno para el transporte de la comunidad. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Mecánica Automotriz' and titulo='INTRODUCCIÓN A MOTORES A DIESEL I'),
       array['e7b68887-61d5-4fa7-9fe9-fa0e7072ef0c'::uuid,'642a5637-5640-453b-bf8d-ced8bfff6e9d'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Mecánica Automotriz'
                      and momento='Producción' and texto='Elaboramos el cuadro comparativo Otto–diésel con las ventajas de cada uno para el transporte de la comunidad. (Producción)');

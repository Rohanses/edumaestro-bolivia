-- Transformación de Alimentos · Paso 2 · momentos por módulo (5° · T1 y T2)
-- Receta: docs/RUTA-CARRERA-BTH.md
-- Continúa 2026-09-12-momentos-por-modulo-alimentos-4to.sql
--
-- Incluye los dos módulos de inglés de 5°·T2, uno de los cuales se recuperó del
-- PDF en la migración del desglose: no estaba en la base.

-- MATEMÁTICA APLICADA
-- tema: Proporcionalidad y porcentaje
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Resolvemos problemas de proporcionalidad con datos de una formulación real del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Resolvemos problemas de proporcionalidad con datos de una formulación real del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la proporcionalidad y el porcentaje aplicados a la formulación de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la proporcionalidad y el porcentaje aplicados a la formulación de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el cálculo que evita arruinar un lote entero, y evaluamos qué aprendimos al resolver los problemas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el cálculo que evita arruinar un lote entero, y evaluamos qué aprendimos al resolver los problemas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el cuadernillo de problemas resueltos con formulaciones del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el cuadernillo de problemas resueltos con formulaciones del taller. (Producción)');
-- tema: Razones y proporciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Ajustamos una receta del taller a la mitad y al doble manteniendo las proporciones. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Ajustamos una receta del taller a la mitad y al doble manteniendo las proporciones. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las razones y proporciones y su uso al escalar una formulación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las razones y proporciones y su uso al escalar una formulación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que escalar bien es lo que permite pasar de la prueba a la producción, y evaluamos qué aprendimos al ajustar la receta. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que escalar bien es lo que permite pasar de la prueba a la producción, y evaluamos qué aprendimos al ajustar la receta. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la formulación escalada en tres tamaños de lote. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la formulación escalada en tres tamaños de lote. (Producción)');
-- tema: Magnitudes proporcionales y regla de tres
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Calculamos con regla de tres las cantidades de insumo para un lote pedido por un cliente. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Calculamos con regla de tres las cantidades de insumo para un lote pedido por un cliente. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las magnitudes proporcionales y la regla de tres en el cálculo de insumos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las magnitudes proporcionales y la regla de tres en el cálculo de insumos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos responder a un pedido con un número exacto y no aproximado, y evaluamos qué aprendimos al calcular. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos responder a un pedido con un número exacto y no aproximado, y evaluamos qué aprendimos al calcular. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la hoja de cálculo de insumos del pedido. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la hoja de cálculo de insumos del pedido. (Producción)');
-- tema: Porcentaje
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Calculamos el porcentaje de merma de una elaboración y el de cada componente de la formulación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Calculamos el porcentaje de merma de una elaboración y el de cada componente de la formulación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el porcentaje aplicado a mermas, rendimientos y composición. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el porcentaje aplicado a mermas, rendimientos y composición. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos conocer la merma real para no prometer lo que no se puede entregar, y evaluamos qué aprendimos al calcularla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos conocer la merma real para no prometer lo que no se puede entregar, y evaluamos qué aprendimos al calcularla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la ficha de rendimiento del producto con sus porcentajes. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MATEMÁTICA APLICADA' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la ficha de rendimiento del producto con sus porcentajes. (Producción)');

-- COSTOS DE PRODUCCIÓN
-- tema: Costos fijos y variables
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Separamos en costos fijos y variables todo lo que gasta el taller en una elaboración. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Separamos en costos fijos y variables todo lo que gasta el taller en una elaboración. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la diferencia entre costo fijo y costo variable en una unidad productiva de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la diferencia entre costo fijo y costo variable en una unidad productiva de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos reconocer lo que se paga aunque no se produzca, y evaluamos qué aprendimos al separar los costos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos reconocer lo que se paga aunque no se produzca, y evaluamos qué aprendimos al separar los costos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la planilla de costos fijos y variables del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la planilla de costos fijos y variables del taller. (Producción)');
-- tema: Costo total y cantidad de producción
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Calculamos el costo total de un lote y lo dividimos entre las unidades producidas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Calculamos el costo total de un lote y lo dividimos entre las unidades producidas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el costo total y su relación con la cantidad de producción. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el costo total y su relación con la cantidad de producción. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el dato que dice cuánto cuesta de verdad cada unidad, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el dato que dice cuánto cuesta de verdad cada unidad, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el cálculo del costo total del lote con su respaldo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el cálculo del costo total del lote con su respaldo. (Producción)');
-- tema: Precio unitario y precio de venta
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Fijamos el precio de venta de nuestro producto a partir de su costo unitario y lo comparamos con el del mercado local. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Fijamos el precio de venta de nuestro producto a partir de su costo unitario y lo comparamos con el del mercado local. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos el precio unitario, el margen y la formación del precio de venta. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos el precio unitario, el margen y la formación del precio de venta. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos poner precio justo sin regalar el trabajo ni abusar de quien compra, y evaluamos qué aprendimos al fijarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos poner precio justo sin regalar el trabajo ni abusar de quien compra, y evaluamos qué aprendimos al fijarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la lista de precios del taller con su justificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la lista de precios del taller con su justificación. (Producción)');
-- tema: Costo beneficio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Calculamos la relación costo-beneficio de dos productos del taller y decidimos cuál conviene producir. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Calculamos la relación costo-beneficio de dos productos del taller y decidimos cuál conviene producir. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la relación costo-beneficio como criterio para elegir qué producir. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la relación costo-beneficio como criterio para elegir qué producir. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos decidir con números y no por costumbre, y evaluamos qué aprendimos al comparar los productos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos decidir con números y no por costumbre, y evaluamos qué aprendimos al comparar los productos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe de costo-beneficio con la recomendación para el taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='COSTOS DE PRODUCCIÓN' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe de costo-beneficio con la recomendación para el taller. (Producción)');

-- FÍSICA APLICADA
-- tema: Introducción a la física en la industria de alimentos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Identificamos en el taller dónde interviene el calor, la presión y el peso en un proceso real. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Identificamos en el taller dónde interviene el calor, la presión y el peso en un proceso real. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los fenómenos físicos que intervienen en la transformación de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los fenómenos físicos que intervienen en la transformación de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos entender por qué ocurre lo que ocurre en la olla, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos entender por qué ocurre lo que ocurre en la olla, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el esquema del proceso señalando los fenómenos físicos de cada etapa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el esquema del proceso señalando los fenómenos físicos de cada etapa. (Producción)');
-- tema: Sistema de unidades
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Medimos longitud, superficie, volumen, peso y temperatura de materiales del taller con sus instrumentos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Medimos longitud, superficie, volumen, peso y temperatura de materiales del taller con sus instrumentos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el sistema de unidades de longitud, superficie, volumen, peso y temperatura. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el sistema de unidades de longitud, superficie, volumen, peso y temperatura. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos usar la unidad correcta al informar una medida, y evaluamos qué aprendimos al medir. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos usar la unidad correcta al informar una medida, y evaluamos qué aprendimos al medir. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la tabla de mediciones con su unidad correspondiente. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la tabla de mediciones con su unidad correspondiente. (Producción)');
-- tema: Factores de conversión entre unidades
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Convertimos las medidas de una receta extranjera a las unidades que usamos en el taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Convertimos las medidas de una receta extranjera a las unidades que usamos en el taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los factores de conversión entre unidades y su uso en formulaciones. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los factores de conversión entre unidades y su uso en formulaciones. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que confundir unidades arruina un lote y cuesta dinero, y evaluamos qué aprendimos al convertir. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que confundir unidades arruina un lote y cuesta dinero, y evaluamos qué aprendimos al convertir. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la tabla de conversiones de uso frecuente y la fijamos en el taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='FÍSICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la tabla de conversiones de uso frecuente y la fijamos en el taller. (Producción)');

-- MEDIDAS Y ERRORES
-- tema: Medida y medición
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Medimos varias veces la misma muestra y comparamos los resultados entre compañeros. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Medimos varias veces la misma muestra y comparamos los resultados entre compañeros. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la diferencia entre medida y medición y las condiciones de una medición válida. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la diferencia entre medida y medición y las condiciones de una medición válida. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos informar la medida obtenida aunque no sea la esperada, y evaluamos qué aprendimos al comparar resultados. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos informar la medida obtenida aunque no sea la esperada, y evaluamos qué aprendimos al comparar resultados. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la tabla de mediciones del grupo con su promedio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la tabla de mediciones del grupo con su promedio. (Producción)');
-- tema: Exactitud y precisión
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Comprobamos la exactitud y la precisión de la balanza del taller con una masa patrón. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Comprobamos la exactitud y la precisión de la balanza del taller con una masa patrón. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la diferencia entre exactitud y precisión en los instrumentos del laboratorio. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la diferencia entre exactitud y precisión en los instrumentos del laboratorio. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el instrumento verificado, del que depende todo lo demás, y evaluamos qué aprendimos al comprobarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el instrumento verificado, del que depende todo lo demás, y evaluamos qué aprendimos al comprobarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el registro de verificación de los instrumentos del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el registro de verificación de los instrumentos del taller. (Producción)');
-- tema: Tipos de errores
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Identificamos en nuestras propias mediciones qué errores fueron del instrumento y cuáles del procedimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Identificamos en nuestras propias mediciones qué errores fueron del instrumento y cuáles del procedimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los tipos de error de medición y su origen. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los tipos de error de medición y su origen. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos reconocer el error propio como parte del método, y evaluamos qué aprendimos al identificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos reconocer el error propio como parte del método, y evaluamos qué aprendimos al identificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe de errores de la práctica con sus causas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MEDIDAS Y ERRORES' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe de errores de la práctica con sus causas. (Producción)');

-- QUÍMICA APLICADA
-- tema: Introducción a la química de los alimentos y el agua
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Comprobamos el papel del agua en un alimento midiendo su humedad antes y después del secado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Comprobamos el papel del agua en un alimento midiendo su humedad antes y después del secado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la química de los alimentos y la función del agua en su composición y conservación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la química de los alimentos y la función del agua en su composición y conservación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el agua como componente que decide si un alimento dura o se echa a perder, y evaluamos qué aprendimos al medir la humedad. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el agua como componente que decide si un alimento dura o se echa a perder, y evaluamos qué aprendimos al medir la humedad. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de humedad de las muestras analizadas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de humedad de las muestras analizadas. (Producción)');
-- tema: Carbohidratos y proteínas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Identificamos carbohidratos y proteínas en muestras de alimentos con pruebas de laboratorio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Identificamos carbohidratos y proteínas en muestras de alimentos con pruebas de laboratorio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los carbohidratos y las proteínas: su estructura, su función y su comportamiento en el proceso. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los carbohidratos y las proteínas: su estructura, su función y su comportamiento en el proceso. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos conocer qué aporta realmente cada alimento de nuestra mesa, y evaluamos qué aprendimos en las pruebas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos conocer qué aporta realmente cada alimento de nuestra mesa, y evaluamos qué aprendimos en las pruebas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la tabla de composición de las muestras analizadas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la tabla de composición de las muestras analizadas. (Producción)');
-- tema: Lípidos y enzimas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Observamos el enranciamiento de una grasa y la acción de una enzima sobre un alimento del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Observamos el enranciamiento de una grasa y la acción de una enzima sobre un alimento del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los lípidos y las enzimas y su efecto en la calidad y la vida útil del alimento. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los lípidos y las enzimas y su efecto en la calidad y la vida útil del alimento. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos entender por qué un producto se echa a perder antes de culpar al proveedor, y evaluamos qué aprendimos al observarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos entender por qué un producto se echa a perder antes de culpar al proveedor, y evaluamos qué aprendimos al observarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de la prueba con sus conclusiones para la conservación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de la prueba con sus conclusiones para la conservación. (Producción)');
-- tema: Vitaminas, minerales y aditivos alimentarios
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Revisamos las etiquetas de productos del mercado local e identificamos sus aditivos y su función. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Revisamos las etiquetas de productos del mercado local e identificamos sus aditivos y su función. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las vitaminas, los minerales y los aditivos alimentarios permitidos y sus límites. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las vitaminas, los minerales y los aditivos alimentarios permitidos y sus límites. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos leer la etiqueta como derecho de quien compra, y evaluamos qué aprendimos al revisarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos leer la etiqueta como derecho de quien compra, y evaluamos qué aprendimos al revisarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe de aditivos encontrados en los productos del mercado local. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='QUÍMICA APLICADA' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe de aditivos encontrados en los productos del mercado local. (Producción)');

-- DISOLUCIONES
-- tema: Tipos de soluciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Preparamos soluciones de distinta concentración con los insumos del taller y las rotulamos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Preparamos soluciones de distinta concentración con los insumos del taller y las rotulamos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los tipos de solución y sus componentes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los tipos de solución y sus componentes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos rotular toda solución preparada, porque una sin rótulo es un peligro, y evaluamos qué aprendimos al prepararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos rotular toda solución preparada, porque una sin rótulo es un peligro, y evaluamos qué aprendimos al prepararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el registro de soluciones del laboratorio con su rotulado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el registro de soluciones del laboratorio con su rotulado. (Producción)');
-- tema: Propiedades de una solución
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Comprobamos cómo cambian las propiedades de una solución al variar su concentración. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Comprobamos cómo cambian las propiedades de una solución al variar su concentración. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las propiedades de las soluciones y su comportamiento. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las propiedades de las soluciones y su comportamiento. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el trabajo cuidadoso con soluciones que después tocan un alimento, y evaluamos qué aprendimos al compararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el trabajo cuidadoso con soluciones que después tocan un alimento, y evaluamos qué aprendimos al compararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe de las propiedades observadas en cada solución. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe de las propiedades observadas en cada solución. (Producción)');
-- tema: Unidades de concentración físicas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Preparamos soluciones expresadas en %m/m y %m/v y verificamos su concentración con la balanza. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Preparamos soluciones expresadas en %m/m y %m/v y verificamos su concentración con la balanza. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las unidades de concentración físicas y su cálculo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las unidades de concentración físicas y su cálculo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la exactitud al preparar una solución que se usará en el proceso, y evaluamos qué aprendimos al prepararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la exactitud al preparar una solución que se usará en el proceso, y evaluamos qué aprendimos al prepararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos las soluciones preparadas con su ficha de cálculo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos las soluciones preparadas con su ficha de cálculo. (Producción)');
-- tema: Unidades de concentración químicas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Calculamos y preparamos soluciones en normalidad, molaridad y ppm para el análisis de alimentos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Calculamos y preparamos soluciones en normalidad, molaridad y ppm para el análisis de alimentos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la normalidad, la molaridad y las partes por millón y cuándo se usa cada una. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la normalidad, la molaridad y las partes por millón y cuándo se usa cada una. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el manejo responsable de los reactivos y su hoja de seguridad, y evaluamos qué aprendimos al calcularlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el manejo responsable de los reactivos y su hoja de seguridad, y evaluamos qué aprendimos al calcularlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos las soluciones preparadas con sus cálculos y su rotulado completo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='DISOLUCIONES' limit 1),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos las soluciones preparadas con sus cálculos y su rotulado completo. (Producción)');

-- OPERACIONES UNITARIAS II
-- tema: Evaporación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Concentramos un jugo por evaporación controlando la temperatura y midiendo los grados Brix. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Concentramos un jugo por evaporación controlando la temperatura y midiendo los grados Brix. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la evaporación como operación unitaria y su efecto en el producto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la evaporación como operación unitaria y su efecto en el producto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el control de la temperatura, que define si el producto concentra o se quema, y evaluamos qué aprendimos al evaporar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el control de la temperatura, que define si el producto concentra o se quema, y evaluamos qué aprendimos al evaporar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el producto concentrado con su registro de temperatura y Brix. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el producto concentrado con su registro de temperatura y Brix. (Producción)');
-- tema: Secado y deshidratado
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Deshidratamos una fruta u hortaliza del lugar y registramos la pérdida de peso hasta peso constante. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Deshidratamos una fruta u hortaliza del lugar y registramos la pérdida de peso hasta peso constante. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el secado y el deshidratado, sus métodos y su efecto sobre el alimento. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el secado y el deshidratado, sus métodos y su efecto sobre el alimento. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el deshidratado como forma de aprovechar la cosecha que no se vende fresca, y evaluamos qué aprendimos al deshidratar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el deshidratado como forma de aprovechar la cosecha que no se vende fresca, y evaluamos qué aprendimos al deshidratar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el producto deshidratado con su curva de secado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el producto deshidratado con su curva de secado. (Producción)');
-- tema: Filtración y tamizado
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Filtramos y tamizamos productos del taller y comparamos el resultado según la malla empleada. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Filtramos y tamizamos productos del taller y comparamos el resultado según la malla empleada. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la filtración y el tamizado como operaciones de separación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la filtración y el tamizado como operaciones de separación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la separación bien hecha, de la que depende la textura final, y evaluamos qué aprendimos al filtrar y tamizar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la separación bien hecha, de la que depende la textura final, y evaluamos qué aprendimos al filtrar y tamizar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de separación con la malla usada y el resultado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de separación con la malla usada y el resultado. (Producción)');
-- tema: Refrigeración y congelación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Refrigeramos y congelamos muestras del mismo alimento y comparamos su estado a los días. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Refrigeramos y congelamos muestras del mismo alimento y comparamos su estado a los días. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la refrigeración y la congelación, sus temperaturas y sus efectos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la refrigeración y la congelación, sus temperaturas y sus efectos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la cadena de frío, que se corta en un descuido y arruina el producto, y evaluamos qué aprendimos al comparar las muestras. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la cadena de frío, que se corta en un descuido y arruina el producto, y evaluamos qué aprendimos al comparar las muestras. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe comparativo de conservación en frío. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OPERACIONES UNITARIAS II' limit 1),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe comparativo de conservación en frío. (Producción)');

-- INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)
-- tema: Types of machines and equipments
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Rotulamos en inglés las máquinas y equipos del taller con tarjetas sobre cada uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Rotulamos en inglés las máquinas y equipos del taller con tarjetas sobre cada uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos el vocabulario en inglés de las máquinas y equipos de la industria alimentaria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos el vocabulario en inglés de las máquinas y equipos de la industria alimentaria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que el manual de un equipo importado viene en inglés y leerlo nos hace autónomos, y evaluamos qué aprendimos al rotular. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que el manual de un equipo importado viene en inglés y leerlo nos hace autónomos, y evaluamos qué aprendimos al rotular. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el glosario ilustrado inglés-español de los equipos del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el glosario ilustrado inglés-español de los equipos del taller. (Producción)');
-- tema: Specific information and special vocabulary
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Leemos la ficha técnica en inglés de un equipo del taller y ubicamos los datos que se nos piden. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Leemos la ficha técnica en inglés de un equipo del taller y ubicamos los datos que se nos piden. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el vocabulario específico de las fichas técnicas de equipos alimentarios. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el vocabulario específico de las fichas técnicas de equipos alimentarios. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la paciencia para leer en otro idioma un texto que nos sirve, y evaluamos qué aprendimos al buscar los datos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la paciencia para leer en otro idioma un texto que nos sirve, y evaluamos qué aprendimos al buscar los datos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la ficha técnica traducida de un equipo del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la ficha técnica traducida de un equipo del taller. (Producción)');
-- tema: Maintenance and procedures
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Seguimos en inglés las instrucciones de mantenimiento de un equipo y ejecutamos el procedimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Seguimos en inglés las instrucciones de mantenimiento de un equipo y ejecutamos el procedimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos el lenguaje de los procedimientos e instrucciones de mantenimiento en inglés. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos el lenguaje de los procedimientos e instrucciones de mantenimiento en inglés. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos seguir el procedimiento tal como está escrito, y evaluamos qué aprendimos al ejecutarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos seguir el procedimiento tal como está escrito, y evaluamos qué aprendimos al ejecutarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la hoja de mantenimiento bilingüe del equipo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la hoja de mantenimiento bilingüe del equipo. (Producción)');
-- tema: Exercises and activities
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Resolvemos ejercicios de vocabulario técnico aplicados a situaciones reales del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Resolvemos ejercicios de vocabulario técnico aplicados a situaciones reales del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las actividades y ejercicios de inglés técnico del área de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las actividades y ejercicios de inglés técnico del área de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el estudio sostenido de un idioma que abre puertas en el oficio, y evaluamos qué aprendimos en los ejercicios. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el estudio sostenido de un idioma que abre puertas en el oficio, y evaluamos qué aprendimos en los ejercicios. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la carpeta de ejercicios resueltos del trimestre. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la carpeta de ejercicios resueltos del trimestre. (Producción)');

-- TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS
-- tema: Technical worksheets
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Completamos en inglés la hoja de trabajo del proceso que realizamos esa semana. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Completamos en inglés la hoja de trabajo del proceso que realizamos esa semana. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la estructura de las technical worksheets y su vocabulario. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la estructura de las technical worksheets y su vocabulario. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos dejar el trabajo documentado para quien lo continúe, y evaluamos qué aprendimos al completarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos dejar el trabajo documentado para quien lo continúe, y evaluamos qué aprendimos al completarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la carpeta de technical worksheets del trimestre. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la carpeta de technical worksheets del trimestre. (Producción)');
-- tema: Technical processes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Describimos en inglés, paso a paso, un proceso completo de transformación que hicimos en el taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Describimos en inglés, paso a paso, un proceso completo de transformación que hicimos en el taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el lenguaje de los procesos técnicos en inglés y sus verbos de secuencia. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el lenguaje de los procesos técnicos en inglés y sus verbos de secuencia. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos poder explicar nuestro trabajo a alguien de afuera, y evaluamos qué aprendimos al describir el proceso. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos poder explicar nuestro trabajo a alguien de afuera, y evaluamos qué aprendimos al describir el proceso. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la descripción técnica en inglés del proceso, con su diagrama. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la descripción técnica en inglés del proceso, con su diagrama. (Producción)');

-- MÁQUINAS Y EQUIPOS II
-- tema: Equipos de esterilización
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Operamos el equipo de esterilización sobre una elaboración real, registrando tiempo y temperatura. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Operamos el equipo de esterilización sobre una elaboración real, registrando tiempo y temperatura. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los equipos de esterilización y los parámetros que garantizan la inocuidad. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los equipos de esterilización y los parámetros que garantizan la inocuidad. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la esterilización bien hecha, de la que depende que nadie enferme, y evaluamos qué aprendimos al operarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la esterilización bien hecha, de la que depende que nadie enferme, y evaluamos qué aprendimos al operarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el producto esterilizado con su registro de proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el producto esterilizado con su registro de proceso. (Producción)');
-- tema: Equipos para cereales y para lácteos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Reconocemos y operamos los equipos de procesamiento de cereales y de lácteos disponibles. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Reconocemos y operamos los equipos de procesamiento de cereales y de lácteos disponibles. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los equipos para el procesamiento de la industria de cereales y de lácteos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los equipos para el procesamiento de la industria de cereales y de lácteos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el cuidado de equipos caros que la unidad educativa conseguió con esfuerzo, y evaluamos qué aprendimos al operarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el cuidado de equipos caros que la unidad educativa conseguió con esfuerzo, y evaluamos qué aprendimos al operarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la ficha de operación de los equipos de cereales y lácteos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la ficha de operación de los equipos de cereales y lácteos. (Producción)');
-- tema: Equipos para frutas, hortalizas y cárnicos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Operamos los equipos de procesamiento de frutas, hortalizas y cárnicos siguiendo su procedimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Operamos los equipos de procesamiento de frutas, hortalizas y cárnicos siguiendo su procedimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los equipos para el procesamiento de frutas y hortalizas y de cárnicos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los equipos para el procesamiento de frutas y hortalizas y de cárnicos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la limpieza de los equipos entre un producto y otro para no cruzar contaminación, y evaluamos qué aprendimos al operarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la limpieza de los equipos entre un producto y otro para no cruzar contaminación, y evaluamos qué aprendimos al operarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la ficha de operación y limpieza de cada equipo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la ficha de operación y limpieza de cada equipo. (Producción)');
-- tema: Equipos para la industria de bebidas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Reconocemos los equipos de la industria de bebidas y su secuencia en la línea de producción. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Reconocemos los equipos de la industria de bebidas y su secuencia en la línea de producción. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los equipos para el procesamiento de la industria de bebidas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los equipos para el procesamiento de la industria de bebidas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el agua tratada como base de toda bebida segura, y evaluamos qué aprendimos al reconocer la línea. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el agua tratada como base de toda bebida segura, y evaluamos qué aprendimos al reconocer la línea. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el esquema de la línea de bebidas con la función de cada equipo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='MÁQUINAS Y EQUIPOS II' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el esquema de la línea de bebidas con la función de cada equipo. (Producción)');

-- INDUSTRIA DE CEREALES Y SUS DERIVADOS
-- tema: Introducción a los cereales y sus tipos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Identificamos los cereales que se producen en nuestra región y comparamos sus granos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Identificamos los cereales que se producen en nuestra región y comparamos sus granos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la introducción a los cereales y los tipos que existen. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la introducción a los cereales y los tipos que existen. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos los cereales de nuestra tierra —quinua, maíz, trigo, cañahua— como base de la alimentación, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos los cereales de nuestra tierra —quinua, maíz, trigo, cañahua— como base de la alimentación, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el muestrario de cereales de la región con su ficha. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el muestrario de cereales de la región con su ficha. (Producción)');
-- tema: Características del grano y su composición
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Observamos las partes del grano en corte y las identificamos con lupa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Observamos las partes del grano en corte y las identificamos con lupa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las características del grano de cereal y su composición. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las características del grano de cereal y su composición. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos conocer el grano entero antes de molerlo, y evaluamos qué aprendimos al observarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos conocer el grano entero antes de molerlo, y evaluamos qué aprendimos al observarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la lámina del grano con sus partes rotuladas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la lámina del grano con sus partes rotuladas. (Producción)');
-- tema: Valor nutricional
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Comparamos el valor nutricional de los cereales de la región con el de los productos importados. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Comparamos el valor nutricional de los cereales de la región con el de los productos importados. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos el valor nutricional de los cereales y su aporte a la dieta. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos el valor nutricional de los cereales y su aporte a la dieta. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la quinua y la cañahua como alimentos de alto valor que producimos aquí, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la quinua y la cañahua como alimentos de alto valor que producimos aquí, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la tabla nutricional comparativa de los cereales estudiados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la tabla nutricional comparativa de los cereales estudiados. (Producción)');
-- tema: Tipos de harina y de almidón
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Comparamos harinas y almidones distintos en textura, color y comportamiento con agua. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Comparamos harinas y almidones distintos en textura, color y comportamiento con agua. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los tipos de harina y de almidón y sus usos en la industria. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los tipos de harina y de almidón y sus usos en la industria. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos elegir la harina según el producto y no la que haya, y evaluamos qué aprendimos al compararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos elegir la harina según el producto y no la que haya, y evaluamos qué aprendimos al compararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el muestrario de harinas y almidones con su uso recomendado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='INDUSTRIA DE CEREALES Y SUS DERIVADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el muestrario de harinas y almidones con su uso recomendado. (Producción)');

-- OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO
-- tema: Materia prima
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Seleccionamos y evaluamos el grano que vamos a moler, separando el que no sirve. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Seleccionamos y evaluamos el grano que vamos a moler, separando el que no sirve. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los criterios de selección de la materia prima para la obtención de harina. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los criterios de selección de la materia prima para la obtención de harina. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos comprar el grano a productores de la zona en condiciones justas, y evaluamos qué aprendimos al seleccionarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos comprar el grano a productores de la zona en condiciones justas, y evaluamos qué aprendimos al seleccionarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la ficha de recepción del grano con sus criterios de aceptación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la ficha de recepción del grano con sus criterios de aceptación. (Producción)');
-- tema: Limpieza
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Limpiamos el grano retirando piedras, polvo y granos dañados antes de la molienda. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Limpiamos el grano retirando piedras, polvo y granos dañados antes de la molienda. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las operaciones de limpieza del grano y su importancia para la calidad de la harina. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las operaciones de limpieza del grano y su importancia para la calidad de la harina. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos que lo que no se retira aquí termina en el pan de alguien, y evaluamos qué aprendimos al limpiar el grano. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos que lo que no se retira aquí termina en el pan de alguien, y evaluamos qué aprendimos al limpiar el grano. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el grano limpio con el registro de lo retirado y su porcentaje. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el grano limpio con el registro de lo retirado y su porcentaje. (Producción)');
-- tema: Molienda y tamizado
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Molemos el grano y tamizamos la harina obtenida, clasificándola por finura. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Molemos el grano y tamizamos la harina obtenida, clasificándola por finura. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la molienda y el tamizado y su efecto en el tipo de harina obtenida. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la molienda y el tamizado y su efecto en el tipo de harina obtenida. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el proceso que transforma el grano de nuestra región en producto propio, y evaluamos qué aprendimos al moler y tamizar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el proceso que transforma el grano de nuestra región en producto propio, y evaluamos qué aprendimos al moler y tamizar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos las harinas obtenidas clasificadas por finura, con su rendimiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos las harinas obtenidas clasificadas por finura, con su rendimiento. (Producción)');
-- tema: Almacenamiento
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Envasamos y almacenamos la harina en las condiciones que la conservan y rotulamos cada lote. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Envasamos y almacenamos la harina en las condiciones que la conservan y rotulamos cada lote. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las condiciones de almacenamiento de la harina y los riesgos de una mala conserva. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las condiciones de almacenamiento de la harina y los riesgos de una mala conserva. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el almacenamiento que evita perder lo que costó producir, y evaluamos qué aprendimos al almacenarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el almacenamiento que evita perder lo que costó producir, y evaluamos qué aprendimos al almacenarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el lote almacenado con su rótulo, fecha y condiciones registradas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO' limit 1),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el lote almacenado con su rótulo, fecha y condiciones registradas. (Producción)');

-- PRODUCTOS HORNEADOS
-- tema: Productos de panificación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos pan siguiendo la formulación, controlando el amasado, el leudado y el horneado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos pan siguiendo la formulación, controlando el amasado, el leudado y el horneado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los productos de panificación y las etapas de su elaboración. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los productos de panificación y las etapas de su elaboración. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el pan como alimento diario de nuestras familias, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el pan como alimento diario de nuestras familias, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el pan elaborado con su ficha de formulación y tiempos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el pan elaborado con su ficha de formulación y tiempos. (Producción)');
-- tema: Productos de pastelería
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un producto de pastelería controlando las proporciones y la temperatura del horno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un producto de pastelería controlando las proporciones y la temperatura del horno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los productos de pastelería y las diferencias con la panificación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los productos de pastelería y las diferencias con la panificación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el cuidado en la presentación de lo que se vende, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el cuidado en la presentación de lo que se vende, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el producto de pastelería terminado con su ficha técnica. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el producto de pastelería terminado con su ficha técnica. (Producción)');
-- tema: Galletería
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos galletas ajustando la formulación para obtener la textura buscada. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos galletas ajustando la formulación para obtener la textura buscada. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la galletería, sus formulaciones y sus procesos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la galletería, sus formulaciones y sus procesos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el producto durable que permite al taller vender más allá del día, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el producto durable que permite al taller vender más allá del día, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos las galletas envasadas con su rótulo y fecha. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos las galletas envasadas con su rótulo y fecha. (Producción)');
-- tema: Importancia del gluten y leudantes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Comparamos masas con distinto contenido de gluten y distintos leudantes, y observamos su comportamiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Comparamos masas con distinto contenido de gluten y distintos leudantes, y observamos su comportamiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la importancia del gluten y la función de los leudantes en los productos horneados. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la importancia del gluten y la función de los leudantes en los productos horneados. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos entender por qué la masa crece, en vez de repetir la receta a ciegas, y evaluamos qué aprendimos al compararlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos entender por qué la masa crece, en vez de repetir la receta a ciegas, y evaluamos qué aprendimos al compararlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe comparativo de las masas con sus resultados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS HORNEADOS' limit 1),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe comparativo de las masas con sus resultados. (Producción)');

-- PRODUCTOS DERIVADOS DE CEREALES
-- tema: Pastas alimenticias
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos pasta con harina obtenida en el taller y controlamos su secado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos pasta con harina obtenida en el taller y controlamos su secado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la elaboración de pastas alimenticias y sus parámetros de calidad. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la elaboración de pastas alimenticias y sus parámetros de calidad. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos producir con la harina que nosotros mismos molimos, y evaluamos qué aprendimos al elaborar la pasta. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos producir con la harina que nosotros mismos molimos, y evaluamos qué aprendimos al elaborar la pasta. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la pasta elaborada, envasada y rotulada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la pasta elaborada, envasada y rotulada. (Producción)');
-- tema: Productos a partir de insuflados
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un producto insuflado y observamos el efecto de la temperatura y la presión. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un producto insuflado y observamos el efecto de la temperatura y la presión. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los productos a partir de insuflados y su proceso. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los productos a partir de insuflados y su proceso. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos conocer cómo se hace lo que se compra hecho, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos conocer cómo se hace lo que se compra hecho, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el producto insuflado con su ficha de proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el producto insuflado con su ficha de proceso. (Producción)');
-- tema: Sopas instantáneas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos una sopa instantánea con productos deshidratados de la región y evaluamos su reconstitución. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos una sopa instantánea con productos deshidratados de la región y evaluamos su reconstitución. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la elaboración de sopas instantáneas y el papel de la deshidratación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la elaboración de sopas instantáneas y el papel de la deshidratación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos aprovechar productos de la zona en formatos que la gente usa, y evaluamos qué aprendimos al elaborarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos aprovechar productos de la zona en formatos que la gente usa, y evaluamos qué aprendimos al elaborarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la sopa instantánea envasada con su rótulo e instrucciones. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos' and titulo='PRODUCTOS DERIVADOS DE CEREALES' limit 1),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la sopa instantánea envasada con su rótulo e instrucciones. (Producción)');

-- Transformación de Alimentos · Paso 2 · momentos por módulo (5°·T3 y 6° año)
-- Receta: docs/RUTA-CARRERA-BTH.md
-- Continúa 2026-09-12-momentos-por-modulo-alimentos-5to-a.sql
--
-- ⚠️ Aquí el módulo se identifica por (título, GRADO) y no sólo por título:
-- «MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS» existe dos veces con
-- contenidos distintos —en 5°·T3 el proceso de la leche, en 6°·T1 el de la
-- carne— y un `limit 1` habría colgado los momentos de la carne del módulo de
-- la leche.

-- INDUSTRIA DE FRUTAS Y HORTALIZAS (5°)
-- tema: Introducción a la industria de frutas y hortalizas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Recorremos el mercado de nuestra zona y registramos qué frutas y hortalizas hay, en qué época y a qué precio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Recorremos el mercado de nuestra zona y registramos qué frutas y hortalizas hay, en qué época y a qué precio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la industria de frutas y hortalizas y su lugar en la economía de nuestra región. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la industria de frutas y hortalizas y su lugar en la economía de nuestra región. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la producción de nuestros agricultores como materia prima de nuestro oficio, y evaluamos qué aprendimos en el recorrido. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la producción de nuestros agricultores como materia prima de nuestro oficio, y evaluamos qué aprendimos en el recorrido. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el calendario de frutas y hortalizas de la zona, con su temporada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el calendario de frutas y hortalizas de la zona, con su temporada. (Producción)');
-- tema: Clasificación y características de las frutas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Clasificamos frutas de la región por tipo y madurez, y medimos sus grados Brix. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Clasificamos frutas de la región por tipo y madurez, y medimos sus grados Brix. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la clasificación y las características de las frutas y sus índices de madurez. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la clasificación y las características de las frutas y sus índices de madurez. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos elegir la fruta en su punto, que define la calidad del producto final, y evaluamos qué aprendimos al clasificarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos elegir la fruta en su punto, que define la calidad del producto final, y evaluamos qué aprendimos al clasificarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la ficha de las frutas de la zona con su índice de madurez. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la ficha de las frutas de la zona con su índice de madurez. (Producción)');
-- tema: Clasificación y características de las hortalizas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Clasificamos hortalizas de la región y evaluamos su estado y aptitud para el proceso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Clasificamos hortalizas de la región y evaluamos su estado y aptitud para el proceso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la clasificación y las características de las hortalizas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la clasificación y las características de las hortalizas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos aprovechar la hortaliza que no se vende fresca en vez de dejarla perder, y evaluamos qué aprendimos al clasificarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos aprovechar la hortaliza que no se vende fresca en vez de dejarla perder, y evaluamos qué aprendimos al clasificarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la ficha de recepción de hortalizas con sus criterios de aceptación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la ficha de recepción de hortalizas con sus criterios de aceptación. (Producción)');

-- MÉTODOS DE CONSERVACIÓN (5°)
-- tema: Pasteurización y esterilización
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Pasteurizamos y esterilizamos muestras del mismo producto y comparamos su conservación en el tiempo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Pasteurizamos y esterilizamos muestras del mismo producto y comparamos su conservación en el tiempo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la pasteurización y la esterilización, sus temperaturas y sus efectos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la pasteurización y la esterilización, sus temperaturas y sus efectos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el tratamiento térmico bien aplicado, del que depende que nadie enferme, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el tratamiento térmico bien aplicado, del que depende que nadie enferme, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe comparativo con los registros de tiempo y temperatura. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe comparativo con los registros de tiempo y temperatura. (Producción)');
-- tema: Congelación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Congelamos muestras con distinta velocidad de congelación y comparamos su textura al descongelar. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Congelamos muestras con distinta velocidad de congelación y comparamos su textura al descongelar. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la congelación, sus tipos y su efecto en la estructura del alimento. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la congelación, sus tipos y su efecto en la estructura del alimento. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos mantener la cadena de frío, que un descuido rompe, y evaluamos qué aprendimos al comparar las muestras. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos mantener la cadena de frío, que un descuido rompe, y evaluamos qué aprendimos al comparar las muestras. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de congelación con los resultados de textura. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de congelación con los resultados de textura. (Producción)');
-- tema: Deshidratación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Deshidratamos un producto de la zona y registramos su pérdida de peso hasta peso constante. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Deshidratamos un producto de la zona y registramos su pérdida de peso hasta peso constante. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la deshidratación como método de conservación y sus parámetros. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la deshidratación como método de conservación y sus parámetros. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el método que permite guardar la cosecha sin electricidad, y evaluamos qué aprendimos al deshidratar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el método que permite guardar la cosecha sin electricidad, y evaluamos qué aprendimos al deshidratar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el producto deshidratado con su curva de secado y su rendimiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el producto deshidratado con su curva de secado y su rendimiento. (Producción)');
-- tema: Conservación química
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Aplicamos conservantes permitidos en las dosis de norma y verificamos el resultado en el producto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Aplicamos conservantes permitidos en las dosis de norma y verificamos el resultado en el producto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la conservación química, los aditivos permitidos y sus límites legales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la conservación química, los aditivos permitidos y sus límites legales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos respetar las dosis de la norma aunque se conserve más añadiendo de más, y evaluamos qué aprendimos al aplicarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos respetar las dosis de la norma aunque se conserve más añadiendo de más, y evaluamos qué aprendimos al aplicarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la ficha del producto con los conservantes usados y su dosis. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN' and grado='5°'),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la ficha del producto con los conservantes usados y su dosis. (Producción)');

-- PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS (5°)
-- tema: Néctares y mermeladas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos néctar y mermelada con fruta de la zona, controlando Brix y pH. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos néctar y mermelada con fruta de la zona, controlando Brix y pH. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la elaboración de néctares y mermeladas y sus parámetros de calidad. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la elaboración de néctares y mermeladas y sus parámetros de calidad. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos transformar la fruta que sobra en producto que se vende, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos transformar la fruta que sobra en producto que se vende, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el néctar y la mermelada envasados y rotulados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el néctar y la mermelada envasados y rotulados. (Producción)');
-- tema: Pastas, jaleas y frutas confitadas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos pasta, jalea y fruta confitada y comparamos su textura y conservación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos pasta, jalea y fruta confitada y comparamos su textura y conservación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la elaboración de pastas, jaleas y frutas confitadas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la elaboración de pastas, jaleas y frutas confitadas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la variedad de productos que salen de una misma fruta, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la variedad de productos que salen de una misma fruta, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos los tres productos con su ficha de formulación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos los tres productos con su ficha de formulación. (Producción)');
-- tema: Productos deshidratados y concentrados
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un producto deshidratado y uno concentrado y medimos su rendimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un producto deshidratado y uno concentrado y medimos su rendimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los productos deshidratados y concentrados y sus procesos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los productos deshidratados y concentrados y sus procesos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el producto que viaja y dura, que es el que llega a otros mercados, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el producto que viaja y dura, que es el que llega a otros mercados, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos los productos con su rendimiento y su costo por unidad. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos los productos con su rendimiento y su costo por unidad. (Producción)');
-- tema: Fermentados, encurtidos y enlatados
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un encurtido y un enlatado en almíbar, controlando su acidez y su cierre. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un encurtido y un enlatado en almíbar, controlando su acidez y su cierre. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los productos fermentados, los encurtidos y los enlatados en almíbar. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los productos fermentados, los encurtidos y los enlatados en almíbar. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el control de la acidez y del cierre, de los que depende la seguridad del enlatado, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el control de la acidez y del cierre, de los que depende la seguridad del enlatado, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos los productos envasados con su registro de proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos los productos envasados con su registro de proceso. (Producción)');

-- INDUSTRIA DE LÁCTEOS (5°)
-- tema: Introducción a la industria de lácteos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Visitamos o entrevistamos a un productor lechero de la zona y registramos cómo entrega su leche. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Visitamos o entrevistamos a un productor lechero de la zona y registramos cómo entrega su leche. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la industria de lácteos y su importancia en la economía de nuestra región. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la industria de lácteos y su importancia en la economía de nuestra región. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el trabajo diario del productor lechero, que empieza antes del amanecer, y evaluamos qué aprendimos en la visita. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el trabajo diario del productor lechero, que empieza antes del amanecer, y evaluamos qué aprendimos en la visita. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de la cadena láctea de nuestra zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de la cadena láctea de nuestra zona. (Producción)');
-- tema: Composición y propiedades nutricionales de la leche
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Determinamos densidad, grasa y acidez de una muestra de leche del lugar. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Determinamos densidad, grasa y acidez de una muestra de leche del lugar. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la composición de la leche y sus propiedades nutricionales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la composición de la leche y sus propiedades nutricionales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la leche como alimento completo para la niñez de nuestras comunidades, y evaluamos qué aprendimos al analizarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la leche como alimento completo para la niñez de nuestras comunidades, y evaluamos qué aprendimos al analizarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la ficha de composición de la leche analizada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la ficha de composición de la leche analizada. (Producción)');
-- tema: Características físicas y microbiológicas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Evaluamos las características físicas y microbiológicas de muestras de leche de distintos proveedores. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Evaluamos las características físicas y microbiológicas de muestras de leche de distintos proveedores. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las características físicas y microbiológicas de la leche cruda. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las características físicas y microbiológicas de la leche cruda. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos rechazar una leche que no cumple, aunque el proveedor insista, y evaluamos qué aprendimos al evaluarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos rechazar una leche que no cumple, aunque el proveedor insista, y evaluamos qué aprendimos al evaluarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de aptitud de las muestras recibidas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de aptitud de las muestras recibidas. (Producción)');
-- tema: Control de calidad de la leche
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Aplicamos las pruebas de plataforma a la leche recibida y decidimos su aceptación o rechazo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Aplicamos las pruebas de plataforma a la leche recibida y decidimos su aceptación o rechazo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el control de calidad de la leche y las pruebas de recepción. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el control de calidad de la leche y las pruebas de recepción. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el control en la recepción, que es donde se decide la calidad de todo lo que sigue, y evaluamos qué aprendimos al aplicarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el control en la recepción, que es donde se decide la calidad de todo lo que sigue, y evaluamos qué aprendimos al aplicarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el registro de recepción con la decisión tomada para cada muestra. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE LÁCTEOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el registro de recepción con la decisión tomada para cada muestra. (Producción)');

-- MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS (5°)
-- tema: Recepción y tratamientos previos de la leche
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Recibimos la leche, la filtramos y la enfriamos registrando su temperatura y su acidez. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Recibimos la leche, la filtramos y la enfriamos registrando su temperatura y su acidez. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la recepción y los tratamientos previos de la leche antes del proceso. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la recepción y los tratamientos previos de la leche antes del proceso. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la rapidez en enfriar la leche, porque cada hora tibia la deteriora, y evaluamos qué aprendimos en la recepción. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la rapidez en enfriar la leche, porque cada hora tibia la deteriora, y evaluamos qué aprendimos en la recepción. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el registro de recepción y tratamiento previo del lote. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el registro de recepción y tratamiento previo del lote. (Producción)');
-- tema: Homogenización y filtración
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Homogenizamos y filtramos la leche y observamos el cambio en la separación de la grasa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Homogenizamos y filtramos la leche y observamos el cambio en la separación de la grasa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la homogenización y la filtración y su efecto en el producto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la homogenización y la filtración y su efecto en el producto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el proceso que da un producto parejo para quien lo compra, y evaluamos qué aprendimos al homogenizar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el proceso que da un producto parejo para quien lo compra, y evaluamos qué aprendimos al homogenizar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos las muestras antes y después con su informe. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos las muestras antes y después con su informe. (Producción)');
-- tema: Tratamiento térmico
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Pasteurizamos leche controlando el binomio tiempo-temperatura y verificamos el resultado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Pasteurizamos leche controlando el binomio tiempo-temperatura y verificamos el resultado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la pasteurización y la ultra pasteurización y sus parámetros de control. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la pasteurización y la ultra pasteurización y sus parámetros de control. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el registro del tratamiento térmico, que es la prueba de que se hizo bien, y evaluamos qué aprendimos al pasteurizar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el registro del tratamiento térmico, que es la prueba de que se hizo bien, y evaluamos qué aprendimos al pasteurizar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la leche pasteurizada con su registro de proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la leche pasteurizada con su registro de proceso. (Producción)');
-- tema: Concentración, deshidratación y fermentación
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un producto concentrado, uno deshidratado y uno fermentado a partir de la misma leche. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un producto concentrado, uno deshidratado y uno fermentado a partir de la misma leche. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la concentración, la deshidratación y la fermentación de la leche. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la concentración, la deshidratación y la fermentación de la leche. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la variedad de productos que sostienen a una quesería pequeña, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la variedad de productos que sostienen a una quesería pequeña, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos los tres productos con su ficha de proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos los tres productos con su ficha de proceso. (Producción)');

-- PRODUCTOS DERIVADOS DE LA LECHE (5°)
-- tema: Leches fermentadas (yogurt)
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos yogurt controlando la temperatura de incubación y la acidez final. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos yogurt controlando la temperatura de incubación y la acidez final. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la elaboración de leches fermentadas y el papel de los cultivos lácticos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la elaboración de leches fermentadas y el papel de los cultivos lácticos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el yogurt como producto de venta diaria para un emprendimiento familiar, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el yogurt como producto de venta diaria para un emprendimiento familiar, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el yogurt envasado y rotulado, con su ficha de proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el yogurt envasado y rotulado, con su ficha de proceso. (Producción)');
-- tema: Quesos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos queso controlando el cuajado, el corte y el desuerado, y calculamos su rendimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos queso controlando el cuajado, el corte y el desuerado, y calculamos su rendimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la elaboración de quesos, sus etapas y sus variedades. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la elaboración de quesos, sus etapas y sus variedades. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el queso como producto que da valor a la leche de nuestros productores, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el queso como producto que da valor a la leche de nuestros productores, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el queso elaborado con su rendimiento y su costo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el queso elaborado con su rendimiento y su costo. (Producción)');
-- tema: Mantequilla y leches concentradas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos mantequilla y una leche concentrada, midiendo el rendimiento de cada una. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos mantequilla y una leche concentrada, midiendo el rendimiento de cada una. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la elaboración de mantequilla y de leches concentradas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la elaboración de mantequilla y de leches concentradas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos aprovechar la crema en vez de desecharla, y evaluamos qué aprendimos al elaborarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos aprovechar la crema en vez de desecharla, y evaluamos qué aprendimos al elaborarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos los productos con su ficha de rendimiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos los productos con su ficha de rendimiento. (Producción)');
-- tema: Helados y bebidas lácteas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un helado y una bebida láctea y evaluamos su textura y sabor. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un helado y una bebida láctea y evaluamos su textura y sabor. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la elaboración de helados y bebidas lácteas y sus ingredientes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la elaboración de helados y bebidas lácteas y sus ingredientes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el producto que gusta a la gente de nuestro entorno y se puede vender, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el producto que gusta a la gente de nuestro entorno y se puede vender, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos los productos con su evaluación sensorial y su costo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS DERIVADOS DE LA LECHE' and grado='5°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos los productos con su evaluación sensorial y su costo. (Producción)');

-- ESTADÍSTICA APLICADA (6°)
-- tema: Estadística en la industria alimentaria
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Reunimos los datos de control de un proceso del taller durante varias elaboraciones. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Reunimos los datos de control de un proceso del taller durante varias elaboraciones. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos para qué sirve la estadística en el control de la producción de alimentos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos para qué sirve la estadística en el control de la producción de alimentos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el dato registrado con constancia, sin el cual no hay control posible, y evaluamos qué aprendimos al reunirlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el dato registrado con constancia, sin el cual no hay control posible, y evaluamos qué aprendimos al reunirlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la planilla de datos de control del proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la planilla de datos de control del proceso. (Producción)');
-- tema: Distribución normal, binomial y de frecuencia
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Ordenamos nuestros datos en una distribución de frecuencias y observamos cómo se agrupan. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Ordenamos nuestros datos en una distribución de frecuencias y observamos cómo se agrupan. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la distribución normal, la binomial y la distribución de frecuencia. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la distribución normal, la binomial y la distribución de frecuencia. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos ver el comportamiento del proceso y no sólo el último resultado, y evaluamos qué aprendimos al ordenarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos ver el comportamiento del proceso y no sólo el último resultado, y evaluamos qué aprendimos al ordenarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la tabla de frecuencias del proceso analizado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la tabla de frecuencias del proceso analizado. (Producción)');
-- tema: Organización de datos, variables y tablas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Organizamos los datos del taller en tablas estadísticas, distinguiendo sus variables. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Organizamos los datos del taller en tablas estadísticas, distinguiendo sus variables. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la organización de datos, los tipos de variable y la construcción de tablas estadísticas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la organización de datos, los tipos de variable y la construcción de tablas estadísticas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la tabla clara que cualquiera puede leer, y evaluamos qué aprendimos al organizarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la tabla clara que cualquiera puede leer, y evaluamos qué aprendimos al organizarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos las tablas estadísticas del proceso con su descripción. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos las tablas estadísticas del proceso con su descripción. (Producción)');
-- tema: Representaciones gráficas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Construimos histogramas y polígonos con los datos del control de nuestro proceso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Construimos histogramas y polígonos con los datos del control de nuestro proceso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las representaciones gráficas —histogramas y polígonos— y su lectura. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las representaciones gráficas —histogramas y polígonos— y su lectura. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el gráfico que muestra de un vistazo si el proceso está bajo control, y evaluamos qué aprendimos al construirlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el gráfico que muestra de un vistazo si el proceso está bajo control, y evaluamos qué aprendimos al construirlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe con los gráficos del proceso y su interpretación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='ESTADÍSTICA APLICADA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe con los gráficos del proceso y su interpretación. (Producción)');

-- INDUSTRIA CÁRNICA (6°)
-- tema: Técnicas de faeneo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Observamos o documentamos las técnicas de faeneo aplicadas en un matadero autorizado de la zona. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Observamos o documentamos las técnicas de faeneo aplicadas en un matadero autorizado de la zona. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las técnicas de faeneo y las condiciones sanitarias que exige la norma. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las técnicas de faeneo y las condiciones sanitarias que exige la norma. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el trato digno al animal y las condiciones sanitarias del faeneo, y evaluamos qué aprendimos al documentarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el trato digno al animal y las condiciones sanitarias del faeneo, y evaluamos qué aprendimos al documentarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe del proceso de faeneo observado, con sus condiciones sanitarias. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe del proceso de faeneo observado, con sus condiciones sanitarias. (Producción)');
-- tema: Clasificación y utilización de los cortes de carne
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Identificamos los cortes de carne y determinamos a qué producto conviene cada uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Identificamos los cortes de carne y determinamos a qué producto conviene cada uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la clasificación de los cortes y su utilización en la industria cárnica. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la clasificación de los cortes y su utilización en la industria cárnica. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos aprovechar el animal entero sin desperdicio, y evaluamos qué aprendimos al identificar los cortes. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos aprovechar el animal entero sin desperdicio, y evaluamos qué aprendimos al identificar los cortes. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la lámina de cortes con el producto recomendado para cada uno. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la lámina de cortes con el producto recomendado para cada uno. (Producción)');
-- tema: Materias primas y aditivos permitidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Verificamos los aditivos de un producto cárnico del mercado y los comparamos con lo permitido. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Verificamos los aditivos de un producto cárnico del mercado y los comparamos con lo permitido. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos las materias primas y los aditivos permitidos en la industria cárnica y sus límites. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos las materias primas y los aditivos permitidos en la industria cárnica y sus límites. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos respetar los límites de nitritos y conservantes, que en exceso dañan la salud, y evaluamos qué aprendimos al verificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos respetar los límites de nitritos y conservantes, que en exceso dañan la salud, y evaluamos qué aprendimos al verificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el informe de aditivos con la norma que aplica a cada uno. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA CÁRNICA' and grado='6°'),
       array['0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el informe de aditivos con la norma que aplica a cada uno. (Producción)');

-- MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS (6°)
-- tema: Refrigeración y congelación de la carne
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Refrigeramos y congelamos muestras de carne y evaluamos su estado a los días. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Refrigeramos y congelamos muestras de carne y evaluamos su estado a los días. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la refrigeración y la congelación aplicadas a la carne y sus temperaturas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la refrigeración y la congelación aplicadas a la carne y sus temperaturas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la cadena de frío en un producto que se descompone rápido, y evaluamos qué aprendimos al comparar las muestras. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la cadena de frío en un producto que se descompone rápido, y evaluamos qué aprendimos al comparar las muestras. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe de conservación en frío con sus registros. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe de conservación en frío con sus registros. (Producción)');
-- tema: Deshidratación y productos cocidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un producto cárnico deshidratado y uno cocido, controlando su temperatura interna. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un producto cárnico deshidratado y uno cocido, controlando su temperatura interna. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la deshidratación y la cocción como métodos de conservación de la carne. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la deshidratación y la cocción como métodos de conservación de la carne. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos alcanzar la temperatura interna que elimina el patógeno, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos alcanzar la temperatura interna que elimina el patógeno, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos los productos con su registro de temperatura interna. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos los productos con su registro de temperatura interna. (Producción)');
-- tema: Ahumado
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Ahumamos un producto cárnico y evaluamos el resultado en color, olor y conservación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Ahumamos un producto cárnico y evaluamos el resultado en color, olor y conservación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos el ahumado, sus tipos y su efecto conservante. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos el ahumado, sus tipos y su efecto conservante. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos las técnicas de conservación heredadas, como el charque de nuestras comunidades, y evaluamos qué aprendimos al ahumar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos las técnicas de conservación heredadas, como el charque de nuestras comunidades, y evaluamos qué aprendimos al ahumar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el producto ahumado con su ficha de proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el producto ahumado con su ficha de proceso. (Producción)');
-- tema: Curado
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Curamos una pieza cárnica con las sales permitidas y en las dosis de norma. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Curamos una pieza cárnica con las sales permitidas y en las dosis de norma. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el curado, las sales de cura y sus límites legales. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el curado, las sales de cura y sus límites legales. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la exactitud en la dosis de las sales de cura, donde el exceso es tóxico, y evaluamos qué aprendimos al curar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la exactitud en la dosis de las sales de cura, donde el exceso es tóxico, y evaluamos qué aprendimos al curar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos la pieza curada con su ficha de formulación y dosis. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS' and grado='6°'),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'0929ef99-ad4d-46f1-a6a1-ddc672806208'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos la pieza curada con su ficha de formulación y dosis. (Producción)');

-- PRODUCTOS CÁRNICOS (6°)
-- tema: Productos cárnicos empanizados y crudos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un producto empanizado y uno crudo, controlando su temperatura durante todo el proceso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un producto empanizado y uno crudo, controlando su temperatura durante todo el proceso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los productos cárnicos empanizados y los crudos y sus condiciones de manejo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los productos cárnicos empanizados y los crudos y sus condiciones de manejo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos mantener la cadena de frío durante la elaboración, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos mantener la cadena de frío durante la elaboración, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos los productos envasados con su registro de temperatura. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos los productos envasados con su registro de temperatura. (Producción)');
-- tema: Productos cárnicos cocidos y precocidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un producto cocido y uno precocido verificando su temperatura interna. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un producto cocido y uno precocido verificando su temperatura interna. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los productos cárnicos cocidos y precocidos y sus parámetros de cocción. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los productos cárnicos cocidos y precocidos y sus parámetros de cocción. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el control de la cocción, del que depende la inocuidad del producto, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el control de la cocción, del que depende la inocuidad del producto, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos los productos con su ficha de proceso y control. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos los productos con su ficha de proceso y control. (Producción)');
-- tema: Productos cárnicos curados
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un producto curado aplicando las sales en la dosis permitida. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un producto curado aplicando las sales en la dosis permitida. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los productos cárnicos curados, su formulación y su maduración. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los productos cárnicos curados, su formulación y su maduración. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la paciencia que exige la maduración de un buen producto, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la paciencia que exige la maduración de un buen producto, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el producto curado con su ficha de formulación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el producto curado con su ficha de formulación. (Producción)');
-- tema: Productos desecados, secos o salados
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos charque u otro producto desecado propio de nuestra región y medimos su rendimiento. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos charque u otro producto desecado propio de nuestra región y medimos su rendimiento. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos los productos cárnicos desecados, secos o salados y sus procesos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos los productos cárnicos desecados, secos o salados y sus procesos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el charque como saber de conservación de nuestros pueblos, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el charque como saber de conservación de nuestros pueblos, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el producto desecado con su rendimiento y su costo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS CÁRNICOS' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el producto desecado con su rendimiento y su costo. (Producción)');

-- INDUSTRIA DE AZUCARES (6°)
-- tema: Confitería tipo industrial
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos un producto de confitería controlando la temperatura del jarabe. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos un producto de confitería controlando la temperatura del jarabe. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la confitería tipo industrial y el comportamiento del azúcar según la temperatura. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la confitería tipo industrial y el comportamiento del azúcar según la temperatura. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el control de la temperatura, que define si el producto queda blando o quebradizo, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el control de la temperatura, que define si el producto queda blando o quebradizo, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el producto de confitería envasado con su ficha. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el producto de confitería envasado con su ficha. (Producción)');
-- tema: Dulces
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos dulces con fruta de la región y evaluamos su textura y conservación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos dulces con fruta de la región y evaluamos su textura y conservación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la elaboración de dulces y el papel del azúcar como conservante. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la elaboración de dulces y el papel del azúcar como conservante. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos dar salida a la fruta de temporada en productos que duran, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos dar salida a la fruta de temporada en productos que duran, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos los dulces envasados y rotulados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos los dulces envasados y rotulados. (Producción)');
-- tema: Chicles y gomitas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos gomitas controlando la proporción de gelificante y el tiempo de reposo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos gomitas controlando la proporción de gelificante y el tiempo de reposo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la elaboración de chicles y gomitas y sus gelificantes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la elaboración de chicles y gomitas y sus gelificantes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos conocer la composición de lo que más consumen los niños, y evaluamos qué aprendimos al elaborarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos conocer la composición de lo que más consumen los niños, y evaluamos qué aprendimos al elaborarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos las gomitas con su ficha de formulación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'88963ac8-8de8-4e6e-850f-3d9259443af4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos las gomitas con su ficha de formulación. (Producción)');
-- tema: Marshmello
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos marshmello controlando el batido y la incorporación de aire. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos marshmello controlando el batido y la incorporación de aire. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la elaboración del marshmello y el papel del aireado en su textura. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la elaboración del marshmello y el papel del aireado en su textura. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la precisión en el batido, que decide el resultado final, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la precisión en el batido, que decide el resultado final, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el producto terminado con su evaluación sensorial. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIA DE AZUCARES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el producto terminado con su evaluación sensorial. (Producción)');

-- PRODUCTOS TIPO INDUSTRIALES (6°)
-- tema: Industria de bebidas y tratamiento de agua
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Analizamos el agua del taller y aplicamos el tratamiento que necesita para usarse en bebidas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Analizamos el agua del taller y aplicamos el tratamiento que necesita para usarse en bebidas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la industria de bebidas y los sistemas de tratamiento de agua. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la industria de bebidas y los sistemas de tratamiento de agua. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el agua tratada como base de toda bebida segura, y evaluamos qué aprendimos al analizarla y tratarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el agua tratada como base de toda bebida segura, y evaluamos qué aprendimos al analizarla y tratarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el informe del análisis del agua con el tratamiento aplicado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el informe del análisis del agua con el tratamiento aplicado. (Producción)');
-- tema: Agua embotellada
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Envasamos agua tratada siguiendo el procedimiento de higiene y rotulado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Envasamos agua tratada siguiendo el procedimiento de higiene y rotulado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el proceso de embotellado de agua y sus requisitos sanitarios. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el proceso de embotellado de agua y sus requisitos sanitarios. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la responsabilidad de envasar algo que la gente bebe sin dudar, y evaluamos qué aprendimos al envasarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la responsabilidad de envasar algo que la gente bebe sin dudar, y evaluamos qué aprendimos al envasarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el lote de agua embotellada con su rótulo y registro. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'6a7291f7-f4cc-4e25-8e52-8c93cd4c5a17'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el lote de agua embotellada con su rótulo y registro. (Producción)');
-- tema: Bebidas tipo industriales: gaseosas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos una bebida carbonatada controlando su carbonatación y su acidez. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos una bebida carbonatada controlando su carbonatación y su acidez. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la elaboración de gaseosas, sus ingredientes y su carbonatación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la elaboración de gaseosas, sus ingredientes y su carbonatación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos conocer lo que contiene una gaseosa y su efecto en la salud, y evaluamos qué aprendimos al elaborarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos conocer lo que contiene una gaseosa y su efecto en la salud, y evaluamos qué aprendimos al elaborarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la bebida elaborada con su ficha de formulación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la bebida elaborada con su ficha de formulación. (Producción)');
-- tema: Bebidas tipo industriales: vinos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Seguimos una fermentación controlando su densidad y su temperatura hasta el final del proceso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Seguimos una fermentación controlando su densidad y su temperatura hasta el final del proceso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la elaboración del vino, su fermentación y su control. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la elaboración del vino, su fermentación y su control. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos la tradición vitivinícola de nuestro país y el trabajo que hay detrás de una botella, y evaluamos qué aprendimos al seguir la fermentación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos la tradición vitivinícola de nuestro país y el trabajo que hay detrás de una botella, y evaluamos qué aprendimos al seguir la fermentación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el informe de la fermentación con su curva de densidad. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='PRODUCTOS TIPO INDUSTRIALES' and grado='6°'),
       array['c379b545-8325-4c71-b90b-88c5207bfcb1'::uuid,'a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el informe de la fermentación con su curva de densidad. (Producción)');

-- INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO (6°)
-- tema: Emprendimientos productivos según el contexto
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Identificamos qué materia prima abunda en nuestra comunidad y qué producto se podría elaborar con ella. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO' and grado='6°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Identificamos qué materia prima abunda en nuestra comunidad y qué producto se podría elaborar con ella. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos la generación de emprendimientos productivos a partir de la realidad del contexto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO' and grado='6°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos la generación de emprendimientos productivos a partir de la realidad del contexto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos producir con lo que nuestra tierra da, en vez de copiar lo que se hace en otro lado, y evaluamos qué aprendimos al identificarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO' and grado='6°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos producir con lo que nuestra tierra da, en vez de copiar lo que se hace en otro lado, y evaluamos qué aprendimos al identificarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos la propuesta de emprendimiento con la materia prima de nuestra zona. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO' and grado='6°'),
       array['e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos la propuesta de emprendimiento con la materia prima de nuestra zona. (Producción)');
-- tema: Transformación de alimentos según el contexto educativo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Elaboramos el producto propuesto con los equipos que realmente tiene nuestro taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Elaboramos el producto propuesto con los equipos que realmente tiene nuestro taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos la transformación de alimentos adaptada a los recursos del contexto educativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos la transformación de alimentos adaptada a los recursos del contexto educativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos hacer con lo que hay, que es como empieza todo emprendimiento real, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos hacer con lo que hay, que es como empieza todo emprendimiento real, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el producto terminado con su costo y su propuesta de venta. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO' and grado='6°'),
       array['f5c2d8e3-7b94-4a26-8e37-2d4f6b8c0a71'::uuid,'e4b1c7d2-6a83-4f15-9d26-1c3e5a7b9f60'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el producto terminado con su costo y su propuesta de venta. (Producción)');

-- CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA (6°)
-- tema: Control de calidad y variaciones del producto
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Medimos una característica del producto en varios lotes y observamos cuánto varía. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Medimos una característica del producto en varios lotes y observamos cuánto varía. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos el control de calidad y las variaciones en la calidad del producto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos el control de calidad y las variaciones en la calidad del producto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el producto parejo, que es lo que fideliza al cliente, y evaluamos qué aprendimos al medir la variación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el producto parejo, que es lo que fideliza al cliente, y evaluamos qué aprendimos al medir la variación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos la planilla de control con la variación registrada entre lotes. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos la planilla de control con la variación registrada entre lotes. (Producción)');
-- tema: Herramientas de calidad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Aplicamos el ciclo PDCA y construimos un diagrama de Ishikawa sobre un problema real del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Aplicamos el ciclo PDCA y construimos un diagrama de Ishikawa sobre un problema real del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos las herramientas de calidad: el ciclo PDCA, el diagrama de Pareto y el de Ishikawa. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos las herramientas de calidad: el ciclo PDCA, el diagrama de Pareto y el de Ishikawa. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos buscar la causa del problema en vez de culpar a quien estaba de turno, y evaluamos qué aprendimos al aplicarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos buscar la causa del problema en vez de culpar a quien estaba de turno, y evaluamos qué aprendimos al aplicarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Entregamos el diagrama de causas del problema con el plan de mejora. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Entregamos el diagrama de causas del problema con el plan de mejora. (Producción)');
-- tema: Sistemas de gestión de la calidad y norma ISO 9001
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Revisamos qué exige la ISO 9001 y comprobamos cuánto de eso cumple nuestro taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Revisamos qué exige la ISO 9001 y comprobamos cuánto de eso cumple nuestro taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Estudiamos los sistemas de gestión de la calidad y la norma ISO 9001. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Estudiamos los sistemas de gestión de la calidad y la norma ISO 9001. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos el orden documentado que permite sostener la calidad sin depender de la memoria, y evaluamos qué aprendimos al revisarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos el orden documentado que permite sostener la calidad sin depender de la memoria, y evaluamos qué aprendimos al revisarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Elaboramos el diagnóstico del taller frente a los requisitos de la ISO 9001. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Elaboramos el diagnóstico del taller frente a los requisitos de la ISO 9001. (Producción)');
-- tema: Taller de control de calidad de productos terminados
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Práctica', 'Aplicamos el control de calidad completo a los productos terminados del taller y decidimos su liberación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Práctica' and texto='Aplicamos el control de calidad completo a los productos terminados del taller y decidimos su liberación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Teoría', 'Analizamos el control de calidad de productos terminados según el contexto educativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Teoría' and texto='Analizamos el control de calidad de productos terminados según el contexto educativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Valoración', 'Valoramos no liberar un producto que no cumple, aunque ya esté envasado, y evaluamos qué aprendimos en el control. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Valoración' and texto='Valoramos no liberar un producto que no cumple, aunque ya esté envasado, y evaluamos qué aprendimos en el control. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Transformación de Alimentos', 'Producción', 'Presentamos el acta de liberación de los productos con su control de calidad firmado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Transformación de Alimentos'
         and titulo='CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA' and grado='6°'),
       array['a6d3e9f4-8c05-4b37-9f48-3e5a7c9d1b82'::uuid,'0cbf7798-1b36-41a5-9770-70d05dbcff35'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Transformación de Alimentos'
                      and momento='Producción' and texto='Presentamos el acta de liberación de los productos con su control de calidad firmado. (Producción)');

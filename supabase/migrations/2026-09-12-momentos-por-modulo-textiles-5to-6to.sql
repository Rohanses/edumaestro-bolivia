-- Textiles y Confecciones · Paso 2 · momentos atados a su módulo (5° y 6° año)
-- Receta: docs/RUTA-CARRERA-BTH.md · continúa 2026-09-12-momentos-por-modulo-textiles-4to.sql
--
-- Mismo criterio: hasta cuatro por módulo, uno por tema de primer nivel
-- (agrupando los afines cuando el módulo trae ocho o diez), agrupados por tema y
-- en el mismo orden en los cuatro tipos.
--
-- Se quedan con los momentos del área los tres módulos comunes a las 37
-- carreras: Creatividad e innovación, Modalidades de graduación y Defensa de
-- grado.

-- INTRODUCCIÓN TEXTIL
-- tema: Terminología textil y proceso de la hilatura
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Recorremos el proceso de la hilatura sobre muestras reales y nombramos cada etapa con su término técnico. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Recorremos el proceso de la hilatura sobre muestras reales y nombramos cada etapa con su término técnico. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos la terminología textil y las etapas del proceso de hilatura, de la fibra al hilo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos la terminología textil y las etapas del proceso de hilatura, de la fibra al hilo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos hablar con los términos del oficio para entendernos con cualquier taller, y evaluamos qué aprendimos al recorrer el proceso. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos hablar con los términos del oficio para entendernos con cualquier taller, y evaluamos qué aprendimos al recorrer el proceso. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el glosario textil del curso con la muestra física de cada etapa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el glosario textil del curso con la muestra física de cada etapa. (Producción)');
-- tema: Maquinaria de hilatura
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Identificamos en imágenes y muestras el trabajo de la apertura, el cardado, la peinadora, las mecheras y las continuas de anillos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Identificamos en imágenes y muestras el trabajo de la apertura, el cardado, la peinadora, las mecheras y las continuas de anillos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la apertura, el cardado, la peinadora, las mecheras y las continuas de anillos y qué hace cada máquina con la fibra. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la apertura, el cardado, la peinadora, las mecheras y las continuas de anillos y qué hace cada máquina con la fibra. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el trabajo de quienes operan estas máquinas en las fábricas del país, y evaluamos qué aprendimos al identificar cada etapa. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el trabajo de quienes operan estas máquinas en las fábricas del país, y evaluamos qué aprendimos al identificar cada etapa. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el esquema del proceso industrial de hilatura con la máquina de cada paso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el esquema del proceso industrial de hilatura con la máquina de cada paso. (Producción)');
-- tema: Clasificación de telares y tejidos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Comparamos telares artesanales —cuadrado, circular, vertical y triangular— con muestras de tejido hechas en cada uno. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Comparamos telares artesanales —cuadrado, circular, vertical y triangular— con muestras de tejido hechas en cada uno. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos la clasificación de los telares artesanales e industriales y la de los tejidos plano, punto y no tejidos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos la clasificación de los telares artesanales e industriales y la de los tejidos plano, punto y no tejidos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el telar artesanal de nuestras comunidades como técnica viva y no como pieza de museo, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el telar artesanal de nuestras comunidades como técnica viva y no como pieza de museo, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el muestrario de tejidos con el telar del que proviene cada uno. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el muestrario de tejidos con el telar del que proviene cada uno. (Producción)');
-- tema: Acabados y embellecimiento de prendas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Aplicamos un acabado mecánico y uno químico sobre muestras y comparamos el resultado al tacto y a la vista. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Aplicamos un acabado mecánico y uno químico sobre muestras y comparamos el resultado al tacto y a la vista. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la introducción al acabado, los acabados mecánicos y químicos y el embellecimiento de prendas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la introducción al acabado, los acabados mecánicos y químicos y el embellecimiento de prendas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que el acabado se nota en la prenda que la gente elige comprar, y evaluamos qué aprendimos al comparar las muestras. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que el acabado se nota en la prenda que la gente elige comprar, y evaluamos qué aprendimos al comparar las muestras. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el muestrario de acabados con la ficha del proceso aplicado a cada uno. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el muestrario de acabados con la ficha del proceso aplicado a cada uno. (Producción)');

-- MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO
-- tema: Proporcionalidad y porcentaje
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Resolvemos problemas de razones, proporciones y porcentaje con datos de consumo de tela del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Resolvemos problemas de razones, proporciones y porcentaje con datos de consumo de tela del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos las razones y proporciones, las magnitudes proporcionales, la regla de tres y el porcentaje. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos las razones y proporciones, las magnitudes proporcionales, la regla de tres y el porcentaje. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que el cálculo evita cobrar de menos y perder el trabajo de una semana, y evaluamos qué aprendimos al resolver los problemas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que el cálculo evita cobrar de menos y perder el trabajo de una semana, y evaluamos qué aprendimos al resolver los problemas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el cuadernillo de problemas resueltos con datos reales de nuestro taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el cuadernillo de problemas resueltos con datos reales de nuestro taller. (Producción)');
-- tema: Determinación de costos unitarios y de producción
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Calculamos el costo unitario de una prenda que confeccionamos, sumando tela, avíos, mano de obra y desgaste de máquina. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Calculamos el costo unitario de una prenda que confeccionamos, sumando tela, avíos, mano de obra y desgaste de máquina. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la determinación del costo unitario y del costo de producción en la confección. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la determinación del costo unitario y del costo de producción en la confección. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos poner precio a nuestro trabajo sin regalarlo ni exagerarlo, y evaluamos qué aprendimos al calcular el costo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos poner precio a nuestro trabajo sin regalarlo ni exagerarlo, y evaluamos qué aprendimos al calcular el costo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la hoja de costos de una prenda del taller, con cada componente detallado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la hoja de costos de una prenda del taller, con cada componente detallado. (Producción)');
-- tema: Determinación del punto de equilibrio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Calculamos cuántas prendas hay que vender para cubrir los costos de un taller pequeño de nuestra zona. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Calculamos cuántas prendas hay que vender para cubrir los costos de un taller pequeño de nuestra zona. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el punto de equilibrio y su lectura para una unidad productiva textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el punto de equilibrio y su lectura para una unidad productiva textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos saber desde qué punto un emprendimiento se sostiene, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos saber desde qué punto un emprendimiento se sostiene, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el gráfico del punto de equilibrio de un taller con sus costos reales. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el gráfico del punto de equilibrio de un taller con sus costos reales. (Producción)');
-- tema: Manejo de costos con hojas de cálculo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Armamos en la computadora la hoja de cálculo de costos del taller, con sus fórmulas funcionando. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Armamos en la computadora la hoja de cálculo de costos del taller, con sus fórmulas funcionando. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el manejo de costos en hojas de cálculo y sus aplicaciones en la producción textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el manejo de costos en hojas de cálculo y sus aplicaciones en la producción textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la herramienta que hace el cálculo sin equivocarse cuando cambian los precios, y evaluamos qué aprendimos al armar la hoja. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la herramienta que hace el cálculo sin equivocarse cuando cambian los precios, y evaluamos qué aprendimos al armar la hoja. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la hoja de cálculo de costos del taller, lista para usar con cualquier prenda. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la hoja de cálculo de costos del taller, lista para usar con cualquier prenda. (Producción)');

-- OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN
-- tema: Nomenclatura de las máquinas de confección
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Nombramos y señalamos las partes de cada máquina de confección del taller sobre la máquina misma. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Nombramos y señalamos las partes de cada máquina de confección del taller sobre la máquina misma. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos la nomenclatura de las máquinas de confección y la función de cada una de sus partes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos la nomenclatura de las máquinas de confección y la función de cada una de sus partes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos llamar a cada pieza por su nombre para pedir el repuesto correcto, y evaluamos qué aprendimos al nombrarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos llamar a cada pieza por su nombre para pedir el repuesto correcto, y evaluamos qué aprendimos al nombrarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos la lámina rotulada de cada máquina del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos la lámina rotulada de cada máquina del taller. (Producción)');
-- tema: Calibración de las diferentes máquinas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Calibramos la altura del prensatelas, la presión y el largo de puntada de cada máquina y comprobamos el resultado en la tela. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Calibramos la altura del prensatelas, la presión y el largo de puntada de cada máquina y comprobamos el resultado en la tela. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la calibración de las máquinas de confección y su efecto sobre la costura. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la calibración de las máquinas de confección y su efecto sobre la costura. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el ajuste fino que distingue a quien opera de quien sólo aprieta el pedal, y evaluamos qué aprendimos al calibrar. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el ajuste fino que distingue a quien opera de quien sólo aprieta el pedal, y evaluamos qué aprendimos al calibrar. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la ficha de calibración de cada máquina con los valores que dejamos fijados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la ficha de calibración de cada máquina con los valores que dejamos fijados. (Producción)');
-- tema: Operatividad de las máquinas y elaboración de prendas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Elaboramos una prenda completa pasando por todas las máquinas industriales del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Elaboramos una prenda completa pasando por todas las máquinas industriales del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos la secuencia de operación de las máquinas industriales en la elaboración de una prenda. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos la secuencia de operación de las máquinas industriales en la elaboración de una prenda. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos organizar el trabajo en secuencia como se hace en un taller de verdad, y evaluamos qué aprendimos al elaborar la prenda. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos organizar el trabajo en secuencia como se hace en un taller de verdad, y evaluamos qué aprendimos al elaborar la prenda. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la prenda terminada con la hoja de ruta de las máquinas que intervinieron. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la prenda terminada con la hoja de ruta de las máquinas que intervinieron. (Producción)');
-- tema: Causas de fallas y mantenimiento preventivo y correctivo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Diagnosticamos una máquina que no cose bien, identificamos la causa y aplicamos el mantenimiento que corresponde. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Diagnosticamos una máquina que no cose bien, identificamos la causa y aplicamos el mantenimiento que corresponde. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos las causas de las fallas más frecuentes y la diferencia entre mantenimiento preventivo y correctivo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos las causas de las fallas más frecuentes y la diferencia entre mantenimiento preventivo y correctivo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el mantenimiento preventivo que evita parar la producción, y evaluamos qué aprendimos al diagnosticar la falla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el mantenimiento preventivo que evita parar la producción, y evaluamos qué aprendimos al diagnosticar la falla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el plan de mantenimiento preventivo del taller con su calendario y sus responsables. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el plan de mantenimiento preventivo del taller con su calendario y sus responsables. (Producción)');

-- OFIMÁTICA APLICADA
-- tema: Procesadores de texto
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Redactamos en el procesador de texto la ficha técnica de una prenda del taller, con su formato y sus tablas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Redactamos en el procesador de texto la ficha técnica de una prenda del taller, con su formato y sus tablas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos las herramientas del procesador de texto aplicadas a la documentación técnica. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos las herramientas del procesador de texto aplicadas a la documentación técnica. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos presentar el trabajo de forma que cualquiera pueda leerlo, y evaluamos qué aprendimos al armar la ficha. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos presentar el trabajo de forma que cualquiera pueda leerlo, y evaluamos qué aprendimos al armar la ficha. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la ficha técnica de la prenda, con formato profesional. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la ficha técnica de la prenda, con formato profesional. (Producción)');
-- tema: Hojas de cálculo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Armamos la planilla de producción del taller con fórmulas que suman cantidades y costos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Armamos la planilla de producción del taller con fórmulas que suman cantidades y costos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos las hojas de cálculo y sus funciones aplicadas al control de producción textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos las hojas de cálculo y sus funciones aplicadas al control de producción textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el control que da tener los números al día, y evaluamos qué aprendimos al armar la planilla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el control que da tener los números al día, y evaluamos qué aprendimos al armar la planilla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la planilla de producción del taller funcionando con datos reales. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la planilla de producción del taller funcionando con datos reales. (Producción)');
-- tema: Presentaciones multimedia
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Preparamos una presentación con las fotos del proceso y del producto de nuestro taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Preparamos una presentación con las fotos del proceso y del producto de nuestro taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos la construcción de presentaciones multimedia para mostrar un producto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos la construcción de presentaciones multimedia para mostrar un producto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos saber mostrar lo que hacemos, porque un buen producto mal presentado no se vende, y evaluamos qué aprendimos al prepararla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos saber mostrar lo que hacemos, porque un buen producto mal presentado no se vende, y evaluamos qué aprendimos al prepararla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Exponemos la presentación del taller ante el curso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Exponemos la presentación del taller ante el curso. (Producción)');
-- tema: Aplicaciones de la ofimática
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Resolvemos una tarea real del taller —un pedido, una cotización— usando la herramienta ofimática que corresponda. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Resolvemos una tarea real del taller —un pedido, una cotización— usando la herramienta ofimática que corresponda. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos las aplicaciones de la ofimática en la gestión de un emprendimiento textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos las aplicaciones de la ofimática en la gestión de un emprendimiento textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos elegir la herramienta adecuada en vez de hacerlo todo a mano, y evaluamos qué aprendimos al resolver la tarea. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos elegir la herramienta adecuada en vez de hacerlo todo a mano, y evaluamos qué aprendimos al resolver la tarea. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la cotización y el registro del pedido, elaborados con herramientas ofimáticas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la cotización y el registro del pedido, elaborados con herramientas ofimáticas. (Producción)');

-- DISEÑO DE MODAS Y SOFTWARE TEXTIL
-- tema: Diseño de moda y anatomía del cuerpo humano
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Dibujamos la figura humana con sus proporciones y sobre ella bocetamos un diseño propio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Dibujamos la figura humana con sus proporciones y sobre ella bocetamos un diseño propio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos los principios del diseño de moda y la anatomía del cuerpo humano aplicada al figurín. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos los principios del diseño de moda y la anatomía del cuerpo humano aplicada al figurín. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos diseñar para los cuerpos reales de nuestra gente y no para un molde ajeno, y evaluamos qué aprendimos al dibujar la figura. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos diseñar para los cuerpos reales de nuestra gente y no para un molde ajeno, y evaluamos qué aprendimos al dibujar la figura. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la lámina con la figura humana proporcionada y el diseño propuesto. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la lámina con la figura humana proporcionada y el diseño propuesto. (Producción)');
-- tema: Teoría de la moda, luz y sombra
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Aplicamos luz y sombra a nuestro figurín para que la caída de la tela se note en el dibujo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Aplicamos luz y sombra a nuestro figurín para que la caída de la tela se note en el dibujo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la teoría de la moda y la teoría de luz y sombra en la representación de prendas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la teoría de la moda y la teoría de luz y sombra en la representación de prendas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el dibujo que comunica cómo caerá la tela antes de cortarla, y evaluamos qué aprendimos al aplicar luz y sombra. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el dibujo que comunica cómo caerá la tela antes de cortarla, y evaluamos qué aprendimos al aplicar luz y sombra. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos el figurín terminado con volumen y caída representados. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos el figurín terminado con volumen y caída representados. (Producción)');
-- tema: Técnicas para el diseño de colores
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Componemos tres combinaciones de color para una misma prenda y las comparamos sobre la tela real. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Componemos tres combinaciones de color para una misma prenda y las comparamos sobre la tela real. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos las técnicas para el diseño de colores y su efecto en una colección. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos las técnicas para el diseño de colores y su efecto en una colección. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos los colores de nuestra región como identidad de lo que producimos, y evaluamos qué aprendimos al componer las combinaciones. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos los colores de nuestra región como identidad de lo que producimos, y evaluamos qué aprendimos al componer las combinaciones. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la carta de color de nuestra colección con las telas que la realizan. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la carta de color de nuestra colección con las telas que la realizan. (Producción)');
-- tema: Software textil: bordado, patronaje y procesos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Trabajamos en la computadora con el programa de patronaje y con el de bordado computarizado sobre un diseño propio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'250baf36-3403-4598-97df-b5fb04248bc6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Trabajamos en la computadora con el programa de patronaje y con el de bordado computarizado sobre un diseño propio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos los programas de bordado computarizado, de patronaje y de procesos textiles y qué resuelve cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'250baf36-3403-4598-97df-b5fb04248bc6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos los programas de bordado computarizado, de patronaje y de procesos textiles y qué resuelve cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la herramienta digital como apoyo del oficio y no como reemplazo de la mano, y evaluamos qué aprendimos al usar los programas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'250baf36-3403-4598-97df-b5fb04248bc6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la herramienta digital como apoyo del oficio y no como reemplazo de la mano, y evaluamos qué aprendimos al usar los programas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos el patrón digitalizado y el diseño de bordado listos para producción. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'250baf36-3403-4598-97df-b5fb04248bc6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos el patrón digitalizado y el diseño de bordado listos para producción. (Producción)');

-- TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS
-- tema: Técnicas y material de laboratorio
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Reconocemos el material de laboratorio, lo ordenamos y practicamos su manipulación segura. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Reconocemos el material de laboratorio, lo ordenamos y practicamos su manipulación segura. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos las técnicas de laboratorio y el material que se usa en el análisis textil. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos las técnicas de laboratorio y el material que se usa en el análisis textil. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el orden y la seguridad en el laboratorio como cuidado de todo el grupo, y evaluamos qué aprendimos al manipular el material. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el orden y la seguridad en el laboratorio como cuidado de todo el grupo, y evaluamos qué aprendimos al manipular el material. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el inventario del laboratorio con el uso y el cuidado de cada material. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el inventario del laboratorio con el uso y el cuidado de cada material. (Producción)');
-- tema: Medición de volúmenes y técnicas de pipeteo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Medimos volúmenes con probeta y pipeta hasta lograr la medida exacta, repitiendo la técnica de pipeteo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Medimos volúmenes con probeta y pipeta hasta lograr la medida exacta, repitiendo la técnica de pipeteo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la medición correcta de los volúmenes y las técnicas de pipeteo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la medición correcta de los volúmenes y las técnicas de pipeteo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la exactitud, porque una medida mal tomada arruina todo el análisis, y evaluamos qué aprendimos al pipetear. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la exactitud, porque una medida mal tomada arruina todo el análisis, y evaluamos qué aprendimos al pipetear. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la hoja de mediciones con los volúmenes obtenidos y su margen de error. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la hoja de mediciones con los volúmenes obtenidos y su margen de error. (Producción)');
-- tema: Análisis y clasificación de fibras
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Analizamos muestras de fibra y las clasificamos en naturales y manufacturadas según lo observado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Analizamos muestras de fibra y las clasificamos en naturales y manufacturadas según lo observado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el análisis de fibra y la clasificación entre fibras naturales y manufacturadas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el análisis de fibra y la clasificación entre fibras naturales y manufacturadas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos reconocer la fibra real de lo que compramos, que es lo que defiende al consumidor, y evaluamos qué aprendimos al clasificarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos reconocer la fibra real de lo que compramos, que es lo que defiende al consumidor, y evaluamos qué aprendimos al clasificarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el muestrario de fibras analizado, con el resultado de cada prueba. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el muestrario de fibras analizado, con el resultado de cada prueba. (Producción)');
-- tema: Análisis de combustión y análisis cualitativo
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Realizamos la prueba de combustión sobre muestras de fibra y registramos olor, llama y residuo de cada una. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Realizamos la prueba de combustión sobre muestras de fibra y registramos olor, llama y residuo de cada una. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la prueba de combustión y el análisis cualitativo para identificar fibras. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la prueba de combustión y el análisis cualitativo para identificar fibras. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la prudencia al trabajar con fuego y reactivos en el laboratorio, y evaluamos qué aprendimos en las pruebas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la prudencia al trabajar con fuego y reactivos en el laboratorio, y evaluamos qué aprendimos en las pruebas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la tabla de identificación de fibras con el resultado de la combustión de cada muestra. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la tabla de identificación de fibras con el resultado de la combustión de cada muestra. (Producción)');

-- PRE TRATAMIENTO TEXTIL
-- tema: Introducción al pre tratamiento
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Observamos telas crudas y tratadas, y comparamos cómo absorben el agua unas y otras. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Observamos telas crudas y tratadas, y comparamos cómo absorben el agua unas y otras. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos qué es el pre tratamiento textil y por qué la tela cruda no admite bien el teñido. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos qué es el pre tratamiento textil y por qué la tela cruda no admite bien el teñido. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos entender el porqué de cada proceso antes de ejecutarlo, y evaluamos qué aprendimos al comparar las telas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos entender el porqué de cada proceso antes de ejecutarlo, y evaluamos qué aprendimos al comparar las telas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el informe comparativo entre tela cruda y tela pre tratada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el informe comparativo entre tela cruda y tela pre tratada. (Producción)');
-- tema: Pre tratamiento del algodón y de la lana
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Aplicamos el pre tratamiento que corresponde a una muestra de algodón y a una de lana, y registramos las diferencias. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Aplicamos el pre tratamiento que corresponde a una muestra de algodón y a una de lana, y registramos las diferencias. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el pre tratamiento del algodón y el de la lana y por qué cada fibra pide un proceso distinto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el pre tratamiento del algodón y el de la lana y por qué cada fibra pide un proceso distinto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el cuidado de la lana de nuestros rebaños, que un mal proceso arruina, y evaluamos qué aprendimos al tratar cada fibra. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el cuidado de la lana de nuestros rebaños, que un mal proceso arruina, y evaluamos qué aprendimos al tratar cada fibra. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos las muestras tratadas con la ficha del proceso aplicado a cada fibra. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos las muestras tratadas con la ficha del proceso aplicado a cada fibra. (Producción)');
-- tema: Cálculos y variables del proceso
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Calculamos las cantidades del baño y controlamos temperatura, tiempo y pH durante todo el proceso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Calculamos las cantidades del baño y controlamos temperatura, tiempo y pH durante todo el proceso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos los cálculos generales del pre tratamiento y las variables a controlar: temperatura, tiempo y pH. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos los cálculos generales del pre tratamiento y las variables a controlar: temperatura, tiempo y pH. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el registro constante de las variables, sin el cual el resultado no se puede repetir, y evaluamos qué aprendimos al controlarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el registro constante de las variables, sin el cual el resultado no se puede repetir, y evaluamos qué aprendimos al controlarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la planilla de control del proceso con sus mediciones en cada etapa. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la planilla de control del proceso con sus mediciones en cada etapa. (Producción)');
-- tema: Descruce, blanqueo y lavado de fibras proteicas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Realizamos el descruce y blanqueo de una muestra y el lavado de una fibra proteica, con los productos y auxiliares que corresponden. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Realizamos el descruce y blanqueo de una muestra y el lavado de una fibra proteica, con los productos y auxiliares que corresponden. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el descruce y blanqueo químico, el lavado de fibras proteicas y los productos auxiliares empleados. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el descruce y blanqueo químico, el lavado de fibras proteicas y los productos auxiliares empleados. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el manejo responsable de los químicos que después salen con el agua del taller, y evaluamos qué aprendimos en los dos procesos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el manejo responsable de los químicos que después salen con el agua del taller, y evaluamos qué aprendimos en los dos procesos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos las muestras blanqueadas y lavadas con la ficha de productos, dosis y disposición de los residuos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL'),
       array['c2f8d5b3-4a67-4e92-8b31-6d9f8e1b2a44'::uuid,'b1e7c4a2-3f56-4d81-9a20-5c8e7d0a1f33'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos las muestras blanqueadas y lavadas con la ficha de productos, dosis y disposición de los residuos. (Producción)');

-- PATRONAJE ESCALONADO Y SOFTWARE TEXTIL
-- tema: Patronaje escalonado de prendas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Escalamos el patrón base de una prenda a tres tallas y comprobamos las medidas en cada una. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Escalamos el patrón base de una prenda a tres tallas y comprobamos las medidas en cada una. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el patronaje escalonado y las reglas de progresión entre tallas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el patronaje escalonado y las reglas de progresión entre tallas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que escalar bien es lo que permite vestir a toda una familia con el mismo diseño, y evaluamos qué aprendimos al escalar el patrón. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que escalar bien es lo que permite vestir a toda una familia con el mismo diseño, y evaluamos qué aprendimos al escalar el patrón. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos el juego de patrones escalado en tres tallas, verificado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos el juego de patrones escalado en tres tallas, verificado. (Producción)');
-- tema: Transformación de patrones según tendencias
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Transformamos un patrón base en un modelo nuevo siguiendo una tendencia y una temporada elegidas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Transformamos un patrón base en un modelo nuevo siguiendo una tendencia y una temporada elegidas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la transformación de patrones según el diseño, las tendencias, las temporadas y los estilos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la transformación de patrones según el diseño, las tendencias, las temporadas y los estilos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la creatividad que parte de una base bien hecha, y evaluamos qué aprendimos al transformar el patrón. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la creatividad que parte de una base bien hecha, y evaluamos qué aprendimos al transformar el patrón. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el patrón transformado junto al diseño que lo originó. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el patrón transformado junto al diseño que lo originó. (Producción)');
-- tema: Software textil
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Digitalizamos nuestro patrón en el software textil y lo escalamos en el programa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'250baf36-3403-4598-97df-b5fb04248bc6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Digitalizamos nuestro patrón en el software textil y lo escalamos en el programa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el software textil —Corel Draw, Wilcom, Virtual Fashion, Illustrator— y qué resuelve cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'250baf36-3403-4598-97df-b5fb04248bc6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el software textil —Corel Draw, Wilcom, Virtual Fashion, Illustrator— y qué resuelve cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la herramienta que guarda el patrón sin que se pierda ni se deforme, y evaluamos qué aprendimos al digitalizarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'250baf36-3403-4598-97df-b5fb04248bc6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la herramienta que guarda el patrón sin que se pierda ni se deforme, y evaluamos qué aprendimos al digitalizarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos el archivo del patrón digitalizado y escalado, listo para imprimir. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL'),
       array['d3a9e6c4-5b78-4f03-9c42-7e0a9f2c3b55'::uuid,'250baf36-3403-4598-97df-b5fb04248bc6'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos el archivo del patrón digitalizado y escalado, listo para imprimir. (Producción)');

-- CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO
-- tema: Toma de medidas y revisión de tallas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Tomamos las medidas reales de una persona de la comunidad y las contrastamos con la tabla de tallas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Tomamos las medidas reales de una persona de la comunidad y las contrastamos con la tabla de tallas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos la toma de medidas y la revisión de tallas para la confección a medida. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos la toma de medidas y la revisión de tallas para la confección a medida. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos medir a la persona real en vez de suponer su talla, y evaluamos qué aprendimos al tomar las medidas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos medir a la persona real en vez de suponer su talla, y evaluamos qué aprendimos al tomar las medidas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos la ficha de medidas del cliente, firmada y verificada. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos la ficha de medidas del cliente, firmada y verificada. (Producción)');
-- tema: Aplicación de patrones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Aplicamos el patrón sobre la tela cuidando el hilo, el sentido y el aprovechamiento del material. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Aplicamos el patrón sobre la tela cuidando el hilo, el sentido y el aprovechamiento del material. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos la aplicación de patrones sobre la tela y el trazado que aprovecha el material. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos la aplicación de patrones sobre la tela y el trazado que aprovecha el material. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el trazo que ahorra tela, porque la tela cuesta y el desperdicio se paga, y evaluamos qué aprendimos al aplicar el patrón. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el trazo que ahorra tela, porque la tela cuesta y el desperdicio se paga, y evaluamos qué aprendimos al aplicar el patrón. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos el tendido trazado con su cálculo de consumo de tela. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['250baf36-3403-4598-97df-b5fb04248bc6'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos el tendido trazado con su cálculo de consumo de tela. (Producción)');
-- tema: Cortado y unión de las piezas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Cortamos las piezas y las unimos siguiendo la secuencia de armado de la prenda. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Cortamos las piezas y las unimos siguiendo la secuencia de armado de la prenda. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos el cortado y la secuencia de unión de las piezas de una prenda. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos el cortado y la secuencia de unión de las piezas de una prenda. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos que un corte apurado no tiene arreglo, y evaluamos qué aprendimos al cortar y unir. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos que un corte apurado no tiene arreglo, y evaluamos qué aprendimos al cortar y unir. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la prenda armada, lista para su acabado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la prenda armada, lista para su acabado. (Producción)');
-- tema: Acabado de la prenda y control de calidad
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Damos el acabado final a la prenda y aplicamos la lista de control de calidad antes de entregarla. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Damos el acabado final a la prenda y aplicamos la lista de control de calidad antes de entregarla. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos el proceso de acabado y los puntos de control de calidad de una prenda terminada. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos el proceso de acabado y los puntos de control de calidad de una prenda terminada. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos entregar a la comunidad un trabajo del que podamos responder, y evaluamos qué aprendimos en el control de calidad. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos entregar a la comunidad un trabajo del que podamos responder, y evaluamos qué aprendimos en el control de calidad. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la prenda confeccionada a medida, con su control de calidad firmado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO'),
       array['cb848688-102a-47a5-adb3-b496adfab20c'::uuid,'f6577ba1-6d01-46e4-8e8a-b7652cd70c28'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la prenda confeccionada a medida, con su control de calidad firmado. (Producción)');

-- TEJIDO DE PUNTO
-- tema: Tipos de punto
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Tejemos muestras de los distintos tipos de punto y las comparamos en elasticidad y caída. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Tejemos muestras de los distintos tipos de punto y las comparamos en elasticidad y caída. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos los tipos de punto del tejido y el comportamiento de cada uno en la prenda. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos los tipos de punto del tejido y el comportamiento de cada uno en la prenda. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos el saber tejer que se transmite en nuestras familias, y evaluamos qué aprendimos al comparar las muestras. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos el saber tejer que se transmite en nuestras familias, y evaluamos qué aprendimos al comparar las muestras. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Elaboramos el muestrario de tipos de punto con su ficha técnica. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Elaboramos el muestrario de tipos de punto con su ficha técnica. (Producción)');
-- tema: Puntos calados, tusch y con diseños
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Tejemos muestras de punto calado, punto tusch y punto con diseño siguiendo su gráfico. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Tejemos muestras de punto calado, punto tusch y punto con diseño siguiendo su gráfico. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos los puntos calados, los puntos tusch y los puntos con diseños y su lectura en gráfico. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos los puntos calados, los puntos tusch y los puntos con diseños y su lectura en gráfico. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la concentración que exige seguir un gráfico sin perder la cuenta, y evaluamos qué aprendimos al tejerlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la concentración que exige seguir un gráfico sin perder la cuenta, y evaluamos qué aprendimos al tejerlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos las muestras de punto calado, tusch y con diseño, con su gráfico al lado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos las muestras de punto calado, tusch y con diseño, con su gráfico al lado. (Producción)');
-- tema: Tipos de guardas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Tejemos guardas simples aplicando los motivos de nuestra región. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Tejemos guardas simples aplicando los motivos de nuestra región. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Estudiamos los tipos de guarda y el significado de los motivos en el tejido de nuestras culturas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Estudiamos los tipos de guarda y el significado de los motivos en el tejido de nuestras culturas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la guarda como escritura de nuestros pueblos y no como adorno, y evaluamos qué aprendimos al tejerla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la guarda como escritura de nuestros pueblos y no como adorno, y evaluamos qué aprendimos al tejerla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Presentamos la muestra de guardas con el significado de los motivos elegidos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Presentamos la muestra de guardas con el significado de los motivos elegidos. (Producción)');
-- tema: Cuellos, sisas y elaboración de prendas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Práctica', 'Tejemos cuellos y sisas de distintos tipos y armamos con ellos una prenda completa. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Práctica' and texto='Tejemos cuellos y sisas de distintos tipos y armamos con ellos una prenda completa. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Teoría', 'Analizamos los tipos de cuello y de sisa y la elaboración de prendas tejidas de acuerdo al contexto. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Teoría' and texto='Analizamos los tipos de cuello y de sisa y la elaboración de prendas tejidas de acuerdo al contexto. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Valoración', 'Valoramos la prenda terminada que abriga de verdad a alguien de nuestra comunidad, y evaluamos qué aprendimos al armarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Valoración' and texto='Valoramos la prenda terminada que abriga de verdad a alguien de nuestra comunidad, y evaluamos qué aprendimos al armarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Textiles y Confecciones', 'Producción', 'Entregamos la prenda tejida terminada, con su ficha de punto, medidas y material. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO'),
       array['f301ef07-ba49-40fd-8b82-6b2d6175bd65'::uuid,'0449850c-ccce-4e7d-968d-ef4e1e7d7ce7'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Textiles y Confecciones'
                      and momento='Producción' and texto='Entregamos la prenda tejida terminada, con su ficha de punto, medidas y material. (Producción)');

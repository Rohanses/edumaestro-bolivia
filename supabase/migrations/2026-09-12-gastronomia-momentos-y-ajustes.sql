-- Gastronomía · Pasos 1 (ajustes), 2 y 3
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- La carrera ya tenía el desglose numerado, sus 9 objetivos y sus 3 perfiles,
-- pero NINGUNO de sus momentos estaba atado a un módulo: los 40 eran del área.
--
-- ⚠️ EL MÓDULO DE 3° NO SE TOCA. «LA MERIENDA ESCOLAR COMO PRIMER SERVICIO DE
-- COCINA» (BTH · Gastronomía · 3°) es una de las seis marcas anti-plagio
-- sembradas a propósito en grados que el selector no ofrece, y está registrada
-- en `marcas_catalogo`. Parece un módulo a medio hacer y no lo es.

-- ── Paso 1 · dos numeraciones que impedían abrir bien el módulo ─────────────
-- No se cambia ni un enunciado: sólo el número que los ordena, porque de él
-- depende de qué tema cuelga cada cosa cuando el módulo se abre.

-- (a) INFORMÁTICA: el PDF REINICIA la numeración al cambiar de página (pág. 20),
-- así que el módulo tenía 1,2,3 y otra vez 1,2,3. Los tres últimos pasan a 4,5,6.
-- Se reescribe el desglose ENTERO con la numeración corrida. Aquí se intentó
-- primero con regexp_replace sobre los subniveles y salió mal: «• 1\.1\.» casa
-- también con «1.1. Procesadores de texto», del PRIMER bloque, y lo dejó como
-- «4.1. Procesadores de texto». Con los enunciados escritos no hay sorpresa.
-- Los enunciados son exactamente los del PDF; sólo cambia el número que ordena.
update cat_contenidos set descripcion = '• 1. OFIMÁTICA APLICADA
• 1.1. Procesadores de texto
• 1.2. Hojas de cálculo
• 1.3. Presentaciones multimedia
• 1.4. Aplicaciones de la ofimática aplicado a la gastronomía
• 2. MICROSOFT EXCEL APLICADO A LA GASTRONOMÍA
• 2.1. Fórmulas
• 2.2. Operadores aritméticos
• 2.3. Prioridad de los operadores
• 2.4. Fórmulas con funciones
• 2.5. Cálculo de ingredientes y cantidades con Excel
• 2.6. Elaboración de los gastos por mes
• 2.7. Documentos con Excel aplicados a la gastronomía
• 3. GRÁFICOS E IMÁGENES EN LA ELABORACIÓN DE MENÚS
• 3.1. Edición de gráficos utilizando aplicaciones
• 3.1.1. Publisher
• 3.1.2. Microsoft Paint
• 3.1.3. Corel Draw
• 3.1.4. Photoshop
• 4. FORMATO, VISTA E IMPRESIÓN DE PUBLICACIONES
• 4.1. Formato y estilo de una publicación
• 4.1.1. Márgenes orientación tamaño
• 4.1.2. Encabezado y pie de página
• 4.1.3. Bordes
• 4.1.4. Modificación de bordes
• 5. USO DE APLICACIONES AUDIO VISUALES Y DE EDICIÓN
• 5.1. Edición de fotografías e imágenes
• 5.2. Edición de videos
• 6. USO DE PLATAFORMAS VIRTUALES
• 6.1. Herramientas de almacenamiento en la nube
• 6.2. Herramientas de mensajería
• 6.3. Herramientas de trabajo colaborativo
• 6.4. Herramientas para video conferencias'
 where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA';

-- (b) TÉCNICAS CULINARIAS I: el PDF numera los cinco alimentos como «1.3 … 1.7»
-- DEBAJO de «2. CLASIFICACIÓN DE LOS ALIMENTOS» (comprobado en la pág. 19). Es
-- un error del documento, y no es cosmético: así colgaban del tema 1 y al
-- maestro le aparecían las hortalizas dentro de «Historia de la gastronomía».
update cat_contenidos
   set descripcion = replace(replace(replace(replace(replace(descripcion,
         '• 1.3. Hortalizas', '• 2.1. Hortalizas'),
         '• 1.4. Tubérculos', '• 2.2. Tubérculos'),
         '• 1.5. Legumbres', '• 2.3. Legumbres'),
         '• 1.6. Cereales', '• 2.4. Cereales'),
         '• 1.7. Frutas', '• 2.5. Frutas')
 where nivel='BTH' and area='Gastronomía'
   and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I';

-- ── Paso 3c · recursos duplicados ───────────────────────────────────────────
-- El mismo material escrito dos veces acababa en semanas distintas del mismo
-- PDC. Se borran sólo los que no referencia ningún momento (aquí, ninguno los
-- referencia todavía: los momentos por módulo se crean más abajo).
insert into cat_recursos_didacticos (id, nivel, area, titulo, tipo)
select 'e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid, 'BTH', 'Gastronomía',
       'Computadora con hoja de cálculo y editor de imágenes', 'digital'
 where not exists (select 1 from cat_recursos_didacticos r
                    where r.nivel='BTH' and r.area='Gastronomía'
                      and r.titulo='Computadora con hoja de cálculo y editor de imágenes');

delete from cat_recursos_didacticos r
 where r.nivel='BTH' and r.area='Gastronomía'
   and r.titulo in ('Indumentaria de cocina y elementos de higiene',
                    'Insumos de temporada del mercado local',
                    'Menaje y utensilios de cocina del taller',
                    'Fichas de receta y costeo')
   and not exists (select 1 from cat_momentos_formativos m where m.recursos_ids @> array[r.id]);

-- ── Paso 3a y 3b · momentos del área: duplicados y etiqueta ──────────────────
delete from cat_momentos_formativos m
 where m.nivel='BTH' and m.area='Gastronomía' and m.contenido_id is null
   and m.ctid <> (select min(m2.ctid) from cat_momentos_formativos m2
                   where m2.nivel=m.nivel and m2.area=m.area and m2.contenido_id is null
                     and m2.momento=m.momento and m2.texto=m.texto);

update cat_momentos_formativos
   set texto = texto || case when texto ~ '\.\s*$' then '' else '.' end || ' (' || momento || ')'
 where nivel='BTH' and area='Gastronomía'
   and texto !~ '\((Práctica|Teoría|Valoración|Producción)\)\s*\.?\s*$';

-- ── Paso 2 · momentos atados a su módulo ────────────────────────────────────
-- Los dos «Taller de modalidad de graduación» se quedan sin momentos propios:
-- caen a los del área, que son varios y rotan. (Ver la lección de Contaduría:
-- UN SOLO momento propio es peor que ninguno.)

-- INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE
-- tema: Seguridad y salud ocupacional en la cocina
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Recorremos la cocina del taller con una lista de verificación y señalamos los riesgos: fuego, aceite caliente, filos y pisos mojados. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid,'28925f38-051e-4afe-9bbe-e6599464256e'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Recorremos la cocina del taller con una lista de verificación y señalamos los riesgos: fuego, aceite caliente, filos y pisos mojados. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la norma ISO 45001, la manipulación de alimentos y los tipos de contaminación directa y cruzada. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid,'28925f38-051e-4afe-9bbe-e6599464256e'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la norma ISO 45001, la manipulación de alimentos y los tipos de contaminación directa y cruzada. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos que la seguridad de la cocina es un acuerdo de todo el equipo, y evaluamos qué aprendimos al revisar cada puesto. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid,'28925f38-051e-4afe-9bbe-e6599464256e'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos que la seguridad de la cocina es un acuerdo de todo el equipo, y evaluamos qué aprendimos al revisar cada puesto. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Elaboramos el mapa de riesgos de la cocina con su señalización y su código de colores. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid,'28925f38-051e-4afe-9bbe-e6599464256e'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Elaboramos el mapa de riesgos de la cocina con su señalización y su código de colores. (Producción)');
-- tema: Buenas prácticas de manufactura
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Aplicamos la lista de verificación de BPM a la cocina del taller y anotamos qué cumple y qué no. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Aplicamos la lista de verificación de BPM a la cocina del taller y anotamos qué cumple y qué no. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos las BPM: infraestructura, materias primas, personal, equipos, desechos, plagas y transporte. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos las BPM: infraestructura, materias primas, personal, equipos, desechos, plagas y transporte. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos que las BPM existen para que nadie se enferme con lo que cocinamos, y evaluamos qué aprendimos al evaluarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos que las BPM existen para que nadie se enferme con lo que cocinamos, y evaluamos qué aprendimos al evaluarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el informe de cumplimiento de BPM de la cocina con sus observaciones. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el informe de cumplimiento de BPM de la cocina con sus observaciones. (Producción)');
-- tema: Infraestructura y uso eficiente de energías
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Revisamos las instalaciones de gas, agua y electricidad de la cocina y comprobamos campanas y extractores. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Revisamos las instalaciones de gas, agua y electricidad de la cocina y comprobamos campanas y extractores. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos las instalaciones hidráulicas, de gas y eléctricas y su uso eficiente en una cocina. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos las instalaciones hidráulicas, de gas y eléctricas y su uso eficiente en una cocina. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el uso cuidadoso del gas, que es riesgo y es gasto de la familia, y evaluamos qué aprendimos al revisarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el uso cuidadoso del gas, que es riesgo y es gasto de la familia, y evaluamos qué aprendimos al revisarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Elaboramos la ficha de verificación de instalaciones de la cocina. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Elaboramos la ficha de verificación de instalaciones de la cocina. (Producción)');
-- tema: Primeros auxilios en la cocina
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Simulamos una quemadura y un corte en la cocina y aplicamos la atención que corresponde. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Simulamos una quemadura y un corte en la cocina y aplicamos la atención que corresponde. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos los principios de actuación en primeros auxilios y los riesgos propios del trabajo en cocina. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos los principios de actuación en primeros auxilios y los riesgos propios del trabajo en cocina. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el cuidado de la vida como primer deber de la cocina, y evaluamos qué aprendimos en la simulación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el cuidado de la vida como primer deber de la cocina, y evaluamos qué aprendimos en la simulación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Armamos el botiquín de la cocina con su cartilla de atención de quemaduras y cortes. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Armamos el botiquín de la cocina con su cartilla de atención de quemaduras y cortes. (Producción)');

-- INFORMÁTICA APLICADA A LA GASTRONOMÍA
-- tema: Ofimática aplicada a la gastronomía
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Redactamos en el procesador de texto la ficha de una receta con su formato y su tabla de ingredientes. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Redactamos en el procesador de texto la ficha de una receta con su formato y su tabla de ingredientes. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos las herramientas de ofimática aplicadas a la documentación de una cocina. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos las herramientas de ofimática aplicadas a la documentación de una cocina. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos dejar las recetas escritas para que cualquiera del equipo pueda repetirlas, y evaluamos qué aprendimos al redactarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos dejar las recetas escritas para que cualquiera del equipo pueda repetirlas, y evaluamos qué aprendimos al redactarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el recetario del curso con formato uniforme. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el recetario del curso con formato uniforme. (Producción)');
-- tema: Excel aplicado a la gastronomía
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Armamos en la hoja de cálculo el costeo de un menú con fórmulas que recalculan solas al cambiar un precio. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Armamos en la hoja de cálculo el costeo de un menú con fórmulas que recalculan solas al cambiar un precio. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos las fórmulas, los operadores y las funciones aplicadas al cálculo de ingredientes y gastos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos las fórmulas, los operadores y las funciones aplicadas al cálculo de ingredientes y gastos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la planilla que avisa cuándo un plato dejó de ser rentable, y evaluamos qué aprendimos al armarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la planilla que avisa cuándo un plato dejó de ser rentable, y evaluamos qué aprendimos al armarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos la planilla de costeo del menú funcionando con precios reales del mercado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos la planilla de costeo del menú funcionando con precios reales del mercado. (Producción)');
-- tema: Gráficos e imágenes en la elaboración de menús
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Diseñamos la carta de nuestro menú editando imágenes de los platos que preparamos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Diseñamos la carta de nuestro menú editando imágenes de los platos que preparamos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la edición de gráficos e imágenes y las aplicaciones que se usan para ello. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la edición de gráficos e imágenes y las aplicaciones que se usan para ello. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la presentación que hace que alguien elija nuestro plato, y evaluamos qué aprendimos al diseñar la carta. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la presentación que hace que alguien elija nuestro plato, y evaluamos qué aprendimos al diseñar la carta. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos la carta del menú impresa y lista para usar. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos la carta del menú impresa y lista para usar. (Producción)');
-- tema: Plataformas virtuales y edición audiovisual
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Grabamos y editamos un video corto de una preparación y lo compartimos en una carpeta del curso. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Grabamos y editamos un video corto de una preparación y lo compartimos en una carpeta del curso. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos la edición de fotografía y video y las herramientas de almacenamiento y trabajo colaborativo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos la edición de fotografía y video y las herramientas de almacenamiento y trabajo colaborativo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos mostrar nuestro trabajo a quien no estuvo en la cocina, y evaluamos qué aprendimos al editar el video. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos mostrar nuestro trabajo a quien no estuvo en la cocina, y evaluamos qué aprendimos al editar el video. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el video de la preparación publicado en la carpeta compartida del curso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INFORMÁTICA APLICADA A LA GASTRONOMÍA' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el video de la preparación publicado en la carpeta compartida del curso. (Producción)');

-- NUTRICIÓN Y DIETÉTICA I
-- tema: Alimentación y nutrición
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Clasificamos los alimentos de una compra real del mercado según su grupo y su aporte. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Clasificamos los alimentos de una compra real del mercado según su grupo y su aporte. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos los conceptos de alimentación y nutrición y la clasificación de alimentos y nutrientes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos los conceptos de alimentación y nutrición y la clasificación de alimentos y nutrientes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos conocer lo que realmente alimenta, más allá de lo que llena, y evaluamos qué aprendimos al clasificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos conocer lo que realmente alimenta, más allá de lo que llena, y evaluamos qué aprendimos al clasificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Elaboramos el mural de clasificación de alimentos con productos de nuestra región. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Elaboramos el mural de clasificación de alimentos con productos de nuestra región. (Producción)');
-- tema: Macronutrientes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Calculamos el aporte de carbohidratos, grasas y proteínas de un plato que preparamos. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA I' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Calculamos el aporte de carbohidratos, grasas y proteínas de un plato que preparamos. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos los macronutrientes, sus funciones en el organismo y la necesidad diaria de cada uno. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA I' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos los macronutrientes, sus funciones en el organismo y la necesidad diaria de cada uno. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos cocinar sabiendo qué aporta el plato a quien lo come, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA I' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos cocinar sabiendo qué aporta el plato a quien lo come, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos la ficha nutricional del plato preparado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA I' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos la ficha nutricional del plato preparado. (Producción)');

-- TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I
-- tema: Historia de la gastronomía y terminología culinaria
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Preparamos un plato de época y lo comparamos con su versión actual, anotando qué cambió. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Preparamos un plato de época y lo comparamos con su versión actual, anotando qué cambió. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la historia de la gastronomía desde la época antigua hasta las nuevas tendencias, con su terminología. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la historia de la gastronomía desde la época antigua hasta las nuevas tendencias, con su terminología. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la cocina como memoria de los pueblos y no sólo como oficio, y evaluamos qué aprendimos al comparar las versiones. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la cocina como memoria de los pueblos y no sólo como oficio, y evaluamos qué aprendimos al comparar las versiones. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Elaboramos el glosario culinario del curso con los términos del oficio. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Elaboramos el glosario culinario del curso con los términos del oficio. (Producción)');
-- tema: Clasificación de los alimentos
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Clasificamos hortalizas, tubérculos, legumbres, cereales y frutas de nuestra región y evaluamos su estado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Clasificamos hortalizas, tubérculos, legumbres, cereales y frutas de nuestra región y evaluamos su estado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos la clasificación de los alimentos y las características de cada grupo. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos la clasificación de los alimentos y las características de cada grupo. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la variedad de productos que da nuestra tierra, y evaluamos qué aprendimos al clasificarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la variedad de productos que da nuestra tierra, y evaluamos qué aprendimos al clasificarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el muestrario de alimentos de la región con su clasificación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el muestrario de alimentos de la región con su clasificación. (Producción)');
-- tema: Condimentos, especias y hierbas aromáticas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Reconocemos por aroma y sabor los condimentos y hierbas de nuestra región y los aplicamos a una preparación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Reconocemos por aroma y sabor los condimentos y hierbas de nuestra región y los aplicamos a una preparación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos el origen, la procedencia y la clasificación de los condimentos, especias y hierbas aromáticas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos el origen, la procedencia y la clasificación de los condimentos, especias y hierbas aromáticas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos las hierbas de nuestras comunidades, que son identidad del sabor propio, y evaluamos qué aprendimos al usarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos las hierbas de nuestras comunidades, que son identidad del sabor propio, y evaluamos qué aprendimos al usarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Elaboramos el muestrario de condimentos y hierbas con su aplicación culinaria. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Elaboramos el muestrario de condimentos y hierbas con su aplicación culinaria. (Producción)');

-- PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I
-- tema: Historia de la panadería
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos un pan de método antiguo y lo comparamos con uno industrial en sabor, textura y duración. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos un pan de método antiguo y lo comparamos con uno industrial en sabor, textura y duración. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la historia de la panadería desde su origen hasta la época contemporánea. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la historia de la panadería desde su origen hasta la época contemporánea. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el pan como alimento que acompaña la historia de los pueblos, y evaluamos qué aprendimos al comparar los panes. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el pan como alimento que acompaña la historia de los pueblos, y evaluamos qué aprendimos al comparar los panes. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos los dos panes con su ficha de proceso y su comparación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos los dos panes con su ficha de proceso y su comparación. (Producción)');
-- tema: Infraestructura y equipamiento de panadería
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Reconocemos y operamos el horno, la cámara fermentadora y el menaje de panadería del taller. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Reconocemos y operamos el horno, la cámara fermentadora y el menaje de panadería del taller. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos la ubicación de las áreas de trabajo, los equipos de panificación y el menaje de panadería. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos la ubicación de las áreas de trabajo, los equipos de panificación y el menaje de panadería. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el cuidado de equipos costosos que son de todo el curso, y evaluamos qué aprendimos al operarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el cuidado de equipos costosos que son de todo el curso, y evaluamos qué aprendimos al operarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Elaboramos la ficha de operación y limpieza de cada equipo de panadería. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Elaboramos la ficha de operación y limpieza de cada equipo de panadería. (Producción)');

-- TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II
-- tema: Clasificación y cortes
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Practicamos los cortes de verduras, hortalizas y carnes con el cuchillo y la tabla, cuidando la seguridad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Practicamos los cortes de verduras, hortalizas y carnes con el cuchillo y la tabla, cuidando la seguridad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos los cortes en verduras y tubérculos y la clasificación y cortes en bovinos, porcinos, ovinos, aves y pescados. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos los cortes en verduras y tubérculos y la clasificación y cortes en bovinos, porcinos, ovinos, aves y pescados. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el corte parejo, que hace que todo se cocine igual, y evaluamos qué aprendimos al practicarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el corte parejo, que hace que todo se cocine igual, y evaluamos qué aprendimos al practicarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el muestrario de cortes con su nombre y su aplicación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el muestrario de cortes con su nombre y su aplicación. (Producción)');
-- tema: Técnicas y métodos de cocción
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Aplicamos cocción por expansión, por concentración y mixta al mismo alimento y comparamos el resultado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Aplicamos cocción por expansión, por concentración y mixta al mismo alimento y comparamos el resultado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos los métodos de cocción —expansión, concentración y mixto— y sus técnicas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos los métodos de cocción —expansión, concentración y mixto— y sus técnicas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos elegir el método según lo que se busca del alimento, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos elegir el método según lo que se busca del alimento, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el informe comparativo de los tres métodos con las muestras. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el informe comparativo de los tres métodos con las muestras. (Producción)');
-- tema: Elaboración de salsas madres y derivadas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos una salsa madre y dos derivadas, controlando el roux y la reducción. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos una salsa madre y dos derivadas, controlando el roux y la reducción. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la historia y clasificación de las salsas: roux, reducción, espesada y emulsión, frías y calientes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la historia y clasificación de las salsas: roux, reducción, espesada y emulsión, frías y calientes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la base bien hecha, de la que dependen todas las derivadas, y evaluamos qué aprendimos al elaborarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la base bien hecha, de la que dependen todas las derivadas, y evaluamos qué aprendimos al elaborarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos las salsas elaboradas con su ficha técnica. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos las salsas elaboradas con su ficha técnica. (Producción)');
-- tema: Fondos y guarniciones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos un fondo moreno y un fondo blanco y con ellos montamos guarniciones simples y compuestas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos un fondo moreno y un fondo blanco y con ellos montamos guarniciones simples y compuestas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos la elaboración de fondos gourmet y de guarniciones con arroz, pastas, tubérculos y hortalizas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos la elaboración de fondos gourmet y de guarniciones con arroz, pastas, tubérculos y hortalizas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos aprovechar huesos y recortes en vez de desecharlos, y evaluamos qué aprendimos al elaborar los fondos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos aprovechar huesos y recortes en vez de desecharlos, y evaluamos qué aprendimos al elaborar los fondos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el plato montado con su fondo y su guarnición, con la ficha de rendimiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el plato montado con su fondo y su guarnición, con la ficha de rendimiento. (Producción)');

-- PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II
-- tema: Elaboraciones básicas de panadería
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos pan blanco e integral controlando el amasado, el leudado y el horneado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos pan blanco e integral controlando el amasado, el leudado y el horneado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos las masas base de pan blanco, integral y dulce y las masas líquidas y estructuradas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos las masas base de pan blanco, integral y dulce y las masas líquidas y estructuradas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el pan bien hecho como producto de venta diaria de un emprendimiento familiar, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el pan bien hecho como producto de venta diaria de un emprendimiento familiar, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos los panes elaborados con su ficha de formulación y tiempos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos los panes elaborados con su ficha de formulación y tiempos. (Producción)');
-- tema: Masas batidas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos un queque y un brazo gitano controlando el batido y la incorporación de aire. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos un queque y un brazo gitano controlando el batido y la incorporación de aire. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos las masas batidas, el queque básico y sus variaciones. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos las masas batidas, el queque básico y sus variaciones. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la precisión en el batido, que decide si la masa sube o se baja, y evaluamos qué aprendimos al elaborarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la precisión en el batido, que decide si la masa sube o se baja, y evaluamos qué aprendimos al elaborarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos las masas batidas terminadas con su ficha de proceso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos las masas batidas terminadas con su ficha de proceso. (Producción)');
-- tema: Masas fritas y repostería nacional
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos buñuelos, tawa tawas o pastel de api según la tradición de nuestra región. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos buñuelos, tawa tawas o pastel de api según la tradición de nuestra región. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos las masas fritas y la repostería nacional: cuñapé, roscas y empanadas de maíz. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos las masas fritas y la repostería nacional: cuñapé, roscas y empanadas de maíz. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la repostería de nuestra tierra como saber heredado y como producto que se vende, y evaluamos qué aprendimos al elaborarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la repostería de nuestra tierra como saber heredado y como producto que se vende, y evaluamos qué aprendimos al elaborarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos la producción de repostería nacional con su costeo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos la producción de repostería nacional con su costeo. (Producción)');
-- tema: Merengues y masas merengadas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos merengue italiano, francés y suizo y comparamos su estabilidad. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['ab299ea5-a29c-4578-b038-3047a17140d4'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos merengue italiano, francés y suizo y comparamos su estabilidad. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos los tres tipos de merengue y sus usos en pastelería. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['ab299ea5-a29c-4578-b038-3047a17140d4'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos los tres tipos de merengue y sus usos en pastelería. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la técnica precisa que distingue a quien sabe de quien improvisa, y evaluamos qué aprendimos al compararlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['ab299ea5-a29c-4578-b038-3047a17140d4'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la técnica precisa que distingue a quien sabe de quien improvisa, y evaluamos qué aprendimos al compararlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos los tres merengues con su ficha técnica y su aplicación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II' limit 1),
       array['ab299ea5-a29c-4578-b038-3047a17140d4'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos los tres merengues con su ficha técnica y su aplicación. (Producción)');

-- NUTRICIÓN Y DIETÉTICA II
-- tema: Necesidad energética
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Calculamos la necesidad energética diaria de personas de distinta edad de nuestras familias. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Calculamos la necesidad energética diaria de personas de distinta edad de nuestras familias. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la necesidad energética, el peso corporal y las tablas de valor nutricional. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la necesidad energética, el peso corporal y las tablas de valor nutricional. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos cocinar según lo que cada persona necesita y no según la costumbre, y evaluamos qué aprendimos al calcularlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos cocinar según lo que cada persona necesita y no según la costumbre, y evaluamos qué aprendimos al calcularlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Elaboramos la tabla de necesidades energéticas de un grupo familiar. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Elaboramos la tabla de necesidades energéticas de un grupo familiar. (Producción)');
-- tema: Alimentación equilibrada
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Analizamos la alimentación de una semana real y detectamos qué falta y qué sobra. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Analizamos la alimentación de una semana real y detectamos qué falta y qué sobra. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos los requisitos de una alimentación equilibrada, las dietas por edad y las enfermedades ligadas a defectos de nutrición. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos los requisitos de una alimentación equilibrada, las dietas por edad y las enfermedades ligadas a defectos de nutrición. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la relación entre lo que se come y la salud de la familia, y evaluamos qué aprendimos al analizar la semana. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la relación entre lo que se come y la salud de la familia, y evaluamos qué aprendimos al analizar la semana. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el informe con las recomendaciones para esa alimentación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el informe con las recomendaciones para esa alimentación. (Producción)');
-- tema: Elaboración del menú semanal
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos un menú semanal equilibrado con productos de temporada y calculamos su costo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos un menú semanal equilibrado con productos de temporada y calculamos su costo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos los componentes del menú, las normas para elaborarlo y la secuencia de platos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos los componentes del menú, las normas para elaborarlo y la secuencia de platos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el menú que alimenta bien sin encarecer la olla de la familia, y evaluamos qué aprendimos al elaborarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el menú que alimenta bien sin encarecer la olla de la familia, y evaluamos qué aprendimos al elaborarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el menú semanal con su valor nutricional y su costo por porción. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='NUTRICIÓN Y DIETÉTICA II' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el menú semanal con su valor nutricional y su costo por porción. (Producción)');

-- INTRODUCCIÓN A GASTRONOMÍA NACIONAL
-- tema: Gastronomía del altiplano
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Preparamos un plato representativo del altiplano con su técnica tradicional. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Preparamos un plato representativo del altiplano con su técnica tradicional. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la historia, el origen y las características de los platos típicos del altiplano. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la historia, el origen y las características de los platos típicos del altiplano. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la cocina del altiplano como patrimonio que sostiene identidad, y evaluamos qué aprendimos al prepararlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la cocina del altiplano como patrimonio que sostiene identidad, y evaluamos qué aprendimos al prepararlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el plato con su ficha de origen, ingredientes y preparación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el plato con su ficha de origen, ingredientes y preparación. (Producción)');
-- tema: Gastronomía de los valles
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Preparamos un plato representativo de los valles con los productos de la zona. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Preparamos un plato representativo de los valles con los productos de la zona. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos la historia, el origen y la clasificación de los platos típicos de los valles. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos la historia, el origen y la clasificación de los platos típicos de los valles. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos los productos del valle que sostienen esta cocina, y evaluamos qué aprendimos al prepararlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos los productos del valle que sostienen esta cocina, y evaluamos qué aprendimos al prepararlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el plato con su ficha y su costeo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el plato con su ficha y su costeo. (Producción)');
-- tema: Gastronomía del oriente
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Preparamos un plato representativo del oriente boliviano con su técnica propia. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Preparamos un plato representativo del oriente boliviano con su técnica propia. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la historia, el origen y las características de los platos típicos del oriente. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la historia, el origen y las características de los platos típicos del oriente. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la diversidad de las cocinas del país, que no se reduce a una sola, y evaluamos qué aprendimos al prepararlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la diversidad de las cocinas del país, que no se reduce a una sola, y evaluamos qué aprendimos al prepararlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el recetario de las tres regiones elaborado por el curso. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA NACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el recetario de las tres regiones elaborado por el curso. (Producción)');

-- SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO
-- tema: Etiqueta, protocolo y relaciones públicas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Practicamos la recepción y el saludo al cliente por turnos, cuidando la presentación y el trato. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Practicamos la recepción y el saludo al cliente por turnos, cuidando la presentación y el trato. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos las normas básicas de etiqueta y protocolo y las formas de presentación y comunicación. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos las normas básicas de etiqueta y protocolo y las formas de presentación y comunicación. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el trato respetuoso con cada cliente, venga como venga, y evaluamos qué aprendimos al practicarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el trato respetuoso con cada cliente, venga como venga, y evaluamos qué aprendimos al practicarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Elaboramos el protocolo de atención del comedor del taller. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Elaboramos el protocolo de atención del comedor del taller. (Producción)');
-- tema: Montaje de mesas y etiqueta en la mesa
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Montamos mesas para distintos eventos y ubicamos correctamente cubiertos, cristalería y servilleta. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Montamos mesas para distintos eventos y ubicamos correctamente cubiertos, cristalería y servilleta. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos la clasificación de montajes de mesa y el uso correcto de cubiertos, cristalería y servilleta. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos la clasificación de montajes de mesa y el uso correcto de cubiertos, cristalería y servilleta. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el detalle del montaje, que el cliente nota aunque no lo diga, y evaluamos qué aprendimos al montar las mesas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el detalle del montaje, que el cliente nota aunque no lo diga, y evaluamos qué aprendimos al montar las mesas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el montaje terminado con su esquema de ubicación. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el montaje terminado con su esquema de ubicación. (Producción)');
-- tema: Atención al cliente y planificación de salones
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Atendemos un servicio simulado completo, de la recepción a la despedida, organizados por funciones. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Atendemos un servicio simulado completo, de la recepción a la despedida, organizados por funciones. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la atención al cliente, la presentación de la carta y la planificación y armado de salones. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la atención al cliente, la presentación de la carta y la planificación y armado de salones. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el trabajo coordinado del equipo, donde el error de uno se nota en toda la sala, y evaluamos qué aprendimos en el servicio. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el trabajo coordinado del equipo, donde el error de uno se nota en toda la sala, y evaluamos qué aprendimos en el servicio. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el plan de servicio del evento con sus horarios y responsables. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el plan de servicio del evento con sus horarios y responsables. (Producción)');
-- tema: Documentos de servicio y menú
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Llenamos comandas, hojas de traspaso y notas de remisión durante un servicio simulado. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Llenamos comandas, hojas de traspaso y notas de remisión durante un servicio simulado. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos los documentos de servicio y la composición, elaboración y tipos de menú y carta. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos los documentos de servicio y la composición, elaboración y tipos de menú y carta. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el documento bien llenado, que evita que un pedido se pierda o se cobre mal, y evaluamos qué aprendimos al llenarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el documento bien llenado, que evita que un pedido se pierda o se cobre mal, y evaluamos qué aprendimos al llenarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos la carpeta de documentos del servicio con el menú elaborado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'22793955-2df5-4fef-9090-bf2f97536906'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos la carpeta de documentos del servicio con el menú elaborado. (Producción)');

-- INGLÉS TÉCNICO
-- tema: Present continuous and glossary of food
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Describimos en inglés, en presente continuo, lo que hace cada compañero en la cocina. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Describimos en inglés, en presente continuo, lo que hace cada compañero en la cocina. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos el presente continuo y el glosario de alimentos: frutas, verduras, cereales, lácteos, carnes y bebidas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos el presente continuo y el glosario de alimentos: frutas, verduras, cereales, lácteos, carnes y bebidas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos poder nombrar en inglés lo que usamos a diario, y evaluamos qué aprendimos al describir la cocina. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos poder nombrar en inglés lo que usamos a diario, y evaluamos qué aprendimos al describir la cocina. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Elaboramos el glosario ilustrado de alimentos inglés-español. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Elaboramos el glosario ilustrado de alimentos inglés-español. (Producción)');
-- tema: Desserts, kitchen wares and equipments
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Rotulamos en inglés el menaje y los equipos del taller y leemos una receta de postre en inglés. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Rotulamos en inglés el menaje y los equipos del taller y leemos una receta de postre en inglés. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos el vocabulario de postres, los verbos útiles y los nombres del menaje y los equipos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos el vocabulario de postres, los verbos útiles y los nombres del menaje y los equipos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos leer una receta extranjera sin depender de una traducción ajena, y evaluamos qué aprendimos al leerla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos leer una receta extranjera sin depender de una traducción ajena, y evaluamos qué aprendimos al leerla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos la receta de postre traducida y ejecutada, con sus fotos. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos la receta de postre traducida y ejecutada, con sus fotos. (Producción)');
-- tema: Presentation of dishes and interpersonal relationships
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Presentamos en inglés un plato a un cliente simulado, con su saludo y su despedida. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Presentamos en inglés un plato a un cliente simulado, con su saludo y su despedida. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la presentación de platos, las preposiciones de lugar y el lenguaje del trato interpersonal. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la presentación de platos, las preposiciones de lugar y el lenguaje del trato interpersonal. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos atender en su idioma a quien visita nuestro país, y evaluamos qué aprendimos en la presentación. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos atender en su idioma a quien visita nuestro país, y evaluamos qué aprendimos en la presentación. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el diálogo de atención en inglés, grabado o en vivo. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el diálogo de atención en inglés, grabado o en vivo. (Producción)');
-- tema: Customer service, bar and kitchen
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Tomamos un pedido completo en inglés, incluida la carta de bebidas. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Tomamos un pedido completo en inglés, incluida la carta de bebidas. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos el vocabulario de atención al cliente, del bar y de la cocina internacional. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos el vocabulario de atención al cliente, del bar y de la cocina internacional. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la preparación que permite trabajar en turismo, que es empleo real en nuestra región, y evaluamos qué aprendimos al tomar el pedido. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la preparación que permite trabajar en turismo, que es empleo real en nuestra región, y evaluamos qué aprendimos al tomar el pedido. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos la carta del restaurante traducida al inglés. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INGLÉS TÉCNICO' limit 1),
       array['e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos la carta del restaurante traducida al inglés. (Producción)');

-- INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL
-- tema: Elaboración de fondos gourmet
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos fondo oscuro, fondo claro y fumet controlando su cocción y su clarificación. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos fondo oscuro, fondo claro y fumet controlando su cocción y su clarificación. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos los fondos gourmet: oscuro, claro y fumet, y sus usos. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos los fondos gourmet: oscuro, claro y fumet, y sus usos. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la base que sostiene toda la cocina internacional, y evaluamos qué aprendimos al elaborarlos. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la base que sostiene toda la cocina internacional, y evaluamos qué aprendimos al elaborarlos. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos los tres fondos con su ficha técnica y su rendimiento. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'ab299ea5-a29c-4578-b038-3047a17140d4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos los tres fondos con su ficha técnica y su rendimiento. (Producción)');
-- tema: Salsas madres y derivadas internacionales
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos velouté, española, de tomate, holandesa y mayonesa, y montamos una derivada de cada una. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos velouté, española, de tomate, holandesa y mayonesa, y montamos una derivada de cada una. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos las salsas madres internacionales y sus derivadas. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos las salsas madres internacionales y sus derivadas. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el repertorio que permite trabajar en cualquier cocina del mundo, y evaluamos qué aprendimos al elaborarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el repertorio que permite trabajar en cualquier cocina del mundo, y evaluamos qué aprendimos al elaborarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el muestrario de salsas con sus derivadas y sus fichas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['bb141867-03e9-44d6-969d-3ac79c968630'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el muestrario de salsas con sus derivadas y sus fichas. (Producción)');
-- tema: Guarniciones simples y compuestas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Elaboramos ensaladas, entremeses y guarniciones con arroz y pastas para acompañar un plato principal. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Elaboramos ensaladas, entremeses y guarniciones con arroz y pastas para acompañar un plato principal. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos la elaboración de guarniciones simples y compuestas y su armonía con el plato. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos la elaboración de guarniciones simples y compuestas y su armonía con el plato. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la guarnición que acompaña sin tapar el plato principal, y evaluamos qué aprendimos al elaborarlas. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la guarnición que acompaña sin tapar el plato principal, y evaluamos qué aprendimos al elaborarlas. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el plato montado con su guarnición y su ficha. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid,'bb141867-03e9-44d6-969d-3ac79c968630'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el plato montado con su guarnición y su ficha. (Producción)');
-- tema: Elaboración de menús
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Redactamos un menú internacional estándar y lo costeamos con precios del mercado local. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['22793955-2df5-4fef-9090-bf2f97536906'::uuid,'e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Redactamos un menú internacional estándar y lo costeamos con precios del mercado local. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos la clasificación de los menús estándar y las reglas de su redacción. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['22793955-2df5-4fef-9090-bf2f97536906'::uuid,'e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos la clasificación de los menús estándar y las reglas de su redacción. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el menú que se puede sostener con los productos que aquí se consiguen, y evaluamos qué aprendimos al redactarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['22793955-2df5-4fef-9090-bf2f97536906'::uuid,'e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el menú que se puede sostener con los productos que aquí se consiguen, y evaluamos qué aprendimos al redactarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el menú internacional redactado y costeado. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL' limit 1),
       array['22793955-2df5-4fef-9090-bf2f97536906'::uuid,'e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el menú internacional redactado y costeado. (Producción)');

-- ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS
-- tema: Organización de empresas gastronómicas
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Levantamos el organigrama real de un restaurante de nuestra ciudad y las funciones de cada puesto. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Levantamos el organigrama real de un restaurante de nuestra ciudad y las funciones de cada puesto. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos el organigrama de una empresa gastronómica y las funciones del personal de restaurante. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos el organigrama de una empresa gastronómica y las funciones del personal de restaurante. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos que cada puesto sostiene al siguiente y ninguno sobra, y evaluamos qué aprendimos al levantar el organigrama. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos que cada puesto sostiene al siguiente y ninguno sobra, y evaluamos qué aprendimos al levantar el organigrama. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el organigrama del restaurante estudiado con las funciones de cada puesto. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid,'e9a0b3c7-1f48-4a5d-8e62-7b9d0c4f5a16'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el organigrama del restaurante estudiado con las funciones de cada puesto. (Producción)');
-- tema: Organización y funciones en cocina
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Organizamos el taller por partidas —garde manger, entremetier, saucier— y trabajamos un servicio con esos roles. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Organizamos el taller por partidas —garde manger, entremetier, saucier— y trabajamos un servicio con esos roles. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos el organigrama del área de cocina y las funciones del chef, el sous chef y los chefs de partida. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos el organigrama del área de cocina y las funciones del chef, el sous chef y los chefs de partida. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos la brigada de cocina, donde cada uno responde por su partida, y evaluamos qué aprendimos al trabajar por roles. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos la brigada de cocina, donde cada uno responde por su partida, y evaluamos qué aprendimos al trabajar por roles. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el organigrama de la brigada del taller con sus funciones asignadas. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'a0188535-2e55-41cc-9ee1-3a9c54d97a8c'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el organigrama de la brigada del taller con sus funciones asignadas. (Producción)');
-- tema: Organización en repostería, pastelería y panadería
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Organizamos el área de panadería y repostería del taller con sus roles y su flujo de trabajo. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Organizamos el área de panadería y repostería del taller con sus roles y su flujo de trabajo. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Estudiamos el organigrama y las funciones del personal de repostería, pastelería y panadería. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Estudiamos el organigrama y las funciones del personal de repostería, pastelería y panadería. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el orden del área que permite producir todos los días sin atrasos, y evaluamos qué aprendimos al organizarla. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el orden del área que permite producir todos los días sin atrasos, y evaluamos qué aprendimos al organizarla. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Presentamos el plan de organización del área con sus responsables. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['28925f38-051e-4afe-9bbe-e6599464256e'::uuid,'cd6acde8-83a5-42ab-8bb4-4ef1e4e5d3e4'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Presentamos el plan de organización del área con sus responsables. (Producción)');
-- tema: Compras, almacenes y economato
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Práctica', 'Realizamos la compra del taller con su requerimiento, su control de recepción y su registro de almacén. (Práctica)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['22793955-2df5-4fef-9090-bf2f97536906'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Práctica' and texto='Realizamos la compra del taller con su requerimiento, su control de recepción y su registro de almacén. (Práctica)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Teoría', 'Analizamos el organigrama del economato y la organización de las compras y los almacenes. (Teoría)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['22793955-2df5-4fef-9090-bf2f97536906'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Teoría' and texto='Analizamos el organigrama del economato y la organización de las compras y los almacenes. (Teoría)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Valoración', 'Valoramos el control de almacén, sin el cual se pierde lo que costó comprar, y evaluamos qué aprendimos al registrarlo. (Valoración)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['22793955-2df5-4fef-9090-bf2f97536906'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Valoración' and texto='Valoramos el control de almacén, sin el cual se pierde lo que costó comprar, y evaluamos qué aprendimos al registrarlo. (Valoración)');
insert into cat_momentos_formativos (nivel, area, momento, texto, contenido_id, recursos_ids)
select 'BTH', 'Gastronomía', 'Producción', 'Entregamos el registro de compras y almacén del taller del mes. (Producción)',
       (select id from cat_contenidos where nivel='BTH' and area='Gastronomía' and titulo='ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS' limit 1),
       array['22793955-2df5-4fef-9090-bf2f97536906'::uuid,'2378aa22-1136-4672-9e05-cb9283dbaf50'::uuid]
 where not exists (select 1 from cat_momentos_formativos
                    where nivel='BTH' and area='Gastronomía'
                      and momento='Producción' and texto='Entregamos el registro de compras y almacén del taller del mes. (Producción)');

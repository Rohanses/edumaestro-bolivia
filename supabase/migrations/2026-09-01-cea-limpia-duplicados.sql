-- CEA: seis módulos duplicados que el facilitador veía repetidos en el selector
--
-- QUÉ PASÓ. El catálogo de CEA se cargó dos veces: primero a mano para las tres
-- carreras originales («Planes y Programas Educación de Personas Jóvenes y
-- Adultas 2023») y después extrayendo el PDF oficial («Planes y Programas de
-- Educacion Tecnica EPJA 2023»). Donde el título cambiaba en una coma, una
-- tilde o un guion, la carga idempotente no reconoció la fila y la volvió a
-- insertar. Gastronomía quedó con 26 módulos y Mecánica Automotriz con 23,
-- cuando la malla da 20.
--
-- CÓMO SE ELIGIÓ CUÁL BORRAR, y es lo que hay que repetir si vuelve a pasar:
--   · Los tres pares técnicos tienen el desglose IDÉNTICO (1921, 2339 y 1009
--     caracteres): son la misma fila dos veces. Se conserva la de la extracción
--     oficial, que además trae la ortografía correcta.
--   · «GASTRONOMÍA NACIONAL II (OCCIDENTAL Y ORIENTAL)I» es basura de
--     extracción —la «I» pegada del título siguiente— y no tiene desglose.
--   · «MOTOR A DIESEL» no tiene desglose y «MOTOR DIESEL» sí.
--   · En Matemática hay dos filas EXACTAMENTE iguales; se conserva una.
--
-- Comprobado ANTES de borrar, que es la lección del 28-08 (aquel día se borró un
-- módulo que la malla sí listaba): las seis filas tienen 0 momentos, 0
-- secuencias, 0 criterios y 0 PDC guardados que las referencien, ni por id ni
-- por título.
--
-- NO se tocan las cuatro filas de la Guía de Trabajo de Gastronomía: son el
-- mismo módulo con otro título, pero su desglose está en unidades temáticas
-- curadas que el oficial no tiene. Elegir entre los dos desgloses es una
-- decisión pedagógica, no una limpieza.

-- ── Respaldo antes de borrar ────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public._respaldo_contenidos_cea_20260901 AS
SELECT * FROM public.cat_contenidos WHERE false;

INSERT INTO public._respaldo_contenidos_cea_20260901
SELECT * FROM public.cat_contenidos c
 WHERE c.nivel = 'CEA' AND (
      (c.area = 'Gastronomía' AND c.grado = 'Técnico Medio I'
       AND c.titulo IN ('REPOSTERÍA PASTELERÍA Y PANADERÍA II',
                        'GASTRONOMÍA NACIONAL II (OCCIDENTAL Y ORIENTAL)I'))
   OR (c.area = 'Mecánica Automotriz'
       AND c.titulo IN ('FÍSICA QUÍMICA AUTOMOTRIZ', 'CHAPERIA Y SOLDADURA', 'MOTOR A DIESEL'))
 );

-- ── Los cinco duplicados con título distinto ────────────────────────────────
DELETE FROM public.cat_contenidos c
 WHERE c.nivel = 'CEA' AND (
      (c.area = 'Gastronomía' AND c.grado = 'Técnico Medio I'
       AND c.titulo IN ('REPOSTERÍA PASTELERÍA Y PANADERÍA II',
                        'GASTRONOMÍA NACIONAL II (OCCIDENTAL Y ORIENTAL)I'))
   OR (c.area = 'Mecánica Automotriz'
       AND c.titulo IN ('FÍSICA QUÍMICA AUTOMOTRIZ', 'CHAPERIA Y SOLDADURA', 'MOTOR A DIESEL'))
 );

-- ── La fila repetida palabra por palabra (Matemática) ───────────────────────
-- Se conserva la más antigua; las dos son idénticas hasta en la fuente.
INSERT INTO public._respaldo_contenidos_cea_20260901
SELECT * FROM public.cat_contenidos
 WHERE id IN (
   SELECT id FROM (
     SELECT id, row_number() OVER (
              PARTITION BY area, grado, trimestre, titulo ORDER BY created_at, id) AS n
       FROM public.cat_contenidos
      WHERE nivel = 'CEA' AND area = 'Matemática'
   ) t WHERE t.n > 1
 );

DELETE FROM public.cat_contenidos
 WHERE id IN (
   SELECT id FROM (
     SELECT id, row_number() OVER (
              PARTITION BY area, grado, trimestre, titulo ORDER BY created_at, id) AS n
       FROM public.cat_contenidos
      WHERE nivel = 'CEA' AND area = 'Matemática'
   ) t WHERE t.n > 1
 );

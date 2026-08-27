-- CEA técnico · el quinto módulo de cada semestre, puesto en su sitio.
--
-- Los Lineamientos §5.18 numeran los veinte módulos de I a XX y reservan el
-- quinto de cada semestre: V y X son EMERGENTES —los define el facilitador con
-- la comunidad, y por eso no están en los Planes y Programas ni pueden
-- precargarse—, XV es EMPRENDIMIENTO PRODUCTIVO y XX MODALIDADES DE GRADUACIÓN.
-- El CSV de origen no respetó ese reparto y dejó dos marcas.

-- 1. Gastronomía · Técnico Básico llevaba CINCO módulos, y el quinto ocupaba el
--    lugar del emergente V. Que sobra lo dicen dos fuentes independientes: la
--    Guía de Trabajo del nivel desarrolla sólo cuatro módulos —por eso era el
--    único sin unidades temáticas, y al facilitador le salía la columna
--    CONTENIDOS casi vacía— y la regla del módulo emergente.
--
--    Hacia dónde va no se sabe: en Técnico Medio I hay un «REPOSTERÍA
--    PASTELERÍA Y PANADERÍA II» que no tiene un I en ninguna parte, así que el
--    corrimiento de la numeración romana viene del origen. Se decide con la
--    Guía de Técnico Auxiliar en la mano; hasta entonces, fuera del catálogo.
--
--    Reversible: el INSERT de 2026-08-26-cea-contenidos.sql es idempotente
--    (WHERE NOT EXISTS), así que volver a correrlo repone esta fila.
DELETE FROM public.cat_contenidos
 WHERE nivel = 'CEA'
   AND area = 'Gastronomía'
   AND grado = 'Técnico Básico'
   AND titulo = 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERIA II';

-- 2. Mecánica Automotriz · Técnico Medio I se quedó con CUATRO: le faltaba el
--    módulo XV. No es criterio de la aplicación —lo fija la norma para toda
--    carrera— y las otras dos ya lo traían del CSV. Va en el mismo hueco que
--    en ellas: tercer trimestre, semana 3.
--
--    Idempotente: WHERE NOT EXISTS.
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
SELECT v.nivel, v.area, v.grado, v.trimestre, v.titulo, v.descripcion,
       v.semana_sugerida, v.periodos_sugeridos, v.eje_articulador, v.notas
FROM (VALUES
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', NULL, 3, 25, NULL,
   'Lineamientos de Educación Técnica Tecnológica Productiva EPJA §5.18 (módulo XV)')
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado AND c.titulo = v.titulo
);

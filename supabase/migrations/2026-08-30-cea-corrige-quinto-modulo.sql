-- Revierte 2026-08-28-cea-quinto-modulo.sql: la malla manda sobre la inferencia.
--
-- Aquel día se razonó desde los Lineamientos EPJA (§5.18: el quinto módulo de
-- cada semestre es EMERGENTE y no se precarga) y desde la Guía de Trabajo de
-- Gastronomía Técnico Básico, que desarrolla sólo cuatro módulos. De ahí salieron
-- dos cambios, y los dos estaban mal:
--
--   · se BORRÓ «PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA… II» de Gastronomía Técnico
--     Básico, y los Planes y Programas SÍ lo listan ahí;
--   · se AGREGÓ «EMPRENDIMIENTO PRODUCTIVO» a Mecánica Técnico Medio I, y la
--     malla de esa carrera tiene sólo cuatro módulos en esa etapa.
--
-- La lección: la regla general de los Lineamientos no se cumple carrera por
-- carrera. Cuando hay malla oficial, la malla manda; que una Guía desarrolle
-- menos módulos significa que la Guía está incompleta, no que el módulo sobre.
--
-- Fuente que lo corrige: Planes y Programas de Educación Técnica Tecnológica y
-- Productiva de Personas Jóvenes y Adultas 2023 (RM 1040/2022), mallas de las
-- pp. impresas 173 y 195.

-- 1. Vuelve el módulo de repostería, con los mismos valores que tenía.
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
SELECT 'CEA', 'Gastronomía', 'Técnico Básico', 3,
       'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERIA II', NULL, 3, 25, NULL,
       'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos
   WHERE nivel='CEA' AND area='Gastronomía' AND grado='Técnico Básico'
     AND titulo='PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERIA II');

-- 2. Se va el módulo que no existe en la malla de Mecánica.
DELETE FROM public.cat_contenidos
 WHERE nivel='CEA' AND area='Mecánica Automotriz' AND grado='Técnico Medio I'
   AND titulo='EMPRENDIMIENTO PRODUCTIVO'
   AND notas LIKE 'Lineamientos%';

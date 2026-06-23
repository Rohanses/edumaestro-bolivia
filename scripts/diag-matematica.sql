-- Buscar cualquier objetivo de Matemática Primaria sin importar grado
SELECT grado, trimestre, area, nivel FROM public.cat_objetivos_aprendizaje
 WHERE area ILIKE '%Matem%' AND nivel = 'Primaria';

-- Buscar cualquier contenido de Primaria Matemática
SELECT grado, trimestre, titulo FROM public.cat_contenidos
 WHERE nivel = 'Primaria' AND area ILIKE '%Matem%';

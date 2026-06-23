-- Borrar los contenidos duplicados de Matemática Primaria 3° Trim 1
-- que NO tienen secuencias asociadas (los de la muestra de calibración antigua)
DELETE FROM public.cat_contenidos c
 WHERE c.nivel = 'Primaria'
   AND c.area ILIKE 'Matem%'
   AND NOT EXISTS (
     SELECT 1 FROM public.cat_secuencias_didacticas s WHERE s.contenido_id = c.id
   );

-- También borrar criterios y recursos duplicados de la muestra de calibración previa
-- (los originales no estaban asociados a secuencias por id, solo por área)
WITH duplicados AS (
  SELECT id, ROW_NUMBER() OVER (PARTITION BY texto ORDER BY created_at) AS rn
    FROM public.cat_criterios_evaluacion
   WHERE area ILIKE 'Matem%' AND nivel = 'Primaria'
)
DELETE FROM public.cat_criterios_evaluacion
 WHERE id IN (SELECT id FROM duplicados WHERE rn > 1);

WITH duplicados AS (
  SELECT id, ROW_NUMBER() OVER (PARTITION BY titulo ORDER BY created_at) AS rn
    FROM public.cat_recursos_didacticos
   WHERE area ILIKE 'Matem%' AND nivel = 'Primaria'
)
DELETE FROM public.cat_recursos_didacticos
 WHERE id IN (SELECT id FROM duplicados WHERE rn > 1);

-- También limpiar objetivos duplicados (la muestra de calibración tenía 2)
WITH duplicados AS (
  SELECT id, ROW_NUMBER() OVER (PARTITION BY variante ORDER BY created_at) AS rn
    FROM public.cat_objetivos_aprendizaje
   WHERE area ILIKE 'Matem%' AND nivel = 'Primaria' AND grado ILIKE '3%' AND trimestre = 1
)
DELETE FROM public.cat_objetivos_aprendizaje
 WHERE id IN (SELECT id FROM duplicados WHERE rn > 1);

-- Verificación final
SELECT 'objetivos' AS tabla, count(*) AS n
  FROM public.cat_objetivos_aprendizaje
 WHERE area ILIKE 'Matem%' AND nivel = 'Primaria' AND grado ILIKE '3%' AND trimestre = 1
 UNION ALL
SELECT 'contenidos', count(*)
  FROM public.cat_contenidos
 WHERE area ILIKE 'Matem%' AND nivel = 'Primaria' AND grado ILIKE '3%' AND trimestre = 1
 UNION ALL
SELECT 'secuencias', count(*)
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area ILIKE 'Matem%' AND c.nivel = 'Primaria' AND c.grado ILIKE '3%' AND c.trimestre = 1
 UNION ALL
SELECT 'momentos', count(*)
  FROM public.cat_momentos_formativos
 WHERE area ILIKE 'Matem%' AND nivel = 'Primaria'
 UNION ALL
SELECT 'criterios', count(*)
  FROM public.cat_criterios_evaluacion
 WHERE area ILIKE 'Matem%' AND nivel = 'Primaria'
 UNION ALL
SELECT 'recursos', count(*)
  FROM public.cat_recursos_didacticos
 WHERE area ILIKE 'Matem%' AND nivel = 'Primaria';

-- Limpiar todo el material de pruebas del sistema de valoración

-- Borrar los reportes y votos vinculados a la secuencia de prueba
DELETE FROM public.reportes_secuencias
 WHERE secuencia_id IN (SELECT id FROM public.cat_secuencias_didacticas WHERE titulo LIKE '%Otra Docente%');

DELETE FROM public.valoraciones_secuencias
 WHERE secuencia_id IN (SELECT id FROM public.cat_secuencias_didacticas WHERE titulo LIKE '%Otra Docente%');

-- Borrar los momentos y la secuencia
WITH s AS (
  DELETE FROM public.cat_secuencias_didacticas
   WHERE titulo LIKE '%Otra Docente%'
   RETURNING practica_id, teoria_id, produccion_id, valoracion_id
)
DELETE FROM public.cat_momentos_formativos
 WHERE id IN (SELECT practica_id FROM s
              UNION SELECT teoria_id FROM s
              UNION SELECT produccion_id FROM s
              UNION SELECT valoracion_id FROM s);

-- Borrar los usuarios sintéticos (votantes, reporteros, otra docente)
DELETE FROM auth.users
 WHERE email LIKE 'votante%@test.edu'
    OR email LIKE 'reportero%@test.edu'
    OR email = 'otro-docente@edumaestro.test';

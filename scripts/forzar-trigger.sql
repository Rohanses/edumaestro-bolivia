-- Diagnóstico: ver estado actual y forzar re-cálculo via UPDATE
SELECT 'antes' AS momento, s.titulo, s.estrellas_promedio, s.total_votos,
       (SELECT count(*) FROM public.valoraciones_secuencias WHERE secuencia_id = s.id) AS votos_real
  FROM public.cat_secuencias_didacticas s
 WHERE s.titulo LIKE '%Otra Docente%';

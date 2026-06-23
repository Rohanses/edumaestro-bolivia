-- Disparar el trigger AFTER UPDATE
UPDATE public.valoraciones_secuencias SET updated_at = now();

-- Releer
SELECT s.titulo, s.estrellas_promedio, s.total_votos, s.estado_comunidad
  FROM public.cat_secuencias_didacticas s
 WHERE s.titulo LIKE '%Otra Docente%';

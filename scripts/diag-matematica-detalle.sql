SELECT id, area, grado, trimestre, titulo, length(area) AS larea, length(grado) AS lgrado
  FROM public.cat_contenidos
 WHERE nivel='Primaria' AND area ILIKE '%atem%'
 ORDER BY trimestre, semana_sugerida;

SELECT count(*) AS secs_matematica
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area ILIKE '%atem%' AND c.nivel='Primaria';

SELECT count(*) AS momentos_matematica
  FROM public.cat_momentos_formativos
 WHERE area ILIKE '%atem%' AND nivel='Primaria';

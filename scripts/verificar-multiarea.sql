-- Verificación de queries exactas que usará el frontend para Primaria 3° Trim 1
SELECT 'Matemática' AS area, count(*) AS objetivos FROM cat_objetivos_aprendizaje
 WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
UNION ALL
SELECT 'Matemática (contenidos)', count(*) FROM cat_contenidos
 WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
UNION ALL
SELECT 'Matemática (secuencias)', count(*) FROM cat_secuencias_didacticas s
  JOIN cat_contenidos c ON c.id=s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Matemática' AND c.grado='3°' AND c.trimestre=1
UNION ALL
SELECT 'Comunicación (objetivos)', count(*) FROM cat_objetivos_aprendizaje
 WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
UNION ALL
SELECT 'Comunicación (contenidos)', count(*) FROM cat_contenidos
 WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
UNION ALL
SELECT 'Comunicación (secuencias)', count(*) FROM cat_secuencias_didacticas s
  JOIN cat_contenidos c ON c.id=s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Comunicación y Lenguajes' AND c.grado='3°' AND c.trimestre=1;

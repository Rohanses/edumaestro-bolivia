-- BTH · normaliza grados y áreas al formato del resto del catálogo.
--
-- POR QUÉ: el CSV de origen trae los nombres como aparecen en la malla oficial
-- —«CUARTO AÑO DE ESCOLARIDAD», «MECÁNICA AUTOMOTRIZ» en mayúsculas—, y esos
-- textos NO se quedan en la base: viajan al documento. La fila de datos
-- referenciales diría «Grado y paralelo: CUARTO AÑO DE ESCOLARIDAD A» y el área
-- saldría gritada en mayúsculas, cuando el resto del PDC usa «4°» y
-- «Ciencias Sociales».
--
-- Además el grado es la CLAVE con la que la app consulta el catálogo
-- (`fetchContenidos`, `fetchPerfilSalida`): si BTH usara una nomenclatura propia
-- habría que tratarlo aparte en cada consulta. BTH es Secundaria (Reglamento
-- BTH, art. 12.b), así que sus años se escriben como los de Secundaria.
--
-- Idempotente: sólo toca las filas que aún tienen el nombre viejo.

UPDATE public.cat_contenidos SET grado = v.nuevo
FROM (VALUES
  ('CUARTO AÑO DE ESCOLARIDAD', '4°'),
  ('QUINTO AÑO DE ESCOLARIDAD', '5°'),
  ('SEXTO AÑO DE ESCOLARIDAD', '6°')
) AS v(viejo, nuevo)
WHERE nivel = 'BTH' AND grado = v.viejo;

UPDATE public.cat_objetivos_holisticos SET grado = v.nuevo
FROM (VALUES
  ('CUARTO AÑO DE ESCOLARIDAD', '4°'),
  ('QUINTO AÑO DE ESCOLARIDAD', '5°'),
  ('SEXTO AÑO DE ESCOLARIDAD', '6°')
) AS v(viejo, nuevo)
WHERE nivel = 'BTH' AND grado = v.viejo;

UPDATE public.cat_perfiles_salida SET grado = v.nuevo
FROM (VALUES
  ('CUARTO AÑO DE ESCOLARIDAD', '4°'),
  ('QUINTO AÑO DE ESCOLARIDAD', '5°'),
  ('SEXTO AÑO DE ESCOLARIDAD', '6°')
) AS v(viejo, nuevo)
WHERE nivel = 'BTH' AND grado = v.viejo;

UPDATE public.cat_contenidos SET area = v.nuevo
FROM (VALUES
  ('MECÁNICA AUTOMOTRIZ', 'Mecánica Automotriz'),
  ('GASTRONOMÍA', 'Gastronomía'),
  ('CONTADURÍA GENERAL', 'Contaduría General')
) AS v(viejo, nuevo)
WHERE nivel = 'BTH' AND area = v.viejo;

UPDATE public.cat_objetivos_holisticos SET area = v.nuevo
FROM (VALUES
  ('MECÁNICA AUTOMOTRIZ', 'Mecánica Automotriz'),
  ('GASTRONOMÍA', 'Gastronomía'),
  ('CONTADURÍA GENERAL', 'Contaduría General')
) AS v(viejo, nuevo)
WHERE nivel = 'BTH' AND area = v.viejo;

UPDATE public.cat_perfiles_salida SET area = v.nuevo
FROM (VALUES
  ('MECÁNICA AUTOMOTRIZ', 'Mecánica Automotriz'),
  ('GASTRONOMÍA', 'Gastronomía'),
  ('CONTADURÍA GENERAL', 'Contaduría General')
) AS v(viejo, nuevo)
WHERE nivel = 'BTH' AND area = v.viejo;

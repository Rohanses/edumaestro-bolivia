-- Fuera el relleno de los objetivos de BTH y CEA.
--
-- Dos frases fijas que no dicen nada y que sólo existen en estos dos niveles
-- —Primaria, Secundaria e Inicial no tienen ninguna—:
--
--   «, entre otros del trimestre,»                 201 filas
--   « y otros contenidos oficiales del trimestre»   91 filas
--
-- Salieron al revisar Contaduría: el objetivo enumera tres módulos y luego
-- admite que hay más sin nombrarlos, en un documento que se firma y se presenta.
-- O se nombran o no se mencionan.
--
-- El reemplazo es literal y deja el texto correcto: «…Derecho laboral, entre
-- otros del trimestre, mediante…» queda «…Derecho laboral, mediante…».
-- Se comprobó sobre una muestra de las cuatro combinaciones antes de aplicar.

UPDATE public.cat_objetivos_aprendizaje
   SET texto = regexp_replace(
                 regexp_replace(texto, ',\s*entre otros del trimestre,', ',', 'g'),
                 '\s+y otros contenidos oficiales del trimestre', '', 'g')
 WHERE nivel IN ('BTH', 'CEA')
   AND (texto ILIKE '%entre otros del trimestre%'
     OR texto ILIKE '%otros contenidos oficiales del trimestre%');

UPDATE public.cat_objetivos_holisticos
   SET texto = regexp_replace(
                 regexp_replace(texto, ',\s*entre otros del trimestre,', ',', 'g'),
                 '\s+y otros contenidos oficiales del trimestre', '', 'g')
 WHERE nivel IN ('BTH', 'CEA')
   AND (texto ILIKE '%entre otros del trimestre%'
     OR texto ILIKE '%otros contenidos oficiales del trimestre%');

-- El objetivo holístico salía EN BLANCO en 17 de las 20 carreras técnicas de CEA
--
-- POR QUÉ. Las tres primeras carreras (Gastronomía, Mecánica Automotriz,
-- Contaduría General) trajeron sus 12 objetivos holísticos —uno por etapa y
-- trimestre— cuando se cargaron a mano. Las 17 que llegaron después, con el
-- catálogo oficial de Técnica EPJA 2023, se quedaron sin ninguno: 0 filas.
--
-- Y no hay red debajo. `OBJETIVOS_HOLISTICOS` en `constants/sep.js` sólo tiene
-- Inicial, Primaria y Secundaria, así que el documento se generaba con ese
-- campo vacío. Es una de las primeras filas del plan que firma el facilitador.
--
-- LA PLANTILLA ES LA MISMA QUE YA ESTÁ EN USO, no una redacción nueva: la de
-- las tres carreras cargadas antes, con los módulos del trimestre en medio.
-- Se conserva el título del módulo TAL CUAL (en mayúsculas, como lo imprime la
-- malla) por lo mismo: bajarlo a minúsculas rompía los romanos de la serie
-- («… INFANTIL II» quedaba «… infantil ii»).
--
-- Idempotente: sólo inserta donde no hay objetivo, así que reejecutarla no
-- duplica ni pisa nada. Y es reversible por su `notas`.

INSERT INTO public.cat_objetivos_holisticos (nivel, area, grado, trimestre, texto, notas)
SELECT
  'CEA',
  c.area,
  c.grado,
  c.trimestre,
  'Fortalecemos valores sociocomunitarios de responsabilidad, respeto y complementariedad, comprendiendo '
    || string_agg(c.titulo, ', ' ORDER BY c.titulo)
    || ', aplicando estos saberes en actividades prácticas, productivas y contextualizadas, para asumir '
    || 'decisiones responsables que contribuyan al Vivir Bien y a la transformación de nuestro contexto.',
  'Generado 2026-09-01 con la plantilla de las carreras ya cargadas (RM 0183/2024, EPJA)'
FROM public.cat_contenidos c
WHERE c.nivel = 'CEA'
  AND NOT EXISTS (
    SELECT 1 FROM public.cat_objetivos_holisticos h
     WHERE h.nivel = 'CEA' AND h.area = c.area
       AND h.grado = c.grado AND h.trimestre = c.trimestre
  )
GROUP BY c.area, c.grado, c.trimestre;

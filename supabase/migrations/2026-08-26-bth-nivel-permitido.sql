-- Abre el nivel «BTH» en las restricciones que enumeran los niveles válidos.
--
-- POR QUÉ: `cat_contenidos`, `cat_objetivos_holisticos` y `pdcs` tienen un CHECK
-- con la lista de niveles escrita a mano. Sin ampliarla, la carga del catálogo de
-- BTH falla con «violates check constraint» y —lo que importa más— el maestro no
-- podría GUARDAR su PDC aunque el resto de la app funcionara.
--
-- BTH no es un nivel del sistema educativo: es Educación Secundaria Comunitaria
-- Productiva con el área Técnica Especializada (Reglamento BTH, arts. 12.b y 13).
-- Aquí es una etiqueta de la aplicación, para que el maestro de una unidad
-- técnica encuentre su carrera sin buscarla entre las 14 áreas humanísticas. El
-- documento que genera sigue siendo el PDC de Secundaria.
--
-- `cat_perfiles_salida` no lleva CHECK de nivel: no hace falta tocarla.
--
-- Aditiva: sólo amplía lo permitido, así que ninguna fila existente deja de
-- validar y el frontend viejo sigue funcionando igual.

ALTER TABLE public.cat_contenidos
  DROP CONSTRAINT IF EXISTS cat_contenidos_nivel_check;
ALTER TABLE public.cat_contenidos
  ADD CONSTRAINT cat_contenidos_nivel_check
  CHECK (nivel = ANY (ARRAY['Inicial', 'Primaria', 'Secundaria', 'Especial', 'BTH']));

ALTER TABLE public.cat_objetivos_holisticos
  DROP CONSTRAINT IF EXISTS cat_objetivos_holisticos_nivel_check;
ALTER TABLE public.cat_objetivos_holisticos
  ADD CONSTRAINT cat_objetivos_holisticos_nivel_check
  CHECK (nivel = ANY (ARRAY['Inicial', 'Primaria', 'Secundaria', 'Especial', 'BTH']));

ALTER TABLE public.pdcs
  DROP CONSTRAINT IF EXISTS pdcs_nivel_check;
ALTER TABLE public.pdcs
  ADD CONSTRAINT pdcs_nivel_check
  CHECK (nivel = ANY (ARRAY['Inicial', 'Primaria', 'Secundaria', 'Modular', 'Especial', 'Multigrado', 'BTH']));

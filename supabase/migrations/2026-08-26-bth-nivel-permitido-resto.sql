-- BTH · abre el nivel en las restricciones que faltaban.
--
-- La primera migracion abrio cat_contenidos, cat_objetivos_holisticos y pdcs,
-- que era lo que hacia falta para cargar el catalogo. Pero el DESARROLLO
-- pedagogico vive en otras seis tablas con su propio CHECK de niveles, y sin
-- ampliarlas el PDC de BTH sale con los contenidos y el resto en blanco.
--
-- Cada ALTER conserva los niveles que la tabla ya permitia y solo añade 'BTH'.
-- Aditiva: ninguna fila existente deja de validar.

ALTER TABLE public.cat_adaptaciones DROP CONSTRAINT IF EXISTS cat_adaptaciones_nivel_check;
ALTER TABLE public.cat_adaptaciones ADD CONSTRAINT cat_adaptaciones_nivel_check CHECK (((nivel IS NULL) OR (nivel = ANY (ARRAY['Inicial'::text, 'Primaria'::text, 'Secundaria'::text, 'Especial'::text, 'BTH'::text]))));

ALTER TABLE public.cat_criterios_evaluacion DROP CONSTRAINT IF EXISTS cat_criterios_evaluacion_nivel_check;
ALTER TABLE public.cat_criterios_evaluacion ADD CONSTRAINT cat_criterios_evaluacion_nivel_check CHECK ((nivel = ANY (ARRAY['Inicial'::text, 'Primaria'::text, 'Secundaria'::text, 'Especial'::text, 'BTH'::text])));

ALTER TABLE public.cat_momentos_formativos DROP CONSTRAINT IF EXISTS cat_momentos_formativos_nivel_check;
ALTER TABLE public.cat_momentos_formativos ADD CONSTRAINT cat_momentos_formativos_nivel_check CHECK ((nivel = ANY (ARRAY['Inicial'::text, 'Primaria'::text, 'Secundaria'::text, 'Especial'::text, 'BTH'::text])));

ALTER TABLE public.cat_objetivos_aprendizaje DROP CONSTRAINT IF EXISTS cat_objetivos_aprendizaje_nivel_check;
ALTER TABLE public.cat_objetivos_aprendizaje ADD CONSTRAINT cat_objetivos_aprendizaje_nivel_check CHECK ((nivel = ANY (ARRAY['Inicial'::text, 'Primaria'::text, 'Secundaria'::text, 'Especial'::text, 'BTH'::text])));

ALTER TABLE public.cat_recursos_didacticos DROP CONSTRAINT IF EXISTS cat_recursos_didacticos_nivel_check;
ALTER TABLE public.cat_recursos_didacticos ADD CONSTRAINT cat_recursos_didacticos_nivel_check CHECK (((nivel IS NULL) OR (nivel = ANY (ARRAY['Inicial'::text, 'Primaria'::text, 'Secundaria'::text, 'Especial'::text, 'BTH'::text]))));

ALTER TABLE public.cat_secuencias_didacticas DROP CONSTRAINT IF EXISTS cat_secuencias_didacticas_materiales_nivel_check;
ALTER TABLE public.cat_secuencias_didacticas ADD CONSTRAINT cat_secuencias_didacticas_materiales_nivel_check CHECK ((materiales_nivel = ANY (ARRAY['basicos'::text, 'naturales'::text, 'tecnologicos'::text, 'mixto'::text, 'BTH'::text])));

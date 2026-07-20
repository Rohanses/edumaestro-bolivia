-- ─────────────────────────────────────────────────────────────────────────────
-- Nivel "Especial" (Ámbito de Educación Especial — Guía Metodológica 2026)
--
-- Nueva modalidad de la app (chip «Esp.»): PDC del ámbito de Educación
-- Especial, modalidad directa en Centros de Educación Especial. v1 arranca con
-- el área de atención Discapacidad Intelectual y su Currículo Específico
-- (niveles de Independencia Personal 1°-2° e Independencia Social 1°-6°).
--
-- Se amplían los CHECK de `nivel` en pdcs y en las tablas del catálogo para
-- aceptar 'Especial' (los contenidos del currículo específico se cargan como
-- nivel='Especial' con área/grado propios). 'Modular' ya existe en pdcs (reusa
-- el catálogo de Secundaria, no necesita entrar al catálogo).
-- Idempotente: re-ejecutar es seguro.
-- ─────────────────────────────────────────────────────────────────────────────

ALTER TABLE public.pdcs DROP CONSTRAINT IF EXISTS pdcs_nivel_check;
ALTER TABLE public.pdcs
  ADD CONSTRAINT pdcs_nivel_check
  CHECK (nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Modular', 'Especial'));

ALTER TABLE public.cat_contenidos DROP CONSTRAINT IF EXISTS cat_contenidos_nivel_check;
ALTER TABLE public.cat_contenidos
  ADD CONSTRAINT cat_contenidos_nivel_check
  CHECK (nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Especial'));

ALTER TABLE public.cat_objetivos_aprendizaje DROP CONSTRAINT IF EXISTS cat_objetivos_aprendizaje_nivel_check;
ALTER TABLE public.cat_objetivos_aprendizaje
  ADD CONSTRAINT cat_objetivos_aprendizaje_nivel_check
  CHECK (nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Especial'));

ALTER TABLE public.cat_objetivos_holisticos DROP CONSTRAINT IF EXISTS cat_objetivos_holisticos_nivel_check;
ALTER TABLE public.cat_objetivos_holisticos
  ADD CONSTRAINT cat_objetivos_holisticos_nivel_check
  CHECK (nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Especial'));

ALTER TABLE public.cat_momentos_formativos DROP CONSTRAINT IF EXISTS cat_momentos_formativos_nivel_check;
ALTER TABLE public.cat_momentos_formativos
  ADD CONSTRAINT cat_momentos_formativos_nivel_check
  CHECK (nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Especial'));

ALTER TABLE public.cat_criterios_evaluacion DROP CONSTRAINT IF EXISTS cat_criterios_evaluacion_nivel_check;
ALTER TABLE public.cat_criterios_evaluacion
  ADD CONSTRAINT cat_criterios_evaluacion_nivel_check
  CHECK (nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Especial'));

ALTER TABLE public.cat_recursos_didacticos DROP CONSTRAINT IF EXISTS cat_recursos_didacticos_nivel_check;
ALTER TABLE public.cat_recursos_didacticos
  ADD CONSTRAINT cat_recursos_didacticos_nivel_check
  CHECK (nivel IS NULL OR nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Especial'));

ALTER TABLE public.cat_adaptaciones DROP CONSTRAINT IF EXISTS cat_adaptaciones_nivel_check;
ALTER TABLE public.cat_adaptaciones
  ADD CONSTRAINT cat_adaptaciones_nivel_check
  CHECK (nivel IS NULL OR nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Especial'));

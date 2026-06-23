-- ════════════════════════════════════════════════════════════════════
-- EduMaestro Bolivia — Banco de adaptaciones curriculares precargadas
-- ════════════════════════════════════════════════════════════════════
-- Ejecutar DESPUÉS de catalogo-schema.sql.
-- Idempotente: IF NOT EXISTS + DROP/CREATE en policies.
--
-- A diferencia del resto del catálogo (indexado por nivel/area/grado/
-- trimestre), este banco se indexa por TIPO DE NECESIDAD EDUCATIVA. Son
-- sugerencias reutilizables que el docente filtra al llenar la sección de
-- Adaptaciones Curriculares del PDC. tipo_nee usa los MISMOS strings que
-- TIPOS_NEE en src/components/AdaptacionesCurriculares.jsx.
-- ════════════════════════════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS public.cat_adaptaciones (
  id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo_nee    text NOT NULL CHECK (tipo_nee IN (
                'Discapacidad','Talento extraordinario','TDAH','TEA',
                'Dificultad de aprendizaje','Otro')),
  subtipo     text DEFAULT '',                  -- ej. 'visual','auditiva','motora','intelectual','dislexia'
  ambito      text NOT NULL DEFAULT 'significativa'
                CHECK (ambito IN ('general','significativa')),
  categoria   text NOT NULL CHECK (categoria IN
                ('acceso','metodologia','contenido','evaluacion')),
  nivel       text CHECK (nivel IN ('Inicial','Primaria','Secundaria')),  -- NULL = todos
  area        text DEFAULT '',                  -- '' = todas las áreas
  etiqueta    text NOT NULL,                    -- título corto para el selector
  adaptacion  text NOT NULL,                    -- texto sugerido (editable por el docente)
  criterio    text DEFAULT '',                  -- criterio de evaluación sugerido
  orden       smallint DEFAULT 0,
  notas       text DEFAULT '',
  created_at  timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_adaptaciones_filtros
  ON public.cat_adaptaciones (tipo_nee, ambito, categoria);

-- Lectura pública a usuarios autenticados (no hay datos personales).
ALTER TABLE public.cat_adaptaciones ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS catalogo_lectura_auth ON public.cat_adaptaciones;
CREATE POLICY catalogo_lectura_auth ON public.cat_adaptaciones
  FOR SELECT TO authenticated USING (true);

-- ════════════════════════════════════════════════════════════════════
-- MIGRACIÓN V2 — EduMaestro Bolivia
-- Ejecutar DESPUÉS de schema.sql + catalogo-schema.sql + schema-secuencias.sql
-- Idempotente: usa ADD COLUMN IF NOT EXISTS y CREATE TABLE IF NOT EXISTS
-- ════════════════════════════════════════════════════════════════════

-- ── 1. pdcs: columna pdc_areas (PDC multi-área, array completo) ──────
ALTER TABLE public.pdcs
  ADD COLUMN IF NOT EXISTS pdc_areas jsonb DEFAULT '[]'::jsonb;

-- ── 2. cat_secuencias_didacticas: columnas de comunidad y calidad ────
ALTER TABLE public.cat_secuencias_didacticas
  ADD COLUMN IF NOT EXISTS origen text NOT NULL DEFAULT 'oficial'
    CHECK (origen IN ('oficial','comunidad','personal')),
  ADD COLUMN IF NOT EXISTS estado_comunidad text DEFAULT NULL
    CHECK (estado_comunidad IN ('pendiente','aprobada','recomendada','rechazada')),
  ADD COLUMN IF NOT EXISTS estrellas_promedio numeric(3,2) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS total_votos integer NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS total_reportes integer NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS created_by uuid REFERENCES public.users(id) ON DELETE SET NULL;

CREATE INDEX IF NOT EXISTS idx_secuencias_origen
  ON public.cat_secuencias_didacticas (origen);
CREATE INDEX IF NOT EXISTS idx_secuencias_estado
  ON public.cat_secuencias_didacticas (estado_comunidad)
  WHERE estado_comunidad IS NOT NULL;

-- ── 3. cat_recursos_transversales ────────────────────────────────────
-- Recursos que aparecen en TODOS los PDCs de un nivel/área
-- (texto del Ministerio, prontuario, etc.)
CREATE TABLE IF NOT EXISTS public.cat_recursos_transversales (
  id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel       text CHECK (nivel IN ('Inicial','Primaria','Secundaria')),  -- NULL = todos
  area        text,                                                        -- NULL = todas
  titulo      text NOT NULL,
  descripcion text DEFAULT '',
  autor       text DEFAULT '',
  anio        smallint,
  url         text DEFAULT '',
  orden       integer NOT NULL DEFAULT 0,
  created_at  timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_transversales_nivel
  ON public.cat_recursos_transversales (nivel, area);

ALTER TABLE public.cat_recursos_transversales ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS transversales_lectura ON public.cat_recursos_transversales;
CREATE POLICY transversales_lectura ON public.cat_recursos_transversales
  FOR SELECT TO authenticated USING (true);

-- ── 4. Seed: recursos transversales del Ministerio ───────────────────
INSERT INTO public.cat_recursos_transversales (nivel, area, titulo, autor, anio, orden)
VALUES
  (NULL, NULL,
   'Texto de aprendizaje del nivel y área (Ministerio de Educación)',
   'Ministerio de Educación del Estado Plurinacional de Bolivia', 2025, 1),
  (NULL, NULL,
   'Prontuario de mis aprendizajes (Ministerio de Educación)',
   'Ministerio de Educación del Estado Plurinacional de Bolivia', 2024, 2),
  ('Inicial', NULL,
   'Material de aprendizaje — Nivel Inicial en Familia Comunitaria (Ministerio de Educación)',
   'Ministerio de Educación', 2025, 3),
  ('Primaria', NULL,
   'Cuaderno de trabajo — Educación Primaria Comunitaria Vocacional (Ministerio de Educación)',
   'Ministerio de Educación', 2025, 4),
  ('Secundaria', NULL,
   'Texto de aprendizaje — Educación Secundaria Comunitaria Productiva (Ministerio de Educación)',
   'Ministerio de Educación', 2025, 5)
ON CONFLICT DO NOTHING;

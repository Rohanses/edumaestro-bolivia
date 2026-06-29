-- ════════════════════════════════════════════════════════════════════
-- Objetivo holístico POR CONTEXTO (nivel · área · grado · trimestre)
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: hasta ahora el objetivo holístico era un texto fijo por NIVEL
-- (constante OBJETIVOS_HOLISTICOS en src/constants/sep.js), igual para todo
-- PDC del nivel. La RM lo plantea por área/grado/trimestre, como el objetivo
-- de aprendizaje. Esta migración crea el catálogo para que la app lo traiga
-- por contexto; si no hay fila, la app cae al texto de nivel (fallback) y el
-- docente siempre puede editarlo.
--
-- QUÉ HACE:
--   1) Crea la tabla cat_objetivos_holisticos (1 fila por contexto).
--   2) Lectura para cualquier autenticado; escritura sólo admin (is_admin()).
--   3) Inserta un EJEMPLO real (Primaria · Comunicación y Lenguajes · 3° · T1)
--      como MODELO para replicar. Idempotente: re-ejecutarlo no duplica.
--
-- CÓMO USAR: ejecútalo en el SQL editor de Supabase. Para cargar más contextos,
-- copia el bloque INSERT del final y cambia nivel/area/grado/trimestre/texto.
-- ════════════════════════════════════════════════════════════════════

-- ── 1. Tabla ────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.cat_objetivos_holisticos (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel      text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area       text NOT NULL,
  grado      text NOT NULL,                -- "1°","2°",... o "Sala 1" (Inicial)
  trimestre  smallint NOT NULL CHECK (trimestre BETWEEN 1 AND 3),
  texto      text NOT NULL,                -- objetivo holístico redactado para el contexto
  notas      text DEFAULT '',              -- comentarios del pedagogo
  created_at timestamptz DEFAULT now()
);

-- Un objetivo holístico por contexto: evita duplicados al re-sembrar.
CREATE UNIQUE INDEX IF NOT EXISTS uq_holisticos_contexto
  ON public.cat_objetivos_holisticos (nivel, area, grado, trimestre);

-- ── 2. RLS: lectura pública (autenticados), escritura sólo admin ────
ALTER TABLE public.cat_objetivos_holisticos ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS catalogo_lectura_auth ON public.cat_objetivos_holisticos;
CREATE POLICY catalogo_lectura_auth ON public.cat_objetivos_holisticos
  FOR SELECT TO authenticated USING (true);

-- is_admin() viene de supabase/admin-schema.sql (ya aplicado en prod).
DROP POLICY IF EXISTS holisticos_admin_insert ON public.cat_objetivos_holisticos;
CREATE POLICY holisticos_admin_insert ON public.cat_objetivos_holisticos
  FOR INSERT TO authenticated WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS holisticos_admin_update ON public.cat_objetivos_holisticos;
CREATE POLICY holisticos_admin_update ON public.cat_objetivos_holisticos
  FOR UPDATE TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS holisticos_admin_delete ON public.cat_objetivos_holisticos;
CREATE POLICY holisticos_admin_delete ON public.cat_objetivos_holisticos
  FOR DELETE TO authenticated USING (public.is_admin());

-- ── 3. Semilla MODELO (replicar por contexto) ───────────────────────
-- BORRADOR pedagógico derivado de los contenidos reales del seed; revísalo.
INSERT INTO public.cat_objetivos_holisticos (nivel, area, grado, trimestre, texto, notas)
VALUES (
  'Primaria',
  'Comunicación y Lenguajes',
  '3°',
  1,
  'Desarrollamos actitudes de respeto y responsabilidad en la convivencia comunitaria, comprendiendo las características y los saberes de los textos narrativos de nuestra tradición oral, mediante la lectura y la producción escrita creativa, para comunicarnos con claridad y asumir decisiones que valoren y fortalezcan la diversidad lingüística y cultural de nuestra comunidad.',
  'Modelo inicial (integra Ser/Saber/Hacer/Decidir) — revisar y replicar a otros contextos.'
)
ON CONFLICT (nivel, area, grado, trimestre) DO NOTHING;

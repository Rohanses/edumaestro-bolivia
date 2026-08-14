-- ════════════════════════════════════════════════════════════════════
-- Biblioteca: CATEGORÍAS ADMINISTRABLES (2026-08-10)
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: las categorías vivían en una constante del front
-- (src/constants/biblioteca.js), así que añadir una exigía un deploy. El
-- administrador necesita crearlas/editarlas desde el panel.
--
-- QUÉ HACE:
--   1) Tabla biblioteca_categorias (id texto = el mismo valor que ya guarda
--      biblioteca_documentos.categoria, para NO romper lo existente).
--   2) RLS: cualquier autenticado LEE las activas; sólo is_admin() escribe.
--   3) Siembra las 6 categorías actuales con sus ids originales.
--
-- NOTA: no se agrega FK desde biblioteca_documentos.categoria a propósito, para
-- que borrar una categoría nunca borre documentos en cascada; el front resuelve
-- la etiqueta y cae al id crudo si la categoría ya no existe.
--
-- Idempotente. Ejecutar en el SQL Editor de Supabase.
-- ════════════════════════════════════════════════════════════════════

-- ── 1. Tabla ────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.biblioteca_categorias (
  id         text PRIMARY KEY,                 -- slug: 'evaluaciones', 'cuadernos'…
  etiqueta   text NOT NULL,                    -- nombre visible
  emoji      text DEFAULT '📎',
  orden      integer NOT NULL DEFAULT 100,
  activa     boolean NOT NULL DEFAULT true,
  created_at timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_biblioteca_categorias_orden
  ON public.biblioteca_categorias (activa, orden, etiqueta);

-- ── 2. RLS ──────────────────────────────────────────────────────────
ALTER TABLE public.biblioteca_categorias ENABLE ROW LEVEL SECURITY;

-- Docente: ve las activas. Admin: ve todas (incluidas las desactivadas).
DROP POLICY IF EXISTS biblioteca_categorias_lee ON public.biblioteca_categorias;
CREATE POLICY biblioteca_categorias_lee ON public.biblioteca_categorias
  FOR SELECT TO authenticated
  USING (activa OR public.is_admin());

-- Sólo el admin crea/edita/borra categorías.
DROP POLICY IF EXISTS biblioteca_categorias_admin ON public.biblioteca_categorias;
CREATE POLICY biblioteca_categorias_admin ON public.biblioteca_categorias
  FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ── 3. Siembra (mismos ids que la constante del front) ──────────────
INSERT INTO public.biblioteca_categorias (id, etiqueta, emoji, orden) VALUES
  ('evaluaciones',  'Evaluaciones',          '📝', 10),
  ('cuadernos',     'Cuadernos pedagógicos', '📓', 20),
  ('certificados',  'Certificados y actas',  '🎓', 30),
  ('planificacion', 'Planificación',         '🗂️', 40),
  ('comunicados',   'Comunicados y notas',   '📢', 50),
  ('otros',         'Otros',                 '📎', 60)
ON CONFLICT (id) DO NOTHING;

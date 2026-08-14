-- ════════════════════════════════════════════════════════════════════
-- Tutoriales y videos de ayuda (2026-08-10)
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: muchos docentes llegan sin saber usar la plataforma. Un apartado de
-- tutoriales en video baja la fricción y reduce las consultas por WhatsApp.
--
-- DECISIÓN: los videos NO se suben a Storage; se guarda el enlace de YouTube y
-- se reproduce embebido. Es gratis, rápido y sin costo de almacenamiento.
--
-- QUÉ HACE:
--   1) Tabla `tutoriales` (título, descripción, video de YouTube, sección…).
--   2) RLS: cualquier autenticado LEE los publicados; sólo is_admin() escribe.
--
-- Idempotente. Ejecutar en el SQL Editor de Supabase.
-- ════════════════════════════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS public.tutoriales (
  id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo      text NOT NULL,
  descripcion text DEFAULT '',
  youtube_id  text NOT NULL,                  -- sólo el id (ej. 'dQw4w9WgXcQ')
  seccion     text NOT NULL DEFAULT 'general',-- agrupa la lista (PDC, Cuaderno…)
  orden       integer NOT NULL DEFAULT 100,
  publicado   boolean NOT NULL DEFAULT true,
  created_at  timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_tutoriales_orden
  ON public.tutoriales (publicado, seccion, orden, created_at DESC);

ALTER TABLE public.tutoriales ENABLE ROW LEVEL SECURITY;

-- Docente: ve los publicados. Admin: ve todos (incluye borradores).
DROP POLICY IF EXISTS tutoriales_lee ON public.tutoriales;
CREATE POLICY tutoriales_lee ON public.tutoriales
  FOR SELECT TO authenticated
  USING (publicado OR public.is_admin());

-- Sólo el admin crea/edita/borra.
DROP POLICY IF EXISTS tutoriales_admin ON public.tutoriales;
CREATE POLICY tutoriales_admin ON public.tutoriales
  FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

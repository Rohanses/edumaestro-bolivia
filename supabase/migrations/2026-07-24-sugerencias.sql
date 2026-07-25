-- ════════════════════════════════════════════════════════════════════
-- Buzón de sugerencias y opiniones
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: dar a las y los docentes un canal dentro de la app para opinar,
-- sugerir mejoras o reportar problemas/contenido, complementando el WhatsApp.
-- Deja un registro ordenado que el admin lee desde el panel (pestaña Sugerencias).
--
-- QUÉ HACE:
--   1) Tabla sugerencias (tipo + mensaje + email opcional + user opcional).
--   2) RLS: cualquiera inserta (también sin sesión, con mensaje acotado);
--      sólo el admin lee y actualiza (marcar atendida). Nadie borra por RLS.
-- is_admin() viene de supabase/admin-schema.sql (ya aplicado en prod).
-- Idempotente.
-- ════════════════════════════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS public.sugerencias (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  tipo       text NOT NULL DEFAULT 'otro'
             CHECK (tipo IN ('sugerencia', 'problema', 'contenido', 'otro')),
  mensaje    text NOT NULL CHECK (char_length(mensaje) BETWEEN 10 AND 2000),
  email      text CHECK (email IS NULL OR char_length(email) <= 160),
  user_id    uuid REFERENCES public.users(id) ON DELETE SET NULL,
  atendida   boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_sugerencias_pendientes
  ON public.sugerencias (atendida, created_at DESC);

ALTER TABLE public.sugerencias ENABLE ROW LEVEL SECURITY;

-- Insertar puede cualquiera (el buzón está disponible sin sesión desde el pie
-- de la landing). El CHECK del mensaje acota el tamaño; el resto de columnas
-- sensibles (atendida) quedan en su DEFAULT.
DROP POLICY IF EXISTS sugerencias_inserta_todos ON public.sugerencias;
CREATE POLICY sugerencias_inserta_todos ON public.sugerencias
  FOR INSERT TO anon, authenticated
  WITH CHECK (atendida = false);

-- Leer, sólo el admin.
DROP POLICY IF EXISTS sugerencias_lee_admin ON public.sugerencias;
CREATE POLICY sugerencias_lee_admin ON public.sugerencias
  FOR SELECT TO authenticated USING (public.is_admin());

-- Actualizar (marcar atendida/pendiente), sólo el admin.
DROP POLICY IF EXISTS sugerencias_actualiza_admin ON public.sugerencias;
CREATE POLICY sugerencias_actualiza_admin ON public.sugerencias
  FOR UPDATE TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());

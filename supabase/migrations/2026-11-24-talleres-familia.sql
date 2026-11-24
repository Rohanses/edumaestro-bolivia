-- Talleres para niños en el Espacio familia (dueño, 24-11-2026).
--
-- Cada taller tiene dos partes: la teoría en la app (lecciones cortas, en
-- orden) y la práctica presencial un día a la semana. La mayoría son gratis
-- (precio_bs = 0); la inscripción es por WhatsApp con quien lo organiza, así
-- que aquí no se guarda ninguna inscripción ni dato del niño.
--   • talleres: lo que ven los papás. Sólo los publicados; el admin ve todos.
--   • taller_lecciones: la teoría. Abierta a todas las familias con sesión,
--     aunque no tengan pase: sirve de muestra y atrae (dueño, 24-11-2026).
--   • taller_avance: qué lección marcó como hecha cada cuenta. El admin lo
--     cuenta para saber si las lecciones se usan.
--
-- Idempotente. Orden: primero el frontend (sin estas tablas la sección de
-- talleres simplemente no aparece), luego esto.

CREATE TABLE IF NOT EXISTS public.talleres (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo text NOT NULL,
  descripcion text NOT NULL DEFAULT '',
  emoji text NOT NULL DEFAULT '🎨',
  edad_min integer,
  edad_max integer,
  precio_bs numeric NOT NULL DEFAULT 0 CHECK (precio_bs >= 0),
  dia_practica text NOT NULL DEFAULT '',
  lugar text NOT NULL DEFAULT '',
  mapa_url text NOT NULL DEFAULT '',
  llevar text NOT NULL DEFAULT '',
  fecha_inicio date,
  fecha_fin date,
  cupos integer,
  whatsapp text NOT NULL DEFAULT '',
  publicado boolean NOT NULL DEFAULT false,
  orden integer NOT NULL DEFAULT 0,
  creado timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.taller_lecciones (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  taller_id uuid NOT NULL REFERENCES public.talleres(id) ON DELETE CASCADE,
  orden integer NOT NULL DEFAULT 0,
  titulo text NOT NULL,
  texto text NOT NULL DEFAULT '',
  video_url text NOT NULL DEFAULT '',
  actividad text NOT NULL DEFAULT '',
  creado timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS taller_lecciones_taller_idx ON public.taller_lecciones (taller_id, orden);

CREATE TABLE IF NOT EXISTS public.taller_avance (
  user_id uuid NOT NULL DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE,
  leccion_id uuid NOT NULL REFERENCES public.taller_lecciones(id) ON DELETE CASCADE,
  hecho timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, leccion_id)
);

ALTER TABLE public.talleres ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.taller_lecciones ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.taller_avance ENABLE ROW LEVEL SECURITY;

-- Talleres: los publicados para cualquiera con sesión; todo para el admin.
DROP POLICY IF EXISTS talleres_leer ON public.talleres;
CREATE POLICY talleres_leer ON public.talleres FOR SELECT TO authenticated
  USING (publicado OR public.is_admin());
DROP POLICY IF EXISTS talleres_admin ON public.talleres;
CREATE POLICY talleres_admin ON public.talleres FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

-- Lecciones: las de un taller publicado; todo para el admin.
DROP POLICY IF EXISTS taller_lecciones_leer ON public.taller_lecciones;
CREATE POLICY taller_lecciones_leer ON public.taller_lecciones FOR SELECT TO authenticated
  USING (
    public.is_admin()
    OR EXISTS (SELECT 1 FROM public.talleres t WHERE t.id = taller_id AND t.publicado)
  );
DROP POLICY IF EXISTS taller_lecciones_admin ON public.taller_lecciones;
CREATE POLICY taller_lecciones_admin ON public.taller_lecciones FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

-- Avance: cada cuenta el suyo; el admin lee todos para contar.
DROP POLICY IF EXISTS taller_avance_propio ON public.taller_avance;
CREATE POLICY taller_avance_propio ON public.taller_avance FOR ALL TO authenticated
  USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());
DROP POLICY IF EXISTS taller_avance_admin ON public.taller_avance;
CREATE POLICY taller_avance_admin ON public.taller_avance FOR SELECT TO authenticated
  USING (public.is_admin());

GRANT SELECT, INSERT, UPDATE, DELETE ON public.talleres TO authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.taller_lecciones TO authenticated;
GRANT SELECT, INSERT, DELETE ON public.taller_avance TO authenticated;

-- Talleres de vacaciones (dueño, 12-12-2026): inscripción con un toque, mínimo de
-- inscritos para empezar la práctica, votar el próximo taller, muro de logros y
-- maestros que quieren dar talleres. Va junto a 2026-12-12-talleres-clase-virtual.sql.
--
-- Orden de despliegue: primero el frontend (sin estas tablas, la app no ofrece
-- inscribirse y todo lo demás sigue igual), después esta migración. Idempotente.

-- ── Mínimo de inscritos ────────────────────────────────────────────────────────
-- 0 = sin mínimo. La teoría en la app está abierta siempre; el mínimo sólo decide
-- cuándo arranca la práctica en vivo.
ALTER TABLE public.talleres
  ADD COLUMN IF NOT EXISTS minimo_inscritos smallint NOT NULL DEFAULT 0
    CHECK (minimo_inscritos BETWEEN 0 AND 500);

-- ── Inscripciones ──────────────────────────────────────────────────────────────
-- Un niño por fila: el papá inscribe a su hijo (familia_hijos), no a la cuenta.
CREATE TABLE IF NOT EXISTS public.taller_inscripciones (
  id        uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  taller_id uuid NOT NULL REFERENCES public.talleres(id) ON DELETE CASCADE,
  hijo_id   uuid NOT NULL REFERENCES public.familia_hijos(id) ON DELETE CASCADE,
  user_id   uuid NOT NULL DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE,
  creado    timestamptz NOT NULL DEFAULT now(),
  UNIQUE (taller_id, hijo_id)
);
CREATE INDEX IF NOT EXISTS taller_inscripciones_user_idx ON public.taller_inscripciones (user_id);
ALTER TABLE public.taller_inscripciones ENABLE ROW LEVEL SECURITY;

-- Cada papá ve y maneja las de sus hijos; no puede inscribir a un niño ajeno.
DROP POLICY IF EXISTS taller_inscripciones_propias ON public.taller_inscripciones;
CREATE POLICY taller_inscripciones_propias ON public.taller_inscripciones
  FOR ALL TO authenticated
  USING (user_id = auth.uid())
  WITH CHECK (
    user_id = auth.uid()
    AND EXISTS (SELECT 1 FROM public.familia_hijos h WHERE h.id = hijo_id AND h.padre_id = auth.uid())
    AND EXISTS (SELECT 1 FROM public.talleres t WHERE t.id = taller_id AND t.publicado)
  );
DROP POLICY IF EXISTS taller_inscripciones_admin ON public.taller_inscripciones;
CREATE POLICY taller_inscripciones_admin ON public.taller_inscripciones
  FOR SELECT TO authenticated USING (public.is_admin());

-- Cuántos van por taller, para «7 de 10 inscritos». Sólo el número: nadie ve
-- quiénes son los otros niños.
CREATE OR REPLACE FUNCTION public.taller_inscritos_conteo()
RETURNS TABLE (taller_id uuid, inscritos int)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT i.taller_id, count(*)::int
  FROM public.taller_inscripciones i
  JOIN public.talleres t ON t.id = i.taller_id
  WHERE t.publicado OR public.is_admin()
  GROUP BY i.taller_id
$$;
REVOKE ALL ON FUNCTION public.taller_inscritos_conteo() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.taller_inscritos_conteo() TO authenticated;

-- La lista del admin: niño, curso y el papá con su WhatsApp para avisar.
CREATE OR REPLACE FUNCTION public.taller_inscritos_admin()
RETURNS TABLE (
  taller_id uuid, hijo_id uuid, apodo text, nivel text, grado smallint,
  padre text, telefono text, email text, creado timestamptz
)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT i.taller_id, i.hijo_id, h.apodo, h.nivel, h.grado,
         coalesce(u.nombre_completo, ''), coalesce(u.telefono, ''), coalesce(u.email, ''), i.creado
  FROM public.taller_inscripciones i
  JOIN public.familia_hijos h ON h.id = i.hijo_id
  LEFT JOIN public.users u ON u.id = i.user_id
  WHERE public.is_admin()
  ORDER BY i.creado
$$;
REVOKE ALL ON FUNCTION public.taller_inscritos_admin() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.taller_inscritos_admin() TO authenticated;

-- ── Votar el próximo taller ────────────────────────────────────────────────────
-- `idea` es la clave de la lista de ideas del código (lib/talleresIdeas.js).
CREATE TABLE IF NOT EXISTS public.taller_votos (
  user_id uuid NOT NULL DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE,
  idea    text NOT NULL CHECK (idea ~ '^[a-z0-9-]{2,40}$'),
  creado  timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, idea)
);
ALTER TABLE public.taller_votos ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS taller_votos_propios ON public.taller_votos;
CREATE POLICY taller_votos_propios ON public.taller_votos
  FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE OR REPLACE FUNCTION public.taller_votos_conteo()
RETURNS TABLE (idea text, votos int)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT v.idea, count(*)::int FROM public.taller_votos v GROUP BY v.idea
$$;
REVOKE ALL ON FUNCTION public.taller_votos_conteo() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.taller_votos_conteo() TO authenticated;

-- ── Muro de logros ─────────────────────────────────────────────────────────────
-- Lo ven sólo las familias inscritas en ese taller (y el admin): son fotos de
-- niños. Cada familia decide si sube la suya.
CREATE OR REPLACE FUNCTION public.inscrito_en_taller(t uuid)
RETURNS boolean LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (SELECT 1 FROM public.taller_inscripciones i WHERE i.taller_id = t AND i.user_id = auth.uid())
$$;
REVOKE ALL ON FUNCTION public.inscrito_en_taller(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.inscrito_en_taller(uuid) TO authenticated;

CREATE TABLE IF NOT EXISTS public.taller_logros (
  id        uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  taller_id uuid NOT NULL REFERENCES public.talleres(id) ON DELETE CASCADE,
  hijo_id   uuid NOT NULL REFERENCES public.familia_hijos(id) ON DELETE CASCADE,
  user_id   uuid NOT NULL DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE,
  texto     text NOT NULL DEFAULT '' CHECK (char_length(texto) <= 280),
  foto      text NOT NULL DEFAULT '',
  creado    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS taller_logros_taller_idx ON public.taller_logros (taller_id, creado DESC);
ALTER TABLE public.taller_logros ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS taller_logros_leer ON public.taller_logros;
CREATE POLICY taller_logros_leer ON public.taller_logros FOR SELECT TO authenticated
  USING (public.is_admin() OR public.inscrito_en_taller(taller_id));
DROP POLICY IF EXISTS taller_logros_subir ON public.taller_logros;
CREATE POLICY taller_logros_subir ON public.taller_logros FOR INSERT TO authenticated
  WITH CHECK (
    user_id = auth.uid()
    AND EXISTS (
      SELECT 1 FROM public.taller_inscripciones i
      WHERE i.taller_id = taller_logros.taller_id AND i.hijo_id = taller_logros.hijo_id
        AND i.user_id = auth.uid()
    )
  );
DROP POLICY IF EXISTS taller_logros_borrar ON public.taller_logros;
CREATE POLICY taller_logros_borrar ON public.taller_logros FOR DELETE TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());

-- Fotos: talleres-logros/<taller_id>/<user_id>/<archivo>. Privado, 2 MB, imágenes.
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES ('talleres-logros', 'talleres-logros', false, 2097152,
        ARRAY['image/jpeg', 'image/png', 'image/webp'])
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS talleres_logros_leer ON storage.objects;
CREATE POLICY talleres_logros_leer ON storage.objects FOR SELECT TO authenticated
  USING (
    bucket_id = 'talleres-logros'
    AND (public.is_admin() OR public.inscrito_en_taller(((storage.foldername(name))[1])::uuid))
  );
DROP POLICY IF EXISTS talleres_logros_subir ON storage.objects;
CREATE POLICY talleres_logros_subir ON storage.objects FOR INSERT TO authenticated
  WITH CHECK (
    bucket_id = 'talleres-logros'
    AND (storage.foldername(name))[2] = auth.uid()::text
    AND public.inscrito_en_taller(((storage.foldername(name))[1])::uuid)
  );
DROP POLICY IF EXISTS talleres_logros_borrar ON storage.objects;
CREATE POLICY talleres_logros_borrar ON storage.objects FOR DELETE TO authenticated
  USING (
    bucket_id = 'talleres-logros'
    AND ((storage.foldername(name))[2] = auth.uid()::text OR public.is_admin())
  );

-- ── Maestros que quieren dar talleres ──────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.taller_talleristas (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  -- public.users (no auth.users) para que el admin lea el nombre con un embed.
  user_id        uuid NOT NULL DEFAULT auth.uid() UNIQUE REFERENCES public.users(id) ON DELETE CASCADE,
  talleres       text NOT NULL DEFAULT '' CHECK (char_length(talleres) <= 300),
  experiencia    text NOT NULL DEFAULT '' CHECK (char_length(experiencia) <= 600),
  modalidad      text NOT NULL DEFAULT 'virtual' CHECK (modalidad IN ('presencial', 'virtual', 'las dos')),
  lugar          text NOT NULL DEFAULT '' CHECK (char_length(lugar) <= 120),
  telefono       text NOT NULL DEFAULT '' CHECK (char_length(telefono) <= 20),
  estado         text NOT NULL DEFAULT 'nuevo' CHECK (estado IN ('nuevo', 'contactado', 'aceptado', 'descartado')),
  creado         timestamptz NOT NULL DEFAULT now()
);
ALTER TABLE public.taller_talleristas ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS taller_talleristas_propio ON public.taller_talleristas;
CREATE POLICY taller_talleristas_propio ON public.taller_talleristas
  FOR SELECT TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());
-- El maestro la manda una vez (estado 'nuevo'); el estado lo cambia sólo el admin.
DROP POLICY IF EXISTS taller_talleristas_enviar ON public.taller_talleristas;
CREATE POLICY taller_talleristas_enviar ON public.taller_talleristas
  FOR INSERT TO authenticated
  WITH CHECK (user_id = auth.uid() AND estado = 'nuevo');
DROP POLICY IF EXISTS taller_talleristas_admin ON public.taller_talleristas;
CREATE POLICY taller_talleristas_admin ON public.taller_talleristas
  FOR UPDATE TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

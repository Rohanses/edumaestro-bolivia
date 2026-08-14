-- ════════════════════════════════════════════════════════════════════════════
-- MIGRACIONES 2026-08-10 — las 3 juntas, en un solo pegado
-- ════════════════════════════════════════════════════════════════════════════
-- Contiene, en orden:
--   1) Biblioteca: categorías administrables desde el panel del admin.
--   2) Perfil del maestro: foto (avatar) + «Mis documentos» privados.
--   3) Tutoriales y videos de ayuda (YouTube embebido).
--
-- CÓMO APLICARLO
--   Supabase → tu proyecto → SQL Editor → New query → pegar TODO → Run.
--   Debe terminar con «Success. No rows returned».
--
-- Es IDEMPOTENTE: si lo corres dos veces no duplica ni rompe nada.
-- Requiere que exista la función public.is_admin() (ya la usa la Biblioteca).
--
-- Fuente: copia consolidada de supabase/migrations/2026-08-10-*.sql
-- ════════════════════════════════════════════════════════════════════════════


-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║ 1 de 3 — BIBLIOTECA: CATEGORÍAS ADMINISTRABLES                           ║
-- ╚══════════════════════════════════════════════════════════════════════════╝
-- Las categorías vivían en una constante del front, así que añadir una exigía un
-- deploy. Ahora se crean/editan desde el panel. El `id` es el MISMO valor que ya
-- guarda biblioteca_documentos.categoria, para no romper lo existente.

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

-- Siembra las 6 categorías actuales con sus ids originales.
INSERT INTO public.biblioteca_categorias (id, etiqueta, emoji, orden) VALUES
  ('evaluaciones',  'Evaluaciones',          '📝', 10),
  ('cuadernos',     'Cuadernos pedagógicos', '📓', 20),
  ('certificados',  'Certificados y actas',  '🎓', 30),
  ('planificacion', 'Planificación',         '🗂️', 40),
  ('comunicados',   'Comunicados y notas',   '📢', 50),
  ('otros',         'Otros',                 '📎', 60)
ON CONFLICT (id) DO NOTHING;


-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║ 2 de 3 — PERFIL: FOTO (avatar) y MIS DOCUMENTOS privados                 ║
-- ╚══════════════════════════════════════════════════════════════════════════╝
-- Personaliza la cuenta (la foto se ve en la app) y le da al docente un casillero
-- propio para SUS documentos (título, RDA, certificados…), separado de la
-- Biblioteca (que es pública y la administra el admin).

-- 2.1 Foto de perfil
ALTER TABLE public.users ADD COLUMN IF NOT EXISTS avatar_url text;

-- 2.2 Bucket de avatares: lectura pública, escritura sólo en la carpeta propia.
INSERT INTO storage.buckets (id, name, public)
VALUES ('avatares', 'avatares', true)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS avatares_lee_todos ON storage.objects;
CREATE POLICY avatares_lee_todos ON storage.objects
  FOR SELECT TO public USING (bucket_id = 'avatares');

-- Cada quien escribe SÓLO en avatares/<auth.uid()>/…
DROP POLICY IF EXISTS avatares_sube_propio ON storage.objects;
CREATE POLICY avatares_sube_propio ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'avatares' AND (storage.foldername(name))[1] = auth.uid()::text);

DROP POLICY IF EXISTS avatares_actualiza_propio ON storage.objects;
CREATE POLICY avatares_actualiza_propio ON storage.objects
  FOR UPDATE TO authenticated
  USING (bucket_id = 'avatares' AND (storage.foldername(name))[1] = auth.uid()::text)
  WITH CHECK (bucket_id = 'avatares' AND (storage.foldername(name))[1] = auth.uid()::text);

DROP POLICY IF EXISTS avatares_borra_propio ON storage.objects;
CREATE POLICY avatares_borra_propio ON storage.objects
  FOR DELETE TO authenticated
  USING (bucket_id = 'avatares' AND (storage.foldername(name))[1] = auth.uid()::text);

-- 2.3 Mis documentos (casillero privado del docente)
CREATE TABLE IF NOT EXISTS public.mis_documentos (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  titulo         text NOT NULL,
  descripcion    text DEFAULT '',
  archivo_path   text NOT NULL,            -- 'mis-documentos/<uid>/…'
  archivo_nombre text NOT NULL,
  tipo           text DEFAULT '',
  tamano_bytes   bigint DEFAULT 0,
  created_at     timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_mis_documentos_user
  ON public.mis_documentos (user_id, created_at DESC);

ALTER TABLE public.mis_documentos ENABLE ROW LEVEL SECURITY;

-- Privacidad estricta: sólo el dueño. El admin NO entra (son documentos
-- personales del docente, no material de la plataforma).
DROP POLICY IF EXISTS mis_documentos_propio ON public.mis_documentos;
CREATE POLICY mis_documentos_propio ON public.mis_documentos
  FOR ALL TO authenticated
  USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

-- Bucket PRIVADO: sin lectura pública; se descarga con URL firmada temporal.
INSERT INTO storage.buckets (id, name, public)
VALUES ('mis-documentos', 'mis-documentos', false)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS mis_docs_lee_propio ON storage.objects;
CREATE POLICY mis_docs_lee_propio ON storage.objects
  FOR SELECT TO authenticated
  USING (bucket_id = 'mis-documentos' AND (storage.foldername(name))[1] = auth.uid()::text);

DROP POLICY IF EXISTS mis_docs_sube_propio ON storage.objects;
CREATE POLICY mis_docs_sube_propio ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'mis-documentos' AND (storage.foldername(name))[1] = auth.uid()::text);

DROP POLICY IF EXISTS mis_docs_actualiza_propio ON storage.objects;
CREATE POLICY mis_docs_actualiza_propio ON storage.objects
  FOR UPDATE TO authenticated
  USING (bucket_id = 'mis-documentos' AND (storage.foldername(name))[1] = auth.uid()::text)
  WITH CHECK (bucket_id = 'mis-documentos' AND (storage.foldername(name))[1] = auth.uid()::text);

DROP POLICY IF EXISTS mis_docs_borra_propio ON storage.objects;
CREATE POLICY mis_docs_borra_propio ON storage.objects
  FOR DELETE TO authenticated
  USING (bucket_id = 'mis-documentos' AND (storage.foldername(name))[1] = auth.uid()::text);


-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║ 3 de 3 — TUTORIALES Y VIDEOS DE AYUDA                                    ║
-- ╚══════════════════════════════════════════════════════════════════════════╝
-- Los videos NO se suben a Storage: se guarda el enlace de YouTube y se
-- reproduce embebido (gratis, rápido, sin costo de almacenamiento).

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


-- ════════════════════════════════════════════════════════════════════════════
-- FIN. Para comprobar que todo quedó bien, ejecuta scripts/verificar-supabase.sql
-- ════════════════════════════════════════════════════════════════════════════

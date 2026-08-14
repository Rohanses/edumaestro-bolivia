-- ════════════════════════════════════════════════════════════════════
-- Perfil del maestro: FOTO (avatar) y MIS DOCUMENTOS privados (2026-08-10)
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: personalizar la cuenta (foto visible en la app) y darle al docente un
-- casillero propio donde guardar SUS documentos (título, RDA, certificados…),
-- separado de la Biblioteca (que es pública y la administra el admin).
--
-- QUÉ HACE:
--   1) users.avatar_url  → URL pública de la foto de perfil.
--   2) Bucket PÚBLICO 'avatares': lectura libre (la foto se muestra en la app),
--      pero cada usuario sólo puede escribir/borrar DENTRO de su carpeta <uid>/.
--   3) Tabla mis_documentos + bucket PRIVADO 'mis-documentos':
--      RLS estricto por user_id — NADIE ve los archivos de otro, ni con el link
--      (la descarga usa URLs firmadas temporales). Máx. 20 MB por archivo.
--
-- Idempotente. Ejecutar en el SQL Editor de Supabase.
-- ════════════════════════════════════════════════════════════════════

-- ── 1. Foto de perfil en el perfil del usuario ──────────────────────
ALTER TABLE public.users ADD COLUMN IF NOT EXISTS avatar_url text;

-- ── 2. Bucket de avatares (público en lectura, privado en escritura) ─
INSERT INTO storage.buckets (id, name, public)
VALUES ('avatares', 'avatares', true)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS avatares_lee_todos ON storage.objects;
CREATE POLICY avatares_lee_todos ON storage.objects
  FOR SELECT TO public USING (bucket_id = 'avatares');

-- Cada quien escribe SÓLO en su carpeta: avatares/<auth.uid()>/…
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

-- ── 3. Mis documentos (casillero privado del docente) ───────────────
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

-- Privacidad estricta: sólo el dueño ve y manipula sus filas. El admin NO entra
-- (son documentos personales del docente, no material de la plataforma).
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

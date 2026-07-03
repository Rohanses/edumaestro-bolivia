-- ════════════════════════════════════════════════════════════════════
-- Biblioteca del maestro — documentos y formatos descargables (Fase 1)
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: los docentes necesitan formatos listos (evaluaciones, cuadernos
-- pedagógicos, certificados, actas…) que hoy circulan sueltos por WhatsApp.
-- La Biblioteca los ordena por categoría y los deja descargables para toda
-- cuenta registrada.
--
-- QUÉ HACE:
--   1) Tabla biblioteca_documentos (metadatos; el archivo vive en Storage).
--   2) Bucket público 'biblioteca' (los formatos son para compartir).
--   3) RLS: lectura de aprobados para autenticados; escritura sólo admin.
--      El campo `estado` y `subido_por` ya dejan lista la Fase 2
--      (contribuciones de docentes con moderación y crédito de recompensa).
--   4) RPC biblioteca_registrar_descarga(): contador de descargas sin abrir
--      UPDATE a los docentes.
--
-- Idempotente. Ejecutar en el SQL Editor de Supabase.
-- ════════════════════════════════════════════════════════════════════

-- ── 1. Tabla ────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.biblioteca_documentos (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo         text NOT NULL,
  descripcion    text DEFAULT '',
  categoria      text NOT NULL,               -- id de src/constants/biblioteca.js
  archivo_path   text NOT NULL,               -- ruta dentro del bucket 'biblioteca'
  archivo_nombre text NOT NULL,               -- nombre original, para el download
  tipo           text DEFAULT '',             -- extensión: docx, pdf, xlsx…
  tamano_bytes   bigint DEFAULT 0,
  estado         text NOT NULL DEFAULT 'aprobado'
                   CHECK (estado IN ('pendiente','aprobado','rechazado')),
  subido_por     uuid REFERENCES public.users(id) ON DELETE SET NULL,
  descargas      integer NOT NULL DEFAULT 0,
  created_at     timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_biblioteca_estado_categoria
  ON public.biblioteca_documentos (estado, categoria, created_at DESC);

-- ── 2. RLS ──────────────────────────────────────────────────────────
ALTER TABLE public.biblioteca_documentos ENABLE ROW LEVEL SECURITY;

-- Docente: ve sólo lo aprobado. Admin: ve todo (incluye pendientes de Fase 2).
DROP POLICY IF EXISTS biblioteca_lee_aprobados ON public.biblioteca_documentos;
CREATE POLICY biblioteca_lee_aprobados ON public.biblioteca_documentos
  FOR SELECT TO authenticated
  USING (estado = 'aprobado' OR public.is_admin());

-- Sólo admin escribe (Fase 2 añadirá INSERT de docentes en estado 'pendiente').
DROP POLICY IF EXISTS biblioteca_admin_escribe ON public.biblioteca_documentos;
CREATE POLICY biblioteca_admin_escribe ON public.biblioteca_documentos
  FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ── 3. Bucket de Storage ────────────────────────────────────────────
-- Público: los formatos son material para compartir; el gate real es la app
-- (lista sólo aprobados) y la URL no se expone fuera de la Biblioteca.
INSERT INTO storage.buckets (id, name, public)
VALUES ('biblioteca', 'biblioteca', true)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS biblioteca_lee_todos ON storage.objects;
CREATE POLICY biblioteca_lee_todos ON storage.objects
  FOR SELECT TO public USING (bucket_id = 'biblioteca');

DROP POLICY IF EXISTS biblioteca_admin_sube ON storage.objects;
CREATE POLICY biblioteca_admin_sube ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'biblioteca' AND public.is_admin());

DROP POLICY IF EXISTS biblioteca_admin_actualiza ON storage.objects;
CREATE POLICY biblioteca_admin_actualiza ON storage.objects
  FOR UPDATE TO authenticated
  USING (bucket_id = 'biblioteca' AND public.is_admin())
  WITH CHECK (bucket_id = 'biblioteca' AND public.is_admin());

DROP POLICY IF EXISTS biblioteca_admin_borra ON storage.objects;
CREATE POLICY biblioteca_admin_borra ON storage.objects
  FOR DELETE TO authenticated
  USING (bucket_id = 'biblioteca' AND public.is_admin());

-- ── 4. Contador de descargas ────────────────────────────────────────
-- SECURITY DEFINER: el docente no tiene UPDATE sobre la tabla; sólo puede
-- incrementar el contador de un documento aprobado.
CREATE OR REPLACE FUNCTION public.biblioteca_registrar_descarga(p_doc_id uuid)
RETURNS void
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
AS $$
  UPDATE biblioteca_documentos
    SET descargas = descargas + 1
    WHERE id = p_doc_id AND estado = 'aprobado';
$$;
GRANT EXECUTE ON FUNCTION public.biblioteca_registrar_descarga(uuid) TO authenticated;

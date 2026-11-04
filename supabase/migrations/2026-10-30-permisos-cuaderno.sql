-- Fotos de los PERMISOS de las licencias del Cuaderno pedagógico (30-10-2026).
--
-- Sólo los permisos suben a la cuenta: son pocos (unos 8 MB por maestro al año)
-- y son el respaldo de la licencia ante la dirección. Las fotos de las TAREAS
-- se quedan en el celular del maestro (src/lib/fotosCuaderno.js): una por
-- estudiante y por tarea llenaría el espacio gratis con dos maestros.
--
-- Privacidad: son documentos de menores (a veces un certificado médico).
-- Bucket PRIVADO; cada maestro sólo ve su carpeta `<user_id>/…`; la ruta lleva
-- un resumen del estudiante, nunca su nombre ni su RUDE; se lee con URL firmada.
--
-- Tope: 200 fotos por maestro (~20 MB con fotos de ~100 KB) y 400 KB por foto.
-- La app ya las achica; el tope está aquí para que nadie lo salte.

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES ('permisos-cuaderno', 'permisos-cuaderno', false, 409600, ARRAY['image/jpeg', 'image/png', 'image/webp'])
ON CONFLICT (id) DO UPDATE
  SET public = false,
      file_size_limit = EXCLUDED.file_size_limit,
      allowed_mime_types = EXCLUDED.allowed_mime_types;

DROP POLICY IF EXISTS permisos_lee_propio ON storage.objects;
CREATE POLICY permisos_lee_propio ON storage.objects
  FOR SELECT TO authenticated
  USING (bucket_id = 'permisos-cuaderno' AND (storage.foldername(name))[1] = auth.uid()::text);

DROP POLICY IF EXISTS permisos_sube_propio ON storage.objects;
CREATE POLICY permisos_sube_propio ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (
    bucket_id = 'permisos-cuaderno'
    AND (storage.foldername(name))[1] = auth.uid()::text
    AND (
      SELECT count(*) FROM storage.objects o
      WHERE o.bucket_id = 'permisos-cuaderno'
        AND (storage.foldername(o.name))[1] = auth.uid()::text
    ) < 200
  );

DROP POLICY IF EXISTS permisos_actualiza_propio ON storage.objects;
CREATE POLICY permisos_actualiza_propio ON storage.objects
  FOR UPDATE TO authenticated
  USING (bucket_id = 'permisos-cuaderno' AND (storage.foldername(name))[1] = auth.uid()::text)
  WITH CHECK (bucket_id = 'permisos-cuaderno' AND (storage.foldername(name))[1] = auth.uid()::text);

DROP POLICY IF EXISTS permisos_borra_propio ON storage.objects;
CREATE POLICY permisos_borra_propio ON storage.objects
  FOR DELETE TO authenticated
  USING (bucket_id = 'permisos-cuaderno' AND (storage.foldername(name))[1] = auth.uid()::text);

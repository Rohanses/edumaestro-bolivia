-- Fotos de perfil: que nadie pueda LISTAR el bucket 'avatares' (2026-12-30)
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: la política avatares_lee_todos (2026-08-10) daba SELECT sobre
-- storage.objects a cualquiera, también sin sesión. Con la clave pública de la
-- app se podía pedir la LISTA del bucket y sacar el id de cada maestro que subió
-- foto (29 el 14-12). Para mostrar la foto no hace falta: el bucket es público y
-- /storage/v1/object/public/... la sirve sin pasar por estas políticas.
--
-- QUÉ HACE: cambia esa lectura libre por una lectura de la carpeta propia
-- (avatares/<auth.uid()>/...). La necesita la app: subir con upsert, y el
-- `download` autenticado de identidadQueries.js, leen el objeto propio.
--
-- QUÉ NO CAMBIA: las fotos se siguen viendo en la app y en los PDF por su URL
-- pública; subir, cambiar y borrar la propia foto siguen igual.
--
-- Idempotente. Ejecutar en el SQL Editor de Supabase. Para volver atrás:
--   DROP POLICY avatares_lee_propio ON storage.objects;
--   CREATE POLICY avatares_lee_todos ON storage.objects
--     FOR SELECT TO public USING (bucket_id = 'avatares');
-- ════════════════════════════════════════════════════════════════════

DROP POLICY IF EXISTS avatares_lee_todos ON storage.objects;

DROP POLICY IF EXISTS avatares_lee_propio ON storage.objects;
CREATE POLICY avatares_lee_propio ON storage.objects
  FOR SELECT TO authenticated
  USING (bucket_id = 'avatares' AND (storage.foldername(name))[1] = auth.uid()::text);

-- Comprobación (debe dar 1 fila, avatares_lee_propio, rol authenticated):
-- SELECT policyname, roles FROM pg_policies
--  WHERE schemaname = 'storage' AND tablename = 'objects' AND policyname LIKE 'avatares_lee%';

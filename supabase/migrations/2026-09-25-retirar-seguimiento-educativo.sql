-- Retirar las tablas del seguimiento educativo («Mi aula» y «Familias»)
--
-- POR QUÉ. El módulo salió del código el 25-09-2026 (`59cf2ef`): estuvo
-- cerrado a la cuenta de administración desde el 11-09 y el cuaderno
-- pedagógico ya cubre lo mismo para todos. Al retirarlo sus tablas estaban
-- VACÍAS (0 registros, 0 informes, 0 mensajes, 0 documentos en el bucket).
--
-- Se aplica DESPUÉS del deploy del frontend que ya no las usa. Si algún día
-- vuelve el módulo, su creación está en 20260909222832_seguimiento_educativo.sql.
--
-- Cada borrado exige que la tabla siga vacía: si alguien hubiera escrito algo
-- entre la auditoría y la migración, se detiene en vez de perderlo.

DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM public.edu_records)
     OR EXISTS (SELECT 1 FROM public.edu_record_history)
     OR EXISTS (SELECT 1 FROM public.edu_family_reports)
     OR EXISTS (SELECT 1 FROM public.edu_family_messages)
     OR EXISTS (SELECT 1 FROM storage.objects WHERE bucket_id = 'edu-documents') THEN
    RAISE EXCEPTION 'seguimiento_con_datos: revisar antes de borrar';
  END IF;
END $$;

DROP TABLE IF EXISTS public.edu_family_messages CASCADE;
DROP TABLE IF EXISTS public.edu_family_reports CASCADE;
DROP TABLE IF EXISTS public.edu_record_history CASCADE;
DROP TABLE IF EXISTS public.edu_records CASCADE;

DROP FUNCTION IF EXISTS public.edu_guardar_registro(text, text, jsonb, integer, uuid, boolean);
DROP FUNCTION IF EXISTS public.edu_publicar_informe(text, text, jsonb);
DROP SCHEMA IF EXISTS edu_private CASCADE;

DROP POLICY IF EXISTS edu_document_read ON storage.objects;
DROP POLICY IF EXISTS edu_document_insert ON storage.objects;
DROP POLICY IF EXISTS edu_document_update ON storage.objects;

-- El bucket `edu-documents` (vacío, privado y ya sin políticas: nadie puede
-- leer ni escribir) NO se borra aquí: Supabase prohíbe borrar de las tablas de
-- storage por SQL (storage.protect_delete) y la migración entera se deshace.
-- Se elimina desde el panel: Storage → edu-documents → Delete bucket.

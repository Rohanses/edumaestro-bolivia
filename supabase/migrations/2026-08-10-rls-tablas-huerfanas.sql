-- ════════════════════════════════════════════════════════════════════
-- Cerrar acceso público a las tablas huérfanas avelino_* (2026-08-10)
-- ════════════════════════════════════════════════════════════════════
-- HALLAZGO: auditoría de la base (scripts/verificar-supabase.sql) — de 29 tablas
-- del esquema public, 4 estaban SIN RLS y sin políticas:
--   avelino_users (2 filas, incluye columna `password` con hash SHA-256),
--   avelino_transactions (1 fila, con user_email y amount),
--   avelino_history (0), avelino_user_documents (0).
--
-- RIESGO: sin RLS, cualquiera con la clave anónima de la app (visible en el
-- navegador) podía leer esos emails y hashes.
--
-- CONTEXTO: son restos de un prototipo abandonado (datos del 26-27 de junio de
-- 2026). NO existe ninguna referencia a `avelino_` en el código de PDCFast.
--
-- QUÉ HACE: activa RLS SIN crear políticas → nadie accede con la clave anónima ni
-- como usuario autenticado. Los datos NO se borran y siguen disponibles desde el
-- panel de Supabase (service_role omite RLS).
--
-- REVERSIBLE: ALTER TABLE … DISABLE ROW LEVEL SECURITY;
--
-- Idempotente. Ejecutar en el SQL Editor de Supabase.
-- ════════════════════════════════════════════════════════════════════

ALTER TABLE IF EXISTS public.avelino_users          ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.avelino_transactions   ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.avelino_history        ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.avelino_user_documents ENABLE ROW LEVEL SECURITY;

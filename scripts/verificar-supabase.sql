-- ════════════════════════════════════════════════════════════════════════════
-- DIAGNÓSTICO de la base de PDCFast — sólo LEE, no modifica nada
-- ════════════════════════════════════════════════════════════════════════════
-- Sirve para (a) comprobar que las migraciones se aplicaron y (b) ordenar la
-- cuenta: ver qué tablas quedaron sin RLS, qué buckets son públicos, etc.
--
-- CÓMO USARLO
--   Supabase → SQL Editor. El editor muestra el resultado de UNA consulta, así que
--   SELECCIONA un bloque (entre las líneas ═══) y pulsa Run. Repite por bloque.
--
-- Es de sólo lectura: puedes ejecutarlo las veces que quieras sin riesgo.
-- ════════════════════════════════════════════════════════════════════════════


-- ═══ BLOQUE 1 — ¿Se aplicaron las migraciones del 2026-08-10? ═══════════════
-- Todas las filas deben decir true. Si alguna dice false, falta esa migración.
SELECT 'tabla biblioteca_categorias' AS objeto,
       to_regclass('public.biblioteca_categorias') IS NOT NULL AS existe
UNION ALL SELECT 'tabla tutoriales',
       to_regclass('public.tutoriales') IS NOT NULL
UNION ALL SELECT 'tabla mis_documentos',
       to_regclass('public.mis_documentos') IS NOT NULL
UNION ALL SELECT 'columna users.avatar_url',
       EXISTS (SELECT 1 FROM information_schema.columns
               WHERE table_schema = 'public' AND table_name = 'users'
                 AND column_name = 'avatar_url')
UNION ALL SELECT 'bucket avatares (público)',
       EXISTS (SELECT 1 FROM storage.buckets WHERE id = 'avatares' AND public)
UNION ALL SELECT 'bucket mis-documentos (PRIVADO)',
       EXISTS (SELECT 1 FROM storage.buckets WHERE id = 'mis-documentos' AND NOT public)
ORDER BY 1;
-- (Este bloque sólo consulta el catálogo del sistema: funciona aunque las tablas
--  todavía no existan — en ese caso devuelve false, que es justo lo que queremos.)


-- ═══ BLOQUE 1b — Contenido sembrado (ejecutar DESPUÉS de las migraciones) ═══
-- Debe listar las 6 categorías. Si da error «relation does not exist», es que
-- falta aplicar la migración 1.
SELECT id, etiqueta, emoji, orden, activa
FROM public.biblioteca_categorias
ORDER BY orden;


-- ═══ BLOQUE 2 — Seguridad: tablas SIN RLS (deberían ser cero) ═══════════════
-- Cualquier tabla listada aquí es legible/escribible por quien tenga la clave
-- pública de la app. Revisa una por una: o le pones RLS o confirmas que es
-- catálogo público de sólo lectura.
SELECT c.relname                                  AS tabla,
       c.relrowsecurity                           AS rls_activo,
       (SELECT count(*) FROM pg_policies p
         WHERE p.schemaname = 'public' AND p.tablename = c.relname) AS politicas
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'public' AND c.relkind = 'r'
ORDER BY c.relrowsecurity ASC, c.relname;


-- ═══ BLOQUE 3 — Storage: buckets y si son públicos ═════════════════════════
-- 'avatares' debe ser público (la foto se muestra en la app).
-- 'mis-documentos' y 'comprobantes' NO deben ser públicos (datos personales).
SELECT id AS bucket,
       public AS es_publico,
       file_size_limit,
       created_at
FROM storage.buckets
ORDER BY public DESC, id;


-- ═══ BLOQUE 4 — Políticas de Storage (quién puede tocar cada bucket) ═══════
SELECT policyname AS politica, cmd AS operacion, roles
FROM pg_policies
WHERE schemaname = 'storage' AND tablename = 'objects'
ORDER BY policyname;


-- ═══ BLOQUE 5 — Tamaño de las tablas (qué está creciendo) ══════════════════
-- Útil para ordenar: ver si alguna tabla de logs/eventos está desbordada.
SELECT c.relname AS tabla,
       pg_size_pretty(pg_total_relation_size(c.oid)) AS tamano,
       c.reltuples::bigint AS filas_aprox
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'public' AND c.relkind = 'r'
ORDER BY pg_total_relation_size(c.oid) DESC
LIMIT 25;

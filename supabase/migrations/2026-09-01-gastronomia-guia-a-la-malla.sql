-- Gastronomía Técnico Básico: fuera las filas de la Guía, manda la malla
--
-- QUÉ PASABA. El facilitador veía NUEVE módulos donde la malla oficial lista
-- cinco. Cuatro venían de la Guía de Trabajo del nivel, cargada antes que el
-- PDF de Planes y Programas, con otros títulos y otro desglose.
--
-- ⚠️ ESTE ARCHIVO SE ESCRIBIÓ DOS VECES, Y LA PRIMERA VERSIÓN BORRÓ DE MÁS.
-- Hacía tres cosas seguidas: (1) respaldar las filas de la Guía, (2) copiar su
-- desglose curado a las dos filas OFICIALES equivalentes y (3) borrar todo lo
-- que empezara por «Unidad temática». Pero el paso 2 acababa de darles ese
-- desglose a las filas oficiales, así que el paso 3 se las llevó también:
-- Técnico Básico quedó en tres módulos en vez de cinco.
--
--   LA REGLA: nunca borrar por un campo que la misma transacción acaba de
--   modificar. El filtro tiene que ser algo estable —el id, o `notas`—.
--
-- Se recuperó reejecutando `2026-08-30-cea-carreras-oficiales-restantes.sql`,
-- que es idempotente. Y al hacerlo apareció algo que no se sabía: la versión
-- OFICIAL de «TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I» existía en el
-- paquete pero nunca se había insertado, porque la fila de la Guía ocupaba ese
-- título exacto y el `WHERE NOT EXISTS` compara por título.
--
-- POR ESO ESTA VERSIÓN NO FUSIONA NADA. Con el desglose oficial completo y con
-- el parser entendiendo ya las dos gramáticas (`unidadesCEA.js` lee tanto
-- «Unidad temática N° 1 :: subtemas» como las viñetas `• 1.` / `• 1.1.`), las
-- filas oficiales rinden por sí solas: cada viñeta de primer nivel abre su
-- unidad con sus contenidos mínimos. Sustituir su desglose por el de la Guía
-- ganaría una redacción algo más pulida a cambio de perder el texto oficial.
--
-- Las cuatro filas de la Guía quedan en `_respaldo_contenidos_cea_20260901` con
-- su desglose curado, por si una edición posterior de la malla las reconoce.
--
-- Comprobado antes de borrar: las cuatro tenían 0 momentos, 0 secuencias,
-- 0 criterios y 0 PDC que las referenciaran.

-- ── 1. Respaldo ─────────────────────────────────────────────────────────────
INSERT INTO public._respaldo_contenidos_cea_20260901
SELECT * FROM public.cat_contenidos
 WHERE nivel = 'CEA' AND area = 'Gastronomía' AND grado = 'Técnico Básico'
   AND descripcion LIKE 'Unidad temática%';

-- ── 2. Fuera del selector ───────────────────────────────────────────────────
-- El filtro es el formato del desglose, que aquí SÍ es estable: nada en esta
-- migración lo modifica antes.
DELETE FROM public.cat_contenidos
 WHERE nivel = 'CEA' AND area = 'Gastronomía' AND grado = 'Técnico Básico'
   AND descripcion LIKE 'Unidad temática%';

-- ── 3. Después de esto hay que reejecutar el paquete oficial ────────────────
-- Al liberarse el título «TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I»
-- entra la versión oficial, que hasta ahora el `WHERE NOT EXISTS` bloqueaba:
--   python scripts/contenidos-oficiales/cargar.py \
--     supabase/migrations/2026-08-30-cea-carreras-oficiales-restantes.sql

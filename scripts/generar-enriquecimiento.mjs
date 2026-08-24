// Genera enriquecimiento-*.sql: UPDATEs de los 4 momentos formativos de temas YA cargados
// (busca el contenido por nivel·area·grado·trimestre·titulo y actualiza los textos de su
// secuencia). Pensado para subir la calidad de momentos "planos" sin tocar nada más.
// Uso: node generar-enriquecimiento.mjs <datos.(mjs|json)>  → emite un .sql por área·grado.
//   .mjs → export const LOTE = [...]   |   .json → { "LOTE": [...] }
import { readFileSync, writeFileSync } from 'node:fs'
import { join, dirname } from 'node:path'
import { fileURLToPath, pathToFileURL } from 'node:url'

const SEEDS = join(dirname(fileURLToPath(import.meta.url)), '..', 'supabase', 'seeds')
const ruta = process.argv[2]
let LOTE
if (ruta.endsWith('.json')) {
  const parsed = JSON.parse(readFileSync(ruta, 'utf8'))
  LOTE = Array.isArray(parsed) ? parsed : parsed.LOTE
} else {
  ;({ LOTE } = await import(pathToFileURL(ruta).href))
}
if (!Array.isArray(LOTE)) throw new Error('El archivo no expone un LOTE (array de grupos).')

const q = (s) => s.replace(/'/g, "''")
const MOMENTOS = [
  ['practica', 'practica_id', 'Práctica'],
  ['teoria', 'teoria_id', 'Teoría'],
  ['produccion', 'produccion_id', 'Producción'],
  ['valoracion', 'valoracion_id', 'Valoración'],
]

function bloque(g, t) {
  for (const [campo] of MOMENTOS) {
    const v = t[campo]
    if (!v) throw new Error(`falta "${campo}" en ${t.titulo}`)
    if (/[a-zA-Z]'[a-zA-Z]/.test(v)) throw new Error(`apóstrofo peligroso en ${t.titulo} (${campo})`)
    if (campo !== 'valoracion' && v.length < 120)
      console.warn(`⚠ ${t.titulo} (${campo}): ${v.length} caracteres, quizá poco desglosado`)
  }
  const updates = MOMENTOS.map(
    ([campo, col, etiqueta]) =>
      `  UPDATE public.cat_momentos_formativos SET texto='${q(t[campo])} (${etiqueta})' WHERE id = v_seq.${col};`,
  ).join('\n')
  return `-- ──────────────────────────────────────────────────────────
-- T${t.trimestre} · ${t.titulo}
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='${g.nivel}' AND area='${q(g.area)}' AND grado='${g.grado}' AND trimestre=${t.trimestre}
      AND titulo='${q(t.titulo)}';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: ${q(t.titulo)}';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: ${q(t.titulo)}';
  END IF;
${updates}
END $do$;
`
}

for (const g of LOTE) {
  const slug = g.area.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/[^a-z]+/g, '')
  const archivo = `enriquecimiento-${g.nivel.toLowerCase()}-${slug}-${g.grado.replace('°', '')}grado.sql`
  const cab = `-- ════════════════════════════════════════════════════════════════════
-- ENRIQUECIMIENTO — ${g.nivel} · ${g.area} · ${g.grado} · momentos desglosados (${g.temas.length} temas)
-- ════════════════════════════════════════════════════════════════════
-- Reescribe SOLO el texto de los 4 momentos formativos de cada tema de la
-- Ampliación 2026 (estilo rico: concepto clave, enumeración, síntesis).
-- Falla en bloque si algún título no existe (transacción única del Management API).
-- Re-ejecutar es seguro: los UPDATE son idempotentes.
-- ════════════════════════════════════════════════════════════════════

`
  const sql = cab + g.temas.map((t) => bloque(g, t)).join('\n')
  writeFileSync(join(SEEDS, archivo), sql, 'utf8')
  console.log(`${archivo}: ${g.temas.length} temas`)
}

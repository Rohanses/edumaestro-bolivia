// Genera seeds ampliacion-*.sql (patrón idempotente del piloto) desde datos.
// Uso: node generar-ampliacion.mjs <datos.(mjs|json)>  → emite un .sql por área·grado.
//   .mjs → export const LOTE = [...]   |   .json → { "LOTE": [...] }  o  [...] (array de grupos)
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
const ENFOQUES = new Set(['ludica', 'investigativa', 'cultural', 'productiva', 'creativa', 'integrada'])
const MATERIALES = new Set(['basicos', 'naturales', 'tecnologicos', 'mixto'])

const CAMPOS_TEMA = [
  'trimestre', 'semana', 'mes', 'eje', 'titulo', 'descripcion', 'seqTitulo', 'seqCorta',
  'enfoque', 'materiales', 'practica', 'teoria', 'produccion', 'valoracion', 'ser', 'saber', 'hacer',
]

function bloque(g, t) {
  for (const c of CAMPOS_TEMA)
    if (t[c] === undefined || t[c] === null || t[c] === '')
      throw new Error(`falta el campo "${c}" en el tema ${JSON.stringify(t.titulo ?? '(sin título)')}`)
  if (!ENFOQUES.has(t.enfoque)) throw new Error(`enfoque inválido "${t.enfoque}" en ${t.titulo}`)
  if (!MATERIALES.has(t.materiales)) throw new Error(`materiales inválido "${t.materiales}" en ${t.titulo}`)
  if (![1, 2, 3].includes(Number(t.trimestre))) throw new Error(`trimestre inválido "${t.trimestre}" en ${t.titulo}`)
  if (t.semana < 1 || t.semana > 4) throw new Error(`semana ${t.semana} fuera de 1-4 en ${t.titulo}`)
  if (t.mes < 1 || t.mes > 12) throw new Error(`mes ${t.mes} fuera de 1-12 en ${t.titulo}`)
  for (const m of [t.practica, t.teoria, t.produccion, t.valoracion])
    if (/[a-zA-Z]'[a-zA-Z]/.test(m)) throw new Error(`apóstrofo peligroso en ${t.titulo}`)
  return `-- ──────────────────────────────────────────────────────────
-- T${t.trimestre} · ${t.titulo}
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='${g.nivel}' AND area='${q(g.area)}' AND grado='${g.grado}' AND trimestre=${t.trimestre}
      AND titulo='${q(t.titulo)}';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('${g.nivel}','${q(g.area)}','${g.grado}',${t.trimestre},
      '${q(t.titulo)}',
      '${q(t.descripcion)}',
      ${t.semana}, ${g.periodos}, '${q(t.eje)}', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('${g.nivel}','${q(g.area)}','Práctica','${q(t.practica)} (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('${g.nivel}','${q(g.area)}','Teoría','${q(t.teoria)} (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('${g.nivel}','${q(g.area)}','Producción','${q(t.produccion)} (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('${g.nivel}','${q(g.area)}','Valoración','${q(t.valoracion)} (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('${g.nivel}','${q(g.area)}','SER','${q(t.ser)}','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('${g.nivel}','${q(g.area)}','SABER','${q(t.saber)}','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('${g.nivel}','${q(g.area)}','HACER','${q(t.hacer)}','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'${q(t.seqTitulo)}',
      '${q(t.seqCorta)}',
      '${t.enfoque}',${g.periodos},'${t.materiales}','bs_0_10',${t.mes},
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
`
}

for (const g of LOTE) {
  const slug = g.area.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/[^a-z]+/g, '')
  const archivo = `ampliacion-${g.nivel.toLowerCase()}-${slug}-${g.grado.replace('°', '')}grado.sql`
  const cab = `-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — ${g.nivel} · ${g.area} · ${g.grado} · T1/T2/T3 (+${g.temas.length} temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: ${g.fuente ?? 'Planes y Programas 2023 (texto extraído del PDF)'}.
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

`
  const sql = cab + g.temas.map((t) => bloque(g, t)).join('\n')
  writeFileSync(join(SEEDS, archivo), sql, 'utf8')
  console.log(`${archivo}: ${g.temas.length} temas`)
}

// Generador de seeds Secundaria mono-área (patrón 3x) + carga directa.
// Reduce tokens: el spec compacto solo trae el CONTENIDO único; aquí va todo el andamiaje SQL.
// Escapa apóstrofos automáticamente (q()) y fija enfoque/materiales válidos.
//
// Uso: PGHOST=... PGPASSWORD=... node scripts/gen-seed.mjs scripts/specs/<area>.mjs [--no-load]
//
// El spec exporta default = {
//   area, codigoBase, archivoSlug,           // p.ej. area:'Artes Plásticas y Visuales', archivoSlug:'artes'
//   ejeDefault,                               // eje_articulador por defecto
//   ejesObjetivo: [..],                       // ejes (array) para objetivos
//   grados: [
//     { grado:'1°', codigo:'3eo', trim:1, tema:'...',
//       obj:[ 'texto var A', 'texto var B' ],
//       conts:[                               // exactamente 4
//         { t:'Título (English)', d:'descripcion', enf:'cultural', mat:'basicos', eje:'(opcional)',
//           prac:'...', teor:'...', prod:'...', valR:'¿...?', valV:'...',
//           ser:'...', sab:'...', hac:'...', corta:'...' }, ...x4
//       ] }, ...
//   ]
// }
import { writeFileSync } from 'node:fs'
import { join, dirname } from 'node:path'
import { fileURLToPath } from 'node:url'
import { pathToFileURL } from 'node:url'
import pg from 'pg'

const __dirname = dirname(fileURLToPath(import.meta.url))
const q = (s) => String(s).replace(/'/g, "''")
const NIV = 'Secundaria'

function buildSQL(spec, g) {
  const A = q(spec.area)
  const ejes = spec.ejesObjetivo.map((e) => `'${q(e)}'`).join(',')
  let sql = `-- ITERACIÓN ${g.codigo} — Secundaria · ${spec.area} · ${g.grado} · T${g.trim}\n`
  sql += `-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: ${g.tema}\n`
  sql += `-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.\n\n`
  // Objetivos
  sql += `INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES\n`
  sql +=
    g.obj
      .map(
        (t, i) =>
          `('${NIV}','${A}','${g.grado}',${g.trim},1,'${q(t)}',${i + 1},ARRAY[${ejes}],'${i === 0 ? 'Variante A. Fuente: Planes y Programas Secundaria 2023.' : 'Variante B.'}')`,
      )
      .join(',\n') + ';\n\n'
  // Contenidos
  sql += `INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES\n`
  sql +=
    g.conts
      .map(
        (c, i) =>
          `('${NIV}','${A}','${g.grado}',${g.trim},'${q(c.t)}','${q(c.d)}',${i + 1},6,'${q(c.eje || spec.ejeDefault)}','')`,
      )
      .join(',\n') + ';\n\n'
  // Secuencias
  g.conts.forEach((c, i) => {
    const est = (g.trim - 1) * 4 + i + 1
    sql += `DO $$\nDECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;\nBEGIN\n`
    sql += `  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='${NIV}' AND area='${A}' AND grado='${g.grado}' AND trimestre=${g.trim} AND titulo='${q(c.t)}';\n`
    const mom = (etq, txt, dur) =>
      `  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('${NIV}','${A}','${etq}','${q(txt)} (${etq})','${dur}') RETURNING id INTO `
    sql += mom('Práctica', c.prac, '2 períodos') + 'v_prac_id;\n'
    sql += mom('Teoría', c.teor, '2 períodos') + 'v_teor_id;\n'
    sql += mom('Producción', c.prod, '1 período') + 'v_prod_id;\n'
    sql +=
      mom('Valoración', `Reflexionamos: ${c.valR} Valoramos ${c.valV}`, '1 período') +
      'v_valr_id;\n'
    const cri = (dim, txt, tipo) =>
      `  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('${NIV}','${A}','${dim}','${q(txt)}','${tipo}') RETURNING id INTO `
    sql += cri('SER', c.ser, 'actitudinal') + 'v_ser_id;\n'
    sql += cri('SABER', c.sab, 'conceptual') + 'v_sab_id;\n'
    sql += cri('HACER', c.hac, 'procedimental') + 'v_hac_id;\n'
    sql += `  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'${q(c.corta)}','${q(c.d)}','${c.enf}',6,'${c.mat || 'basicos'}','bs_0_10',${est},v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');\nEND $$;\n\n`
  })
  sql += `SELECT '${A} ${g.grado} T${g.trim}' AS lote, count(*) AS secuencias\n  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id\n WHERE c.nivel='${NIV}' AND c.area='${A}' AND c.grado='${g.grado}' AND c.trimestre=${g.trim};\n`
  return sql
}

async function main() {
  const specPath = process.argv[2]
  const noLoad = process.argv.includes('--no-load')
  if (!specPath) {
    console.error('Falta el spec')
    process.exit(1)
  }
  const spec = (await import(pathToFileURL(join(process.cwd(), specPath)).href)).default

  // Validaciones
  for (const g of spec.grados) {
    if (g.conts.length !== 4) {
      console.error(`✗ ${g.codigo}: ${g.conts.length} contenidos (deben ser 4)`)
      process.exit(1)
    }
    if (g.obj.length !== 2) {
      console.error(`✗ ${g.codigo}: ${g.obj.length} objetivos (deben ser 2)`)
      process.exit(1)
    }
    const enfOk = ['ludica', 'investigativa', 'cultural', 'productiva', 'creativa', 'integrada']
    for (const c of g.conts)
      if (!enfOk.includes(c.enf)) {
        console.error(`✗ ${g.codigo}: enfoque inválido '${c.enf}'`)
        process.exit(1)
      }
  }

  const files = []
  for (const g of spec.grados) {
    const fname = `iteracion-${g.codigo}-secundaria-${spec.archivoSlug}-${g.grado.replace('°', '')}grado-trim${g.trim}.sql`
    const sql = buildSQL(spec, g)
    writeFileSync(join(__dirname, '..', 'supabase', 'seeds', fname), sql, 'utf8')
    files.push({ fname, sql, codigo: g.codigo })
  }
  console.log(`✓ Generados ${files.length} archivos.`)

  if (noLoad) return
  const c = new pg.Client({
    host: process.env.PGHOST,
    port: Number(process.env.PGPORT || 5432),
    user: process.env.PGUSER || 'postgres',
    database: process.env.PGDATABASE || 'postgres',
    password: process.env.PGPASSWORD,
    ssl: { rejectUnauthorized: false },
    statement_timeout: 0,
  })
  await c.connect()
  for (const f of files) {
    try {
      const res = await c.query(f.sql)
      const last = Array.isArray(res) ? res[res.length - 1] : res
      console.log(`✓ ${f.codigo}`, last?.rows?.[0] ? JSON.stringify(last.rows[0]) : '')
    } catch (e) {
      console.error(`✗ ${f.codigo} ERROR:`, e.message)
      await c.end()
      process.exit(2)
    }
  }
  await c.end()
}
main().catch((e) => {
  console.error(e.message)
  process.exit(1)
})

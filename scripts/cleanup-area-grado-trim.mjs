// Borra de forma quirúrgica un (nivel, area, grado, trimestre) del catálogo:
// secuencias + sus momentos/criterios vinculados + contenidos + objetivos.
// Uso: PGHOST=... PGPASSWORD=... node scripts/cleanup-area-grado-trim.mjs "<nivel>" "<area>" "<grado>" <trimestre>
import pg from 'pg'

const [nivel, area, grado, trimestre] = process.argv.slice(2)
if (!nivel || !area || !grado || !trimestre) {
  console.error('Uso: node cleanup-area-grado-trim.mjs "<nivel>" "<area>" "<grado>" <trimestre>')
  process.exit(1)
}

const c = new pg.Client({
  host: process.env.PGHOST,
  port: Number(process.env.PGPORT || 5432),
  user: process.env.PGUSER || 'postgres',
  database: process.env.PGDATABASE || 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
  statement_timeout: 0,
})

async function main() {
  await c.connect()
  await c.query('BEGIN')
  try {
    // 1) Secuencias del contexto (vía join con contenidos)
    const seqs = await c.query(
      `SELECT s.id, s.practica_id, s.teoria_id, s.produccion_id, s.valoracion_id, s.criterios_sugeridos
         FROM public.cat_secuencias_didacticas s
         JOIN public.cat_contenidos ct ON ct.id = s.contenido_id
        WHERE ct.nivel=$1 AND ct.area=$2 AND ct.grado=$3 AND ct.trimestre=$4`,
      [nivel, area, grado, Number(trimestre)],
    )
    const momentoIds = new Set()
    const criterioIds = new Set()
    for (const r of seqs.rows) {
      for (const m of [r.practica_id, r.teoria_id, r.produccion_id, r.valoracion_id])
        if (m) momentoIds.add(m)
      for (const cr of r.criterios_sugeridos || []) if (cr) criterioIds.add(cr)
    }
    const seqIds = seqs.rows.map((r) => r.id)

    // 2) Borrar secuencias
    if (seqIds.length) {
      await c.query(`DELETE FROM public.cat_secuencias_didacticas WHERE id = ANY($1::uuid[])`, [
        seqIds,
      ])
    }
    // 3) Borrar momentos y criterios huérfanos recogidos
    if (momentoIds.size) {
      await c.query(`DELETE FROM public.cat_momentos_formativos WHERE id = ANY($1::uuid[])`, [
        [...momentoIds],
      ])
    }
    if (criterioIds.size) {
      await c.query(`DELETE FROM public.cat_criterios_evaluacion WHERE id = ANY($1::uuid[])`, [
        [...criterioIds],
      ])
    }
    // 4) Borrar contenidos y objetivos del contexto
    const delCont = await c.query(
      `DELETE FROM public.cat_contenidos WHERE nivel=$1 AND area=$2 AND grado=$3 AND trimestre=$4`,
      [nivel, area, grado, Number(trimestre)],
    )
    const delObj = await c.query(
      `DELETE FROM public.cat_objetivos_aprendizaje WHERE nivel=$1 AND area=$2 AND grado=$3 AND trimestre=$4`,
      [nivel, area, grado, Number(trimestre)],
    )

    await c.query('COMMIT')
    console.log(`✓ Limpieza OK: ${nivel} · ${area} · ${grado} · T${trimestre}`)
    console.log(
      `  secuencias=${seqIds.length} momentos=${momentoIds.size} criterios=${criterioIds.size} contenidos=${delCont.rowCount} objetivos=${delObj.rowCount}`,
    )
  } catch (e) {
    await c.query('ROLLBACK')
    console.error('✗ ERROR (rollback):', e.message)
    await c.end()
    process.exit(2)
  }
  await c.end()
}
main().catch((e) => {
  console.error(e.message)
  process.exit(1)
})

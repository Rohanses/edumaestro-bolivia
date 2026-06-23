import pg from 'pg'
const client = new pg.Client({
  host: process.env.PGHOST,
  port: Number(process.env.PGPORT || 5432),
  user: process.env.PGUSER || 'postgres',
  database: process.env.PGDATABASE || 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
})
const q = (sql, p) => client.query(sql, p).then((r) => r.rows)
async function main() {
  await client.connect()

  console.log('=== distinct (nivel, grado) en cat_contenidos ===')
  console.table(
    await q(
      `select nivel, grado, count(*) n from public.cat_contenidos group by nivel, grado order by nivel, grado`,
    ),
  )

  console.log('\n=== distinct (nivel, area) en cat_contenidos ===')
  console.table(
    await q(
      `select nivel, area, count(*) n from public.cat_contenidos group by nivel, area order by nivel, area`,
    ),
  )

  console.log('\n=== trimestre: valores y tipo ===')
  console.table(
    await q(
      `select distinct trimestre, pg_typeof(trimestre)::text as tipo from public.cat_contenidos order by trimestre`,
    ),
  )

  console.log('\n=== Conteos con filtros EXACTOS (como hace la app) ===')
  const tests = [
    ['Secundaria', 'Matemática', '1°', 1],
    ['Secundaria', 'Comunicación y Lenguajes', '6°', 1],
    ['Primaria', 'Matemática', '1°', 1],
    ['Primaria', 'Ciencias Naturales', '1°', 1],
    ['Inicial', 'Comunidad y Sociedad', '1°', 1],
  ]
  const res = []
  for (const [nivel, area, grado, trim] of tests) {
    const r = await q(
      `select count(*)::int n from public.cat_contenidos where nivel=$1 and area=$2 and grado=$3 and trimestre=$4`,
      [nivel, area, grado, trim],
    )
    res.push({ nivel, area, grado, trim, contenidos: r[0].n })
  }
  console.table(res)

  console.log('\n=== Simulando rol authenticated (RLS) en (Secundaria,Matemática,1°,1) ===')
  await client.query(`set role authenticated`)
  try {
    const r = await q(
      `select count(*)::int n from public.cat_contenidos where nivel='Secundaria' and area='Matemática' and grado='1°' and trimestre=1`,
    )
    console.log('  authenticated ve contenidos:', r[0].n)
    const s = await q(`select count(*)::int n from public.cat_secuencias_didacticas`)
    console.log('  authenticated ve secuencias (total):', s[0].n)
  } catch (e) {
    console.log('  ERROR como authenticated:', e.message)
  }
  await client.query(`reset role`)

  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

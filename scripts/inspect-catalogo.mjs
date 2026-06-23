// Inspecciona el estado actual del catálogo en Supabase (solo lectura).
import pg from 'pg'

const client = new pg.Client({
  host: process.env.PGHOST,
  port: Number(process.env.PGPORT || 5432),
  user: process.env.PGUSER || 'postgres',
  database: process.env.PGDATABASE || 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
})

const q = (sql) => client.query(sql).then((r) => r.rows)

async function main() {
  await client.connect()

  console.log('=== TOTALES POR TABLA ===')
  const tot = await q(`
    select
      (select count(*) from public.cat_objetivos_aprendizaje)  as objetivos,
      (select count(*) from public.cat_contenidos)             as contenidos,
      (select count(*) from public.cat_momentos_formativos)    as momentos,
      (select count(*) from public.cat_criterios_evaluacion)   as criterios,
      (select count(*) from public.cat_secuencias_didacticas)  as secuencias
  `)
  console.log(tot[0])

  console.log('\n=== SECUENCIAS POR NIVEL / GRADO ===')
  const porGrado = await q(`
    select c.nivel, c.grado, count(*) as secuencias
    from public.cat_secuencias_didacticas s
    join public.cat_contenidos c on c.id = s.contenido_id
    group by c.nivel, c.grado
    order by c.nivel, c.grado
  `)
  console.table ? console.table(porGrado) : console.log(porGrado)

  console.log('\n=== CONTENIDOS POR NIVEL (incluye Inicial, que no usa secuencias) ===')
  const cont = await q(`
    select nivel, count(*) as contenidos, count(distinct area) as areas
    from public.cat_contenidos
    group by nivel order by nivel
  `)
  console.log(cont)

  console.log('\n=== DUPLICADOS? secuencias por título repetido ===')
  const dups = await q(`
    select titulo, count(*) as veces
    from public.cat_secuencias_didacticas
    group by titulo having count(*) > 1
    order by veces desc limit 20
  `)
  if (dups.length === 0) console.log('Sin títulos de secuencia duplicados.')
  else console.log(dups)

  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

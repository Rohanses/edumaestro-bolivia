import pg from 'pg'
const client = new pg.Client({
  host: process.env.PGHOST,
  port: Number(process.env.PGPORT || 5432),
  user: process.env.PGUSER || 'postgres',
  database: process.env.PGDATABASE || 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
})
async function main() {
  await client.connect()
  // Duplicado REAL = mismo titulo dentro del mismo (nivel,area,grado,trimestre)
  const reales = await client.query(`
    select c.nivel, c.area, c.grado, c.trimestre, s.titulo, count(*) as veces
    from public.cat_secuencias_didacticas s
    join public.cat_contenidos c on c.id = s.contenido_id
    group by c.nivel, c.area, c.grado, c.trimestre, s.titulo
    having count(*) > 1
    order by veces desc
  `)
  console.log('=== Duplicados REALES (mismo titulo en mismo nivel/area/grado/trim) ===')
  if (reales.rows.length === 0) console.log('NINGUNO ✓ — cada secuencia es única en su contexto.')
  else console.table(reales.rows)

  // Confirmar conteo por contexto en Secundaria (debe ser 4 por trimestre/area/grado)
  const _ctx = await client.query(`
    select c.nivel, count(*) filter (where cnt <> 4) as contextos_distintos_de_4
    from (
      select contenido_id, count(*) as cnt from public.cat_secuencias_didacticas group by contenido_id
    ) x join public.cat_contenidos c on c.id = x.contenido_id
    where c.nivel='Secundaria'
    group by c.nivel
  `)
  console.log('\n=== Secundaria: ¿contenidos con != 1 secuencia? (debe ser 0) ===')
  const bad = await client.query(`
    select count(*) as contenidos_sec_con_distinto_de_1_seq from (
      select c.id, count(s.id) as n
      from public.cat_contenidos c
      left join public.cat_secuencias_didacticas s on s.contenido_id=c.id
      where c.nivel='Secundaria'
      group by c.id having count(s.id) <> 1
    ) t
  `)
  console.log(bad.rows[0])
  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

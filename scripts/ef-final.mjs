import pg from 'pg'
const c = new pg.Client({
  host: process.env.PGHOST,
  port: 5432,
  user: 'postgres',
  database: 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
})
await c.connect()
const r =
  await c.query(`select c.grado, count(distinct c.id) contenidos, count(distinct (c.grado||'-'||c.trimestre)) combos, count(s.id) secuencias
  from public.cat_contenidos c left join public.cat_secuencias_didacticas s on s.contenido_id=c.id
  where c.nivel='Primaria' and c.area='Educación Física y Deportes' group by c.grado order by c.grado`)
console.log('=== Educación Física y Deportes · Primaria ===')
console.table(r.rows)
const t = await c.query(
  `select count(*) n from public.cat_secuencias_didacticas s join public.cat_contenidos c on c.id=s.contenido_id where c.nivel='Primaria' and c.area='Educación Física y Deportes'`,
)
console.log('TOTAL secuencias EF Primaria: ' + t.rows[0].n + ' (esperado 54)')
await c.end()

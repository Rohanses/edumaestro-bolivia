import pg from 'pg'
const c = new pg.Client({
  host: process.env.PGHOST,
  port: 5432,
  user: 'postgres',
  database: 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
})
const q = (s) => c.query(s).then((r) => r.rows)
await c.connect()

console.log('=== COBERTURA REAL: contenidos por (nivel, area) ===')
const cov = await q(`
  select c.nivel, c.area,
         count(*) as contenidos,
         count(distinct c.grado) as grados,
         count(distinct (c.grado||'-'||c.trimestre)) as combos_grado_trim,
         string_agg(distinct c.grado, ',' order by c.grado) as lista_grados
  from public.cat_contenidos c
  group by c.nivel, c.area
  order by c.nivel, c.area`)
console.table(cov)

console.log('\n=== Verificación puntual: Educación Física y Deportes ===')
const ef = await q(
  `select nivel, count(*) n from public.cat_contenidos where area ilike '%Educación Física%' group by nivel`,
)
console.log(ef.length ? ef : 'CERO contenidos de Educación Física en todo el catálogo.')

await c.end()

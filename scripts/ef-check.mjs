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
const r = await c.query(`select trimestre, titulo from public.cat_contenidos
  where nivel='Primaria' and area='Educación Física y Deportes' and grado='1°' order by trimestre, semana_sugerida`)
let t = 0
for (const x of r.rows) {
  if (x.trimestre !== t) {
    t = x.trimestre
    console.log('\nTrimestre ' + t + ':')
  }
  console.log('  • ' + x.titulo)
}
const s = await c.query(
  `select count(*) n from public.cat_secuencias_didacticas s join public.cat_contenidos c on c.id=s.contenido_id where c.nivel='Primaria' and c.area='Educación Física y Deportes' and c.grado='1°'`,
)
console.log('\nSecuencias: ' + s.rows[0].n)
await c.end()

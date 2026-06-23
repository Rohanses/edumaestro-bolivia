import pg from 'pg'
const { Client } = pg
const c = new Client({
  host: process.env.PGHOST,
  port: 5432,
  user: 'postgres',
  database: 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
})
await c.connect()
const { rows } = await c.query(`
  SELECT c.area, count(DISTINCT c.grado) AS grados, count(DISTINCT c.id) AS contenidos, count(s.id) AS secuencias
    FROM public.cat_contenidos c
    LEFT JOIN public.cat_secuencias_didacticas s ON s.contenido_id = c.id
   WHERE c.nivel='Primaria'
   GROUP BY c.area
   ORDER BY c.area`)
console.log('=== PRIMARIA · cobertura por área ===')
console.table(rows)
await c.end()

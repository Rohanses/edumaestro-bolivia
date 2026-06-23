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
const r = await c.query(
  `select column_name, data_type from information_schema.columns where table_schema='public' and table_name='pdcs' order by ordinal_position`,
)
console.log('=== Columnas de la tabla pdcs ===')
for (const x of r.rows) console.log(`  ${x.column_name.padEnd(24)} ${x.data_type}`)
await c.end()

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
await c.query(`ALTER TABLE public.pdcs ADD COLUMN IF NOT EXISTS adaptaciones jsonb`)
const r = await c.query(
  `select column_name from information_schema.columns where table_schema='public' and table_name='pdcs' and column_name='adaptaciones'`,
)
console.log(r.rows.length ? '✓ Columna adaptaciones (jsonb) lista en pdcs.' : '✗ No se creó.')
await c.end()

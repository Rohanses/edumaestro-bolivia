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
  const r = await client.query(`
    select conname, pg_get_constraintdef(oid) as def
    from pg_constraint
    where conrelid = 'public.cat_secuencias_didacticas'::regclass
      and contype = 'c'
  `)
  console.log('=== CHECK constraints en cat_secuencias_didacticas ===')
  for (const row of r.rows) console.log(`${row.conname}:\n  ${row.def}\n`)
  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

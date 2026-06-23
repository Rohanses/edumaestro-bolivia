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
    select rel.relname as tabla, con.conname, pg_get_constraintdef(con.oid) as def
    from pg_constraint con
    join pg_class rel on rel.oid = con.conrelid
    join pg_namespace n on n.oid = rel.relnamespace
    where n.nspname='public' and con.contype='c' and rel.relname like 'cat\\_%'
    order by rel.relname, con.conname
  `)
  let tabla = ''
  for (const row of r.rows) {
    if (row.tabla !== tabla) {
      tabla = row.tabla
      console.log(`\n### ${tabla}`)
    }
    console.log(`  ${row.def}`)
  }
  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

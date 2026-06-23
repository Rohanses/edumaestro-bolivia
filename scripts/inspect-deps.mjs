// Revisa dependencias (FKs) hacia las tablas cat_* y busca datos de usuario (PDCs).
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

  console.log('=== TODAS LAS TABLAS public Y SUS FILAS ===')
  const tablas = await q(`
    select c.relname as tabla, c.reltuples::bigint as filas_aprox
    from pg_class c join pg_namespace n on n.oid=c.relnamespace
    where n.nspname='public' and c.relkind='r'
    order by c.relname
  `)
  // conteo real por tabla
  for (const t of tablas) {
    try {
      const r = await q(`select count(*)::int as n from public.${t.tabla}`)
      t.filas = r[0].n
    } catch {
      t.filas = '?'
    }
  }
  console.table(tablas.map((t) => ({ tabla: t.tabla, filas: t.filas })))

  console.log('\n=== FOREIGN KEYS QUE APUNTAN A tablas cat_* ===')
  const fks = await q(`
    select tc.table_name as tabla_origen, kcu.column_name as columna,
           ccu.table_name as tabla_destino
    from information_schema.table_constraints tc
    join information_schema.key_column_usage kcu on tc.constraint_name=kcu.constraint_name
    join information_schema.constraint_column_usage ccu on tc.constraint_name=ccu.constraint_name
    where tc.constraint_type='FOREIGN KEY' and ccu.table_name like 'cat\\_%'
    order by ccu.table_name, tc.table_name
  `)
  if (fks.length === 0)
    console.log('Ninguna tabla externa referencia a cat_* (salvo entre las propias cat_).')
  else console.table(fks)

  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

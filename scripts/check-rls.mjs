// Revisa si RLS bloquearía la lectura del catálogo a un usuario logueado.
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
  const rls = await client.query(`
    select c.relname as tabla, c.relrowsecurity as rls_activo
    from pg_class c join pg_namespace n on n.oid=c.relnamespace
    where n.nspname='public' and c.relname like 'cat\\_%' order by c.relname
  `)
  console.log('=== RLS activo por tabla cat_ ===')
  console.table(rls.rows)

  const pol = await client.query(`
    select tablename, policyname, cmd, roles::text, qual
    from pg_policies
    where schemaname='public' and tablename like 'cat\\_%' and cmd in ('SELECT','ALL')
    order by tablename
  `)
  console.log('\n=== Políticas de lectura (SELECT/ALL) en cat_ ===')
  if (pol.rows.length === 0)
    console.log('Sin políticas SELECT — si RLS está activo, NADIE lee (problema).')
  else
    console.table(
      pol.rows.map((p) => ({
        tabla: p.tablename,
        policy: p.policyname,
        cmd: p.cmd,
        roles: p.roles,
        cond: (p.qual || '').slice(0, 40),
      })),
    )
  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

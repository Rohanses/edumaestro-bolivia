// Lista las cuentas de Auth registradas (email + si está confirmado) para guiar el login.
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
    select email,
           (email_confirmed_at is not null) as email_confirmado,
           created_at::date as creado
    from auth.users
    order by created_at
  `)
  console.log('=== Cuentas registradas en Auth ===')
  if (r.rows.length === 0) console.log('Ninguna — hay que registrarse en /register.')
  else console.table(r.rows)

  // ¿Auth exige confirmación de correo para nuevos registros?
  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

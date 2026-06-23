// Asigna una contraseña nueva a una cuenta de Auth (hash bcrypt vía pgcrypto).
// Uso: NEWPASS='...' EMAIL='demo@edumaestro.test' node scripts/reset-demo-password.mjs
import pg from 'pg'
const client = new pg.Client({
  host: process.env.PGHOST,
  port: Number(process.env.PGPORT || 5432),
  user: process.env.PGUSER || 'postgres',
  database: process.env.PGDATABASE || 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
})
const EMAIL = process.env.EMAIL || 'demo@edumaestro.test'
const NEW = process.env.NEWPASS
if (!NEW) {
  console.error('Falta NEWPASS')
  process.exit(1)
}

async function main() {
  await client.connect()
  await client.query('SET search_path TO public, extensions, auth')
  const upd = await client.query(
    `UPDATE auth.users
        SET encrypted_password = crypt($1, gen_salt('bf', 10)),
            updated_at = now()
      WHERE email = $2
      RETURNING email`,
    [NEW, EMAIL],
  )
  if (upd.rowCount === 0) {
    console.error('✗ No se encontró la cuenta', EMAIL)
    await client.end()
    process.exit(2)
  }
  const chk = await client.query(
    `select (encrypted_password = crypt($1, encrypted_password)) as password_valida,
            (email_confirmed_at is not null) as email_confirmado,
            (banned_until is null or banned_until < now()) as activa
       from auth.users where email = $2`,
    [NEW, EMAIL],
  )
  console.log('Cuenta:', EMAIL)
  console.log(chk.rows[0])
  console.log(
    chk.rows[0].password_valida
      ? '✓ Contraseña establecida y verificada.'
      : '✗ La verificación falló.',
  )
  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

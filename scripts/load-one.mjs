// Carga UN archivo seed a Supabase (para añadir seeds nuevos sin recargar todo).
// Uso: PGHOST=... PGPASSWORD=... node scripts/load-one.mjs <archivo.sql>
import { readFileSync } from 'node:fs'
import { join, dirname } from 'node:path'
import { fileURLToPath } from 'node:url'
import pg from 'pg'

const file = process.argv[2]
if (!file) {
  console.error('Falta el nombre del archivo seed')
  process.exit(1)
}
const __dirname = dirname(fileURLToPath(import.meta.url))
const path = join(__dirname, '..', 'supabase', 'seeds', file)

const c = new pg.Client({
  host: process.env.PGHOST,
  port: Number(process.env.PGPORT || 5432),
  user: process.env.PGUSER || 'postgres',
  database: process.env.PGDATABASE || 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
  statement_timeout: 0,
})

async function main() {
  await c.connect()
  const sql = readFileSync(path, 'utf8')
  try {
    const res = await c.query(sql)
    const last = Array.isArray(res) ? res[res.length - 1] : res
    console.log('✓ OK', last?.rows?.[0] ? JSON.stringify(last.rows[0]) : '')
  } catch (e) {
    console.error('✗ ERROR:', e.message)
    await c.end()
    process.exit(2)
  }
  await c.end()
}
main().catch((e) => {
  console.error(e.message)
  process.exit(1)
})

// Carga los bundles del catálogo SEP a Supabase vía conexión directa de Postgres.
// Uso:  SUPABASE_DB_URL='postgres://...' node scripts/load-bundles.mjs
// Seguridad: la cadena de conexión se lee de la variable de entorno, NO se guarda en disco.
// Anti-duplicados: aborta si cat_secuencias_didacticas ya tiene filas (salvo FORCE=1).
import { readFileSync } from 'node:fs'
import { join, dirname } from 'node:path'
import { fileURLToPath } from 'node:url'
import pg from 'pg'

const conn = process.env.SUPABASE_DB_URL
const haveDiscrete = process.env.PGHOST && process.env.PGPASSWORD
if (!conn && !haveDiscrete) {
  console.error(
    '✗ Falta SUPABASE_DB_URL  (o las variables PGHOST/PGUSER/PGPASSWORD/PGDATABASE/PGPORT)',
  )
  process.exit(1)
}

const __dirname = dirname(fileURLToPath(import.meta.url))
const bundlesDir = join(__dirname, '..', 'supabase', 'bundles')

// Orden: Inicial → Primaria T1/T2/T3 → Secundaria 1ro..6to. Cada bundle es autocontenido.
const order = [
  'bundle-1-inicial.sql',
  'bundle-2a-primaria-T1.sql',
  'bundle-2b-primaria-T2.sql',
  'bundle-2c-primaria-T3.sql',
  'bundle-3-secundaria-1ro.sql',
  'bundle-4-secundaria-2do.sql',
  'bundle-5-secundaria-3ro.sql',
  'bundle-6-secundaria-4to.sql',
  'bundle-7-secundaria-5to.sql',
  'bundle-8-secundaria-6to.sql',
]

const client = new pg.Client(
  conn
    ? { connectionString: conn, ssl: { rejectUnauthorized: false }, statement_timeout: 0 }
    : {
        host: process.env.PGHOST,
        port: Number(process.env.PGPORT || 5432),
        user: process.env.PGUSER || 'postgres',
        database: process.env.PGDATABASE || 'postgres',
        password: process.env.PGPASSWORD,
        ssl: { rejectUnauthorized: false },
        statement_timeout: 0,
      },
)

const fmt = (o) =>
  Object.entries(o)
    .map(([k, v]) => `${k}=${v}`)
    .join('  ')

async function main() {
  await client.connect()
  console.log('✓ Conectado a Postgres\n')

  // Pre-check: ¿existe el schema y está vacío?
  let n
  try {
    const r = await client.query('select count(*)::int as n from public.cat_secuencias_didacticas')
    n = r.rows[0].n
  } catch (e) {
    console.error('✗ No se pudo consultar cat_secuencias_didacticas.')
    console.error('  Probable causa: falta ejecutar supabase/schema-v2.sql primero.')
    console.error('  Detalle:', e.message)
    await client.end()
    process.exit(3)
  }
  if (n > 0 && process.env.FORCE !== '1') {
    console.error(`⚠ cat_secuencias_didacticas YA tiene ${n} filas.`)
    console.error('  Abortando para no duplicar. Si realmente quieres recargar, usa FORCE=1.')
    await client.end()
    process.exit(2)
  }
  console.log(`Pre-check OK: cat_secuencias_didacticas tiene ${n} fila(s). Iniciando carga...\n`)

  // Las seeds traen semana_sugerida 1..6, pero el esquema exige 1..4 y la app usa 4 slots.
  // Soltamos el CHECK, cargamos, y renumeramos a 1..4 por (nivel,area,grado,trimestre).
  console.log('Soltando temporalmente CHECK semana_sugerida (se renumera y se restaura)...')
  await client.query(
    'ALTER TABLE public.cat_contenidos DROP CONSTRAINT IF EXISTS cat_contenidos_semana_sugerida_check',
  )

  let loadError = null
  try {
    for (const f of order) {
      const sql = readFileSync(join(bundlesDir, f), 'utf8')
      process.stdout.write(`→ ${f.padEnd(34)} `)
      const res = await client.query(sql) // simple query = 1 transacción implícita por archivo
      const last = Array.isArray(res) ? res[res.length - 1] : res
      const row = last && last.rows && last.rows[0]
      console.log('OK ', row ? fmt(row) : '')
    }

    console.log('\nRenumerando semana_sugerida a 1..4 por trimestre (orden por semana original)...')
    await client.query(`
      WITH r AS (
        SELECT id, ROW_NUMBER() OVER (
                 PARTITION BY nivel, area, grado, trimestre
                 ORDER BY semana_sugerida, id) AS rn
        FROM public.cat_contenidos
      )
      UPDATE public.cat_contenidos c SET semana_sugerida = r.rn FROM r WHERE r.id = c.id
    `)
    const mx = await client.query(`
      SELECT coalesce(max(cnt),0) AS maxc FROM (
        SELECT count(*) AS cnt FROM public.cat_contenidos GROUP BY nivel,area,grado,trimestre
      ) t
    `)
    console.log('  Máx contenidos por (nivel,area,grado,trim):', mx.rows[0].maxc, '(debe ser ≤ 4)')
  } catch (e) {
    loadError = e
    console.log('ERROR')
    console.error(`  ✗ ${e.message}`)
  } finally {
    try {
      await client.query(`ALTER TABLE public.cat_contenidos
        ADD CONSTRAINT cat_contenidos_semana_sugerida_check
        CHECK (semana_sugerida >= 1 AND semana_sugerida <= 4)`)
      console.log('✓ CHECK semana_sugerida restaurado.')
    } catch (e2) {
      console.error('⚠ No se pudo restaurar el CHECK semana_sugerida:', e2.message)
    }
  }
  if (loadError) {
    await client.end()
    process.exit(4)
  }

  const fin = await client.query(`
    select
      (select count(*) from public.cat_objetivos_aprendizaje)  as objetivos,
      (select count(*) from public.cat_contenidos)             as contenidos,
      (select count(*) from public.cat_momentos_formativos)    as momentos,
      (select count(*) from public.cat_criterios_evaluacion)   as criterios,
      (select count(*) from public.cat_secuencias_didacticas)  as secuencias
  `)
  console.log('\n=== TOTALES EN EL CATÁLOGO ===')
  console.log('  ' + fmt(fin.rows[0]))
  console.log('\n✓ Carga completa.')
  await client.end()
}

main().catch(async (e) => {
  console.error('✗ Error inesperado:', e.message)
  try {
    await client.end()
  } catch {
    // Si la conexión ya estaba cerrada, no hay nada que limpiar.
  }
  process.exit(1)
})

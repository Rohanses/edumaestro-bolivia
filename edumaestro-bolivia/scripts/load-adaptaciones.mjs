import pg from 'pg'
import { readFileSync } from 'node:fs'

const c = new pg.Client({
  host: process.env.PGHOST,
  port: 5432,
  user: 'postgres',
  database: 'postgres',
  password: process.env.PGPASSWORD,
  ssl: { rejectUnauthorized: false },
})
await c.connect()

const schema = readFileSync('supabase/adaptaciones-schema.sql', 'utf8')
const seed = readFileSync('supabase/seeds/adaptaciones-banco.sql', 'utf8')

console.log('→ Ejecutando schema…')
await c.query(schema)
console.log('  ✓ tabla cat_adaptaciones lista')

const { rows: pre } = await c.query('SELECT count(*)::int n FROM public.cat_adaptaciones')
if (pre[0].n > 0) {
  console.log(`→ Ya había ${pre[0].n} filas; no se vuelve a sembrar (re-ejecución segura).`)
} else {
  console.log('→ Cargando banco…')
  await c.query(seed)
  console.log('  ✓ seed cargado')
}

const { rows: total } = await c.query('SELECT count(*)::int n FROM public.cat_adaptaciones')
console.log(`\nTotal filas: ${total[0].n}`)

const { rows: porTipo } = await c.query(`
  SELECT tipo_nee, ambito, count(*)::int n
  FROM public.cat_adaptaciones
  GROUP BY tipo_nee, ambito ORDER BY tipo_nee, ambito`)
console.log('\nPor tipo de NEE / ámbito:')
for (const r of porTipo) console.log(`  ${r.tipo_nee.padEnd(28)} ${r.ambito.padEnd(13)} ${r.n}`)

const { rows: tea } = await c.query(`
  SELECT categoria, etiqueta FROM public.cat_adaptaciones
  WHERE tipo_nee = 'TEA' AND ambito = 'significativa' ORDER BY orden`)
console.log('\nEjemplo — sugerencias que vería el docente al elegir "TEA":')
for (const r of tea) console.log(`  [${r.categoria}] ${r.etiqueta}`)

await c.end()
console.log('\n✓ Listo.')

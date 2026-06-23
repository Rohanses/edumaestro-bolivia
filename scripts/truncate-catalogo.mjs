// Vacía SOLO las tablas del catálogo SEP (cat_*) para recargar desde cero.
// NO toca: pdcs, users, borradores_pdc, unidades_educativas, cat_recursos_*.
// CASCADE arrastra reportes_secuencias y valoraciones_secuencias (ambas vacías).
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
  // Salvaguarda: confirmar que pdcs y users NO se verán afectados (sin FK al catálogo).
  const antes = await client.query(`
    select (select count(*) from public.pdcs) as pdcs,
           (select count(*) from public.users) as users,
           (select count(*) from public.cat_secuencias_didacticas) as secuencias
  `)
  console.log('Antes:', antes.rows[0])

  await client.query(`
    TRUNCATE TABLE
      public.cat_secuencias_didacticas,
      public.cat_momentos_formativos,
      public.cat_criterios_evaluacion,
      public.cat_contenidos,
      public.cat_objetivos_aprendizaje
    RESTART IDENTITY CASCADE;
  `)

  const despues = await client.query(`
    select (select count(*) from public.pdcs) as pdcs,
           (select count(*) from public.users) as users,
           (select count(*) from public.cat_secuencias_didacticas) as secuencias,
           (select count(*) from public.cat_contenidos) as contenidos
  `)
  console.log('Después:', despues.rows[0])
  console.log('✓ Catálogo vaciado. pdcs y users intactos.')
  await client.end()
}
main().catch((e) => {
  console.error('Error:', e.message)
  process.exit(1)
})

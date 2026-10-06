// Secuencias de CONTINUACIÓN de las áreas de un tema por PDC de Primaria
// (Artes, Música, Técnica y Valores) — ver AREAS_DOS_SEMANAS en
// src/lib/temasSugeridos.js y src/lib/secuenciaContinuacion.js.
//
//   node scripts/ampliacion-primaria/generar.mjs artes-3
//
// Lee scripts/ampliacion-primaria/<nombre>.json y escribe:
//   docs/ampliacion-primaria/<nombre>.md            para revisarlas
//   supabase/migrations/2026-10-07-continuaciones-<nombre>.sql
//     que llama a public.cargar_continuaciones (migración 2026-10-07-funcion-…):
//     idempotente y falla si un tema no existe.
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs'
import { NOTA_CONTINUACION } from '../../src/lib/secuenciaContinuacion.js'

const nombre = process.argv[2]
if (!nombre) throw new Error('Falta el nombre: node generar.mjs artes-3')
const datos = JSON.parse(readFileSync(`scripts/ampliacion-primaria/${nombre}.json`, 'utf8'))
if (!datos.nota.startsWith(NOTA_CONTINUACION))
  throw new Error(`La nota tiene que empezar con «${NOTA_CONTINUACION}»`)

const MOMENTOS = [
  ['Práctica', 'practica'],
  ['Teoría', 'teoria'],
  ['Producción', 'produccion'],
  ['Valoración', 'valoracion'],
]
const FIN = / \((Práctica|Teoría|Producción|Valoración)\)$/
for (const c of datos.continuaciones) {
  for (const [m, k] of MOMENTOS) {
    if (!c[k]?.endsWith(`(${m})`)) throw new Error(`«${c.tema}»: la ${m} tiene que terminar en «(${m})»`)
  }
  for (const d of ['SER', 'SABER', 'HACER'])
    if (!c.criterios?.[d]) throw new Error(`«${c.tema}»: falta el criterio ${d}`)
}

const md = [
  `# Continuación · ${datos.area} · ${datos.grado} de ${datos.nivel}`,
  '',
  'Un tema por PDC: la secuencia inicial (semanas 1 y 2) enseña la técnica; ésta (semanas 3 y 4)',
  'la aplica en una obra o proyecto. Nada es un tema nuevo: todo sale del enunciado oficial de los',
  'Planes y Programas 2023.',
  '',
]
for (const c of datos.continuaciones) {
  md.push(`## ${c.tema} → «${c.titulo}»`, '', `*${c.descripcion_corta}* · enfoque ${c.enfoque}`, '')
  for (const [m, k] of MOMENTOS) md.push(`- **${m}.** ${c[k].replace(FIN, '')}`)
  md.push('', '**Criterios:** ' + ['SER', 'SABER', 'HACER'].map((d) => `${d}: ${c.criterios[d]}`).join(' · '), '')
}
mkdirSync('docs/ampliacion-primaria', { recursive: true })
writeFileSync(`docs/ampliacion-primaria/${nombre}.md`, md.join('\n'))

const json = JSON.stringify(datos)
if (json.includes('$json$')) throw new Error('El texto no puede contener «$json$»')
writeFileSync(
  `supabase/migrations/2026-10-07-continuaciones-${nombre}.sql`,
  [
    `-- Continuaciones: ${datos.area}, ${datos.grado} de ${datos.nivel}.`,
    `-- Generado con scripts/ampliacion-primaria/generar.mjs desde ${nombre}.json. No editar a mano.`,
    `-- Revertir: DELETE FROM public.cat_secuencias_didacticas WHERE notas = '${datos.nota}' (y los`,
    '-- momentos y criterios con la misma nota).',
    `SELECT public.cargar_continuaciones($json$${json}$json$::jsonb);`,
    '',
  ].join('\n'),
)
console.log(`${nombre}: ${datos.continuaciones.length} continuaciones`)

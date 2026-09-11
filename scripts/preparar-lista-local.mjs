import fs from 'node:fs/promises'
import path from 'node:path'
import XLSX from 'xlsx-js-style'
import { tablaEstudiantes } from '../src/lib/seguimiento/importar.js'
import { revisarEstudiantes } from '../src/lib/seguimiento/domain.js'

const source = process.argv[2]
if (!source) throw new Error('Indica la ruta del Excel de estudiantes.')
const book = XLSX.read(await fs.readFile(source), { type: 'buffer' })
const students = book.SheetNames.flatMap((name) =>
  tablaEstudiantes(
    XLSX.utils.sheet_to_json(book.Sheets[name], { header: 1, defval: '', raw: false }),
    name,
  ),
)
if (!students.length) throw new Error('No se encontraron estudiantes.')
if (revisarEstudiantes(students, []).some((student) => student.avisos.length))
  throw new Error('La lista necesita revisión: faltan datos o contiene posibles duplicados.')
const directory = new URL('../e2e/private/', import.meta.url)
await fs.mkdir(directory, { recursive: true })
await fs.writeFile(
  new URL('lista.json', directory),
  JSON.stringify({ source: path.basename(source), students }, null, 2),
)
console.log(
  JSON.stringify({
    total: students.length,
    courses: students.reduce(
      (counts, student) => ({ ...counts, [student.group]: (counts[student.group] || 0) + 1 }),
      {},
    ),
  }),
)

// Arma src/lib/bancoFortalecimientoDatos.js desde los JSON de esta carpeta:
//   objetivos-<clave>.json  lo copiado de los anexos del Ministerio (Anexo 1 o 2)
//   banco-<clave>.json      lo redactado para el banco (propósito, estaciones, verificación)
// Uso: node scripts/fortalecimiento/generar.mjs
import fs from 'node:fs'
import path from 'node:path'

const aqui = path.dirname(new URL(import.meta.url).pathname)
const leer = (f) => JSON.parse(fs.readFileSync(path.join(aqui, f), 'utf8'))
const salida = {}
// Matemática y Lenguaje separan lo copiado del Anexo 1 (objetivos-*.json) de lo
// redactado; Inicial y las demás áreas traen el objetivo en el mismo banco.
const CLAVES = ['mat', 'cyl', 'ini', 'cn', 'cs', 'apv', 'mus', 'ef', 'tec', 'ver']
for (const clave of CLAVES) {
  if (!fs.existsSync(path.join(aqui, `banco-${clave}.json`))) continue
  const banco = leer(`banco-${clave}.json`)
  const separado = fs.existsSync(path.join(aqui, `objetivos-${clave}.json`))
  const objetivos = separado ? Object.fromEntries(leer(`objetivos-${clave}.json`).map((o) => [o.id, o])) : null
  salida[clave] = banco.map((b) => {
    const o = separado ? objetivos[b.id] : b
    if (!o) throw new Error(`${b.id}: no está en objetivos-${clave}.json`)
    return {
      id: b.id,
      grado: o.grado,
      dominio: o.dominio,
      objetivo: o.objetivo,
      ...(b.trimestre ? { trimestre: b.trimestre, fuente: b.fuente } : {}),
      proposito: b.proposito,
      estaciones: Object.fromEntries(
        Object.entries(b.estaciones).map(([k, v]) => [k, { titulo: v.titulo, actividad: v.actividad }]),
      ),
      verificacion: b.verificacion,
    }
  })
}
const js = `// GENERADO por scripts/fortalecimiento/generar.mjs: no editar a mano.
// Fuentes: scripts/fortalecimiento/*.json. Ver lib/bancoFortalecimiento.js.
export const BANCO_FORTALECIMIENTO = ${JSON.stringify(salida, null, 2)}
`
fs.writeFileSync(path.join(aqui, '../../src/lib/bancoFortalecimientoDatos.js'), js)
// El índice, aparte y diminuto: el editor sabe qué materias tienen banco sin
// bajar el banco entero (lib/bancoFortalecimiento.js lo carga al abrir).
fs.writeFileSync(
  path.join(aqui, '../../src/lib/bancoFortalecimientoIndice.js'),
  `// GENERADO por scripts/fortalecimiento/generar.mjs: no editar a mano.\nexport const CLAVES_CON_BANCO = ${JSON.stringify(Object.keys(salida))}\n`,
)
// El banco transversal (documento del usuario, 15-10-2026): 390 actividades
// para fortalecer una capacidad dentro del tema que el curso ya trabaja.
// Fuente: transversal/actividades.json, que arma transversal/extraer.py.
const CAMPOS_T = ['id', 'grado', 'materia', 'capacidad', 'dominio', 'titulo', 'contenido', 'momento', 'duracion', 'apoyo', 'materiales', 'pasos', 'familia', 'evidencia', 'adaptacion']
const transversal = leer('transversal/actividades.json').map((a) => Object.fromEntries(CAMPOS_T.map((k) => [k, a[k]])))
fs.writeFileSync(
  path.join(aqui, '../../src/lib/bancoTransversalDatos.js'),
  `// GENERADO por scripts/fortalecimiento/generar.mjs: no editar a mano.
// Fuente: «Banco de actividades transversales de fortalecimiento» (documento del usuario).
export const BANCO_TRANSVERSAL = ${JSON.stringify(transversal, null, 2)}
`,
)
console.log(`transversal: ${transversal.length}`)
console.log(Object.entries(salida).map(([k, v]) => `${k}: ${v.length}`).join(' · '))

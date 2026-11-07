// Lee el texto del documento del Ministerio y deja un JSON intermedio por
// actividad, para revisar a mano antes de generar los datos de la app.
//   node scripts/estrategia-secundaria/extraer.mjs <ruta.txt> <ruta.pdf> > actividades.json
// Del PDF sólo se toman las páginas de cada actividad (pdftotext, de poppler):
// la app muestra esas páginas tal cual, con sus dibujos y tablas.
import { readFileSync } from 'node:fs'
import { execFileSync } from 'node:child_process'

const AREAS = [
  [/BIOLOG/, 'bio'],
  [/EDUCACI[OÓ]N F[IÍ]SICA/, 'ef'],
  [/F[IÍ]SICA$/, 'fis'],
  [/QU[IÍ]MICA/, 'qui'],
  [/MATEM[AÁ]TICA/, 'mat'],
  [/T[EÉ]CNICA/, 'tec'],
  [/COMUNICACI[OÓ]N Y LENGUAJES/, 'cyl'],
  [/CIENCIAS SOCIALES/, 'cs'],
  [/ARTES PL/, 'apv'],
  [/MUSICAL/, 'mus'],
  [/COSMOVISIONES/, 'cos'],
  [/VALORES/, 'val'],
]
const CAPS = [
  [/LECTURA/, 'lec'],
  [/ESCRITURA/, 'esc'],
  [/COMUNICACI[OÓ]N ORAL/, 'ora'],
  [/L[OÓ]GICO/, 'log'],
  [/INDAGACI[OÓ]N/, 'ind'],
]

const lineas = readFileSync(process.argv[2], 'utf8').split('\n')
const inicio = lineas.findIndex((l, i) => i > 300 && /^ÁREA/.test(l))
const acts = []
let area = null
let cap = null
let act = null
for (let i = inicio; i < lineas.length; i++) {
  const l = lineas[i].replace(/\s+$/, '')
  if (/^\d{1,3}$/.test(l.trim()) || l.trim() === '') continue // número de página
  if (/^ÁREA/.test(l)) {
    const a = AREAS.find(([re]) => re.test(l.trim()))
    if (a) area = a[1]
    continue
  }
  if (/^ACTIVIDADES PARA FORTALECER/.test(l)) {
    const c = CAPS.find(([re]) => re.test(l))
    if (c) cap = c[1]
    continue
  }
  const m = l.match(/^ACTIVIDAD\s*(?:N[ªº°]\s*)?(\d+)\s*[.:]?\s*(.*)$/)
  if (m) {
    act = { area, cap, n: Number(m[1]), titulo: m[2].replace(/[“”"]/g, '').trim(), lineas: [] }
    acts.push(act)
    continue
  }
  if (act) act.lineas.push(l)
}

// Une las líneas cortadas del PDF en párrafos: una línea que termina en
// espacio o sin punto sigue en la siguiente.
const parrafos = (ls) => {
  const out = []
  let cur = ''
  for (const l of ls) {
    const t = l.trim()
    const nueva = /^[•\-–]|^\d+\.\s|^[A-ZÁÉÍÓÚÑ¿¡][^.]{0,60}:/.test(t) && !cur.endsWith(',')
    if (cur && (nueva || /[.:?!)]$/.test(cur))) {
      out.push(cur)
      cur = t
    } else cur = cur ? `${cur} ${t}` : t
  }
  if (cur) out.push(cur)
  return out
}

const seccion = (ps, re, hasta) => {
  const i = ps.findIndex((p) => re.test(p))
  if (i < 0) return ''
  const partes = [ps[i].replace(re, '').trim()]
  for (let j = i + 1; j < ps.length && !hasta.test(ps[j]); j++) partes.push(ps[j])
  return partes.filter(Boolean).join(' ').trim()
}

const RE_ORI = /^Orientaci[oó]n did[aá]ctica[^:]*:\s*/
const RE_HAB = /^Habilidad[^:]*:\s*/
const RE_EVI = /^Evidencia(?: o producto)?(?: de aprendizaje)?(?: \(ejemplo\))?(?: \d)?\s*:?\s*/
const CORTE = /^(Habilidad|Evidencia|Lectura:|Desarrollo|Consigna|Instrucci|Paso \d|Texto|Fase|Criterio)/

for (const a of acts) {
  const ps = parrafos(a.lineas)
  a.orientacion = seccion(ps, RE_ORI, CORTE)
  // La habilidad es una sola oración: lo que sigue sin punto (el título de la
  // lectura) se pegaba a ella al unir líneas.
  a.habilidad = seccion(ps, RE_HAB, /^(Lectura|Desarrollo|Instrucci|Consigna|Evidencia|Texto|Paso|Fase|[A-ZÁÉÍÓÚ ]{8,}$)/).replace(/^(.{20,}?\.)\s.*$/, '$1')
  const ie = ps.findLastIndex((p) => RE_EVI.test(p))
  a.evidencia = ie >= 0 ? [ps[ie].replace(RE_EVI, ''), ...ps.slice(ie + 1)].join(' ').trim() : ''
  a.cuerpo = ps
  delete a.lineas
}
// Página del PDF donde empieza cada actividad, en el mismo orden del texto.
const pdf = process.argv[3]
const paginas = Number(execFileSync('pdfinfo', [pdf]).toString().match(/Pages:\s+(\d+)/)[1])
const inicios = []
for (let p = 1; p <= paginas; p++) {
  const ls = execFileSync('pdftotext', ['-f', `${p}`, '-l', `${p}`, pdf, '-']).toString().split('\n').filter((l) => l.trim())
  ls.forEach((l, j) => {
    if (/^ACTIVIDAD\s*(N[ªº°]\s*)?\d+/.test(l)) inicios.push({ p, arriba: j <= 2 })
  })
}
if (inicios.length !== acts.length) throw new Error(`PDF ${inicios.length} actividades, texto ${acts.length}`)
acts.forEach((a, i) => {
  const sig = inicios[i + 1]
  a.paginas = [inicios[i].p, sig ? (sig.arriba ? sig.p - 1 : sig.p) : paginas]
})
// Física, pensamiento lógico-matemático: el documento no les pone nombre.
const SIN_TITULO = { 'fis.log.1': 'Cantidad de movimiento', 'fis.log.2': 'Ley de mallas de Kirchhoff' }
for (const a of acts) if (!a.titulo) a.titulo = SIN_TITULO[`${a.area}.${a.cap}.${a.n}`] ?? ''
console.log(JSON.stringify(acts, null, 1))

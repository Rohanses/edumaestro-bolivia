import { normalizeText, slug } from './sieParser.js'

/**
 * La lista de estudiantes pegada o escrita a mano.
 *
 * POR QUÉ. El cuaderno sólo aceptaba la nómina del SIE en PDF, y muchos maestros
 * no la tienen: la baja la dirección o la secretaría. Lo que sí tienen es la
 * lista en un Excel, en Word o en un mensaje de WhatsApp. Se pega, se lee aquí —
 * en el equipo, igual que el PDF— y sale con la MISMA forma que `parseSieLines`,
 * así que el calendario y los exportadores no distinguen de dónde vino.
 *
 * Cada línea es un estudiante. Se tolera lo que suele venir pegado: el N° de
 * fila, el RUDE, el carnet, columnas separadas por tabulador, punto y coma o
 * coma, y la fila de títulos.
 */

const RUDE_RE = /(?<!\d)(\d{12,18}[A-Za-z]?)(?!\d)/
const CI_RE = /(?<![\dA-Za-z])(\d{5,10}(?:-[A-Za-z0-9]{1,3})?)(?![\d])/
// Los bordes de palabra van con \p{L}, no con \b: para \b de JavaScript la «Í»
// de «MARTÍN» no es letra, así que la «N» final quedaba sola, parecía la «N°»
// de la fila de títulos y el estudiante desaparecía sin aviso (Martín, Belén,
// Adrián, Ramón…).
const TITULO_RE =
  /(?<![\p{L}\p{N}])(apellidos?|nombres?|estudiantes?|n[°º.]?\s*$|rude|c\.?\s*i\.?)(?![\p{L}\p{N}])/iu

/** Lee una línea. Devuelve null si no parece un estudiante. */
export function leerLinea(linea) {
  let resto = normalizeText(String(linea ?? '').replace(/[\t;|]/g, ' '))
  if (!resto) return null
  const rude = resto.match(RUDE_RE)?.[1] ?? ''
  if (rude) resto = resto.replace(rude, ' ')
  // Una fila de títulos («N° Apellidos y nombres RUDE») no es un estudiante.
  if (!rude && TITULO_RE.test(resto) && !/\d{5,}/.test(resto)) return null
  const ci = resto.match(CI_RE)?.[1] ?? ''
  if (ci) resto = resto.replace(ci, ' ')
  const nombre = resto
    .replace(/^\s*\d{1,3}\s*[.)-]?\s*/, '') // el N° de fila
    .replace(/[^A-ZÁÉÍÓÚÑÜ .'-]/gi, ' ')
    .replace(/,/g, ' ')
    .replace(/\s+/g, ' ')
    .trim()
    .toUpperCase()
  if (nombre.replace(/[^A-ZÁÉÍÓÚÑÜ]/g, '').length < 4) return null
  return { rude: rude.toUpperCase(), ci, nombre }
}

/**
 * Arma un curso con la MISMA forma que la nómina del SIE. Lo usan la lista
 * pegada y el Excel. estudiantes = [{ nombre, rude?, ci?, genero?, nacimiento? }]
 * curso = { nivel, grado, paralelo, turno }
 */
export function armarCurso(estudiantes = [], { nivel = 'Secundaria', grado = '', paralelo = '', turno = '' } = {}) {
  const level = normalizeText(nivel) || 'PENDIENTE DE VALIDACIÓN'
  const grade = normalizeText(grado).replace(/[°º]/g, '')
  const parallel = normalizeText(paralelo).toUpperCase()
  const shift = normalizeText(turno).toUpperCase() || 'PENDIENTE'
  const id = `lista-${slug(`${level}-${grade}-${parallel}-${shift}`) || 'curso'}`
  const label = grade ? `${level} · ${grade}° ${parallel}`.trim() : `${level} · curso sin grado`

  const students = estudiantes.map((e) => ({
    rude: e.rude ?? '',
    ci: e.ci ?? '',
    name: e.nombre,
    gender: normalizeText(e.genero ?? '').toUpperCase().slice(0, 1),
    birthDate: e.nacimiento ?? '',
    enrollment: 'EFECTIVO',
    level,
    grade,
    parallel,
    shift,
    groupId: id,
  }))

  return { id, level, grade: grade || 'PENDIENTE', parallel: parallel || 'PENDIENTE', shift, label, students }
}

/**
 * Arma un curso a partir del texto pegado.
 * curso = { nivel, grado, paralelo, turno }
 */
export function cursoDesdeTexto(texto, curso = {}) {
  const lineas = String(texto ?? '').split(/\r?\n/)
  const vistos = new Set()
  const estudiantes = []
  let descartadas = 0
  for (const l of lineas) {
    if (!normalizeText(l)) continue
    const e = leerLinea(l)
    if (!e) {
      descartadas += 1
      continue
    }
    const clave = e.rude || e.nombre
    if (vistos.has(clave)) continue
    vistos.add(clave)
    estudiantes.push(e)
  }
  return { grupo: armarCurso(estudiantes, curso), descartadas }
}

/**
 * Suma (o reemplaza, si es el mismo curso) un curso pegado a lo ya cargado. Sirve
 * tanto para empezar desde cero como para completar una nómina del SIE.
 */
export function agregarCurso(data, grupo) {
  const base = data ?? {
    fileName: 'Lista pegada',
    institution: { name: '', code: '' },
    groups: [],
    students: [],
    warnings: [],
    estructura: [],
  }
  const groups = [...base.groups.filter((g) => g.id !== grupo.id), grupo]
  return {
    ...base,
    groups,
    students: groups.flatMap((g) => g.students),
  }
}

const NIVELES_PDC = ['Inicial', 'Primaria', 'Secundaria', 'Educación Alternativa', 'Educación Especial']

/**
 * El curso de un PDC (nivel, grado y paralelo), para prellenar la lista pegada.
 *
 * POR QUÉ. De 120 maestros que bajaron su PDC en un mes, 30 abrieron el
 * cuaderno y sólo 4 cargaron su lista (15-10-2026). El PDC ya dice qué curso
 * es: con eso escrito, al maestro le queda sólo pegar los nombres.
 * El PDC guarda el paralelo dentro del grado («4° A», «4° A y B»): se toma el
 * primero. Sin un dato confiable se deja vacío, nunca se inventa.
 */
export function cursoDelPdc(pdc) {
  const nivel = NIVELES_PDC.find((n) => String(pdc?.nivel ?? '').startsWith(n)) ?? ''
  const grado = String(pdc?.grado ?? '').match(/\d/)?.[0] ?? ''
  const paralelo =
    String(pdc?.paralelo ?? '').trim().match(/^[A-Za-z]/)?.[0] ??
    String(pdc?.grado ?? '').match(/\d\s*[°º]?\s*([A-Z])\b/)?.[1] ??
    ''
  return { nivel, grado, paralelo: paralelo.toUpperCase() }
}

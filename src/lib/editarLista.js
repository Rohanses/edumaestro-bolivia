import { claveEstudiante } from './asistenciaCuaderno.js'
import { leerLinea } from './listaPegada.js'
import { normalizeText } from './sieParser.js'

/**
 * Corregir la lista de un curso después de cargarla.
 *
 * POR QUÉ. El usuario cargó sus listas y «muchos estudiantes salieron con algún
 * error», y además le faltaban estudiantes, pero el cuaderno no tenía dónde
 * verlos, corregirlos ni agregarlos (24-09-2026). Pegar de nuevo el curso
 * tampoco servía: REEMPLAZABA el curso entero con lo pegado.
 *
 * LO DELICADO: la asistencia, las notas y el QR de cada estudiante cuelgan de su
 * clave, que es el RUDE o —si no tiene— el nombre con el curso
 * (`claveEstudiante`). Corregir el nombre de alguien sin RUDE le cambiaba la
 * clave y dejaba huérfano todo lo marcado. Aquí cada cambio de clave MUEVE lo
 * marcado de la clave vieja a la nueva.
 */

/** Por qué un nombre parece mal leído. [] si se ve bien. */
export function dudasDelNombre(nombre, { repetido = false } = {}) {
  const n = normalizeText(nombre)
  const dudas = []
  if (!n || /pendiente/i.test(n)) return ['sin nombre']
  if (/\d/.test(n)) dudas.push('tiene números')
  if (/[^A-ZÁÉÍÓÚÑÜ .'-]/i.test(n)) dudas.push('tiene símbolos raros')
  const palabras = n.split(/\s+/).filter((p) => p.replace(/[^A-ZÁÉÍÓÚÑÜ]/gi, '').length > 1)
  if (palabras.length < 2) dudas.push('le falta apellido o nombre')
  if (n.length > 60) dudas.push('es demasiado largo: ¿se juntaron dos?')
  if (repetido) dudas.push('está repetido')
  return dudas
}

/** Las dudas de cada estudiante del curso, por índice. */
export function dudasDelCurso(curso) {
  const cuenta = new Map()
  for (const s of curso?.students ?? []) {
    const k = normalizeText(s.name).toUpperCase()
    cuenta.set(k, (cuenta.get(k) ?? 0) + 1)
  }
  return (curso?.students ?? []).map((s) =>
    dudasDelNombre(s.name, { repetido: cuenta.get(normalizeText(s.name).toUpperCase()) > 1 }),
  )
}

// El nombre como lo escribe la nómina del SIE: mayúsculas, sin dobles espacios.
const limpiarNombre = (nombre) => normalizeText(nombre).replace(/\s+/g, ' ').toUpperCase()

/** Mueve lo marcado (asistencia o notas) de un estudiante de una clave a otra. */
function moverClave(porCurso, cursoId, vieja, nueva) {
  if (!porCurso?.[cursoId] || vieja === nueva) return porCurso
  const delCurso = {}
  for (const [fecha, delDia] of Object.entries(porCurso[cursoId])) {
    if (!delDia?.[vieja]) {
      delCurso[fecha] = delDia
      continue
    }
    const { [vieja]: suyo, ...resto } = delDia
    // Si la clave nueva ya tenía algo ese día, gana lo que ya estaba.
    delCurso[fecha] = { [nueva]: suyo, ...resto }
  }
  return { ...porCurso, [cursoId]: delCurso }
}

/** Lo mismo para lo que va directo por estudiante, sin fecha (las necesidades). */
function moverClavePlana(porCurso, cursoId, vieja, nueva) {
  const delCurso = porCurso?.[cursoId]
  if (!delCurso?.[vieja] || vieja === nueva) return porCurso
  const { [vieja]: suyo, ...resto } = delCurso
  return { ...porCurso, [cursoId]: { [nueva]: suyo, ...resto } }
}

/**
 * Mueve varias claves a la vez: al cambiar el grado o el paralelo de un curso.
 * Las casillas del registro de papel van por periodo en vez de por fecha, con
 * la misma forma; las necesidades, directo por estudiante. Sin moverlas, al
 * corregir un nombre sus notas y su necesidad quedaban huérfanas.
 */
export function reclavar({ marcas, notas, casillas, nee, ausencias, logros, refuerzo }, cursoId, pares = []) {
  let m = marcas
  let n = notas
  let c = casillas
  let e = nee
  let au = ausencias
  // La evaluación de logros va por trimestre, como las casillas (02-10-2026).
  let lo = logros
  // La Ruta de refuerzo, igual: por trimestre (14-10-2026).
  let rf = refuerzo
  for (const [vieja, nueva] of pares) {
    m = moverClave(m, cursoId, vieja, nueva)
    n = moverClave(n, cursoId, vieja, nueva)
    c = moverClave(c, cursoId, vieja, nueva)
    e = moverClavePlana(e, cursoId, vieja, nueva)
    au = moverClavePlana(au, cursoId, vieja, nueva)
    lo = moverClave(lo, cursoId, vieja, nueva)
    rf = moverClave(rf, cursoId, vieja, nueva)
  }
  return { marcas: m, notas: n, casillas: c, nee: e, ausencias: au, logros: lo, refuerzo: rf }
}

const conCursos = (data, groups) => ({
  ...data,
  groups,
  students: groups.flatMap((g) => g.students),
})

// La nómina del SIE viene en orden alfabético: lo agregado se pone en su lugar.
const porNombre = (a, b) => a.name.localeCompare(b.name, 'es')

/**
 * Corrige nombre y/o RUDE de un estudiante, moviendo lo marcado a su clave nueva.
 * @returns { data, marcas, notas, cambioClave }
 */
export function editarEstudiante(
  { data, marcas, notas, casillas, nee, ausencias, logros, refuerzo },
  { cursoId, indice, cambios = {} },
) {
  const curso = data?.groups?.find((g) => g.id === cursoId)
  const antes = curso?.students?.[indice]
  if (!antes) return { data, marcas, notas, casillas, nee, ausencias, logros, refuerzo, cambioClave: false }
  const despues = {
    ...antes,
    ...(cambios.nombre !== undefined ? { name: limpiarNombre(cambios.nombre) || antes.name } : {}),
    ...(cambios.rude !== undefined ? { rude: normalizeText(cambios.rude).toUpperCase() } : {}),
  }
  const vieja = claveEstudiante(antes, curso)
  const nueva = claveEstudiante(despues, curso)
  // Las credenciales y hojas YA IMPRESAS llevan el código de la clave vieja: se
  // recuerda para que la cámara las siga reconociendo (codigosDelCurso).
  if (vieja !== nueva) {
    despues.clavesAntes = [...new Set([...(antes.clavesAntes ?? []), vieja])]
      .filter((c) => c !== nueva)
      .slice(-5)
  }
  const groups = data.groups.map((g) =>
    g.id === cursoId
      ? { ...g, students: g.students.map((s, i) => (i === indice ? despues : s)) }
      : g,
  )
  const movido = reclavar({ marcas, notas, casillas, nee, ausencias, logros, refuerzo }, cursoId, [
    [vieja, nueva],
  ])
  return { data: conCursos(data, groups), ...movido, cambioClave: vieja !== nueva }
}

/**
 * El orden de la lista.
 *
 * POR QUÉ (dueño, 14-11-2026: «¿ya se actualizan por orden alfabético de forma
 * automática y también se puede ordenar de acuerdo a criterio personal?»). La
 * lista va en orden alfabético salvo que el maestro la ordene a su gusto con
 * las flechas: entonces el curso queda con `ordenPropio` y nada la reordena
 * solo (ni corregir un nombre ni agregar a alguien, que va al final) hasta que
 * toque «Ordenar A‑Z». Mover a alguien no toca lo marcado: va por su clave
 * (RUDE o nombre), no por su lugar en la lista.
 */
export function enOrdenAlfabetico(curso) {
  const st = curso?.students ?? []
  return st.every((s, i) => i === 0 || porNombre(st[i - 1], s) <= 0)
}

const cambiarCurso = (data, cursoId, cambiar) =>
  conCursos(
    data,
    data.groups.map((g) => (g.id === cursoId ? cambiar(g) : g)),
  )

/** Pone el curso en orden alfabético y vuelve al orden automático. */
export function ordenarAlfabetico(data, cursoId) {
  return cambiarCurso(data, cursoId, ({ ordenPropio: _fuera, ...g }) => ({
    ...g,
    students: [...g.students].sort(porNombre),
  }))
}

/**
 * Tras corregir nombres: si la lista ESTABA en orden alfabético (y sin orden
 * propio), se reacomoda sola. Una lista pegada en otro orden se respeta.
 */
export function reordenarSiToca(antes, data, cursoId) {
  const previo = antes?.groups?.find((g) => g.id === cursoId)
  const curso = data?.groups?.find((g) => g.id === cursoId)
  if (!curso || curso.ordenPropio || !enOrdenAlfabetico(previo) || enOrdenAlfabetico(curso)) return data
  return cambiarCurso(data, cursoId, (g) => ({ ...g, students: [...g.students].sort(porNombre) }))
}

/** Sube (paso -1) o baja (paso +1) a un estudiante: el curso queda con orden propio. */
export function moverEstudiante(data, cursoId, indice, paso) {
  const curso = data?.groups?.find((g) => g.id === cursoId)
  const destino = indice + paso
  if (!curso || indice < 0 || destino < 0 || destino >= curso.students.length) return data
  return cambiarCurso(data, cursoId, (g) => {
    const students = [...g.students]
    ;[students[indice], students[destino]] = [students[destino], students[indice]]
    return { ...g, students, ordenPropio: true }
  })
}

/** Agrega un estudiante al curso, en su lugar alfabético (o al final si la lista tiene orden propio). null si el nombre no sirve. */
export function agregarEstudiante(data, cursoId, { nombre, rude = '' }) {
  const curso = data?.groups?.find((g) => g.id === cursoId)
  const leido = leerLinea(`${nombre} ${rude}`)
  if (!curso || !leido) return null
  const nuevo = {
    rude: leido.rude || normalizeText(rude).toUpperCase(),
    ci: leido.ci ?? '',
    name: limpiarNombre(leido.nombre),
    gender: '',
    birthDate: '',
    enrollment: 'EFECTIVO',
    level: curso.level,
    grade: curso.grade === 'PENDIENTE' ? '' : curso.grade,
    parallel: curso.parallel === 'PENDIENTE' ? '' : curso.parallel,
    shift: curso.shift,
    groupId: curso.id,
    agregadoAMano: true,
  }
  const groups = data.groups.map((g) =>
    g.id === cursoId
      ? { ...g, students: g.ordenPropio ? [...g.students, nuevo] : [...g.students, nuevo].sort(porNombre) }
      : g,
  )
  return conCursos(data, groups)
}

/** Quita un estudiante del curso. Lo que tenía marcado se conserva por si vuelve. */
export function quitarEstudiante(data, cursoId, indice) {
  const groups = data.groups.map((g) =>
    g.id === cursoId ? { ...g, students: g.students.filter((_, i) => i !== indice) } : g,
  )
  return conCursos(data, groups)
}

/**
 * Suma un curso pegado a lo ya cargado. Si el curso YA EXISTE, agrega sólo los
 * estudiantes que no estaban (por RUDE o por nombre), en vez de reemplazarlo:
 * quien pegaba los tres que le faltaban perdía a los otros treinta.
 * @returns { data, agregados }
 */
export function sumarCurso(data, grupo) {
  const base = data ?? {
    fileName: 'Lista pegada',
    institution: { name: '', code: '' },
    groups: [],
    students: [],
    warnings: [],
    estructura: [],
  }
  const existente = base.groups.find((g) => g.id === grupo.id)
  if (!existente) {
    const groups = [...base.groups, grupo]
    return { data: conCursos(base, groups), agregados: grupo.students.length }
  }
  const ya = new Set(
    existente.students.flatMap((s) => [s.rude, limpiarNombre(s.name)].filter(Boolean)),
  )
  const nuevos = grupo.students.filter(
    (s) => !(s.rude && ya.has(s.rude)) && !ya.has(limpiarNombre(s.name)),
  )
  const groups = base.groups.map((g) =>
    g.id === grupo.id
      ? {
          ...g,
          students: g.ordenPropio ? [...g.students, ...nuevos] : [...g.students, ...nuevos].sort(porNombre),
        }
      : g,
  )
  return { data: conCursos(base, groups), agregados: nuevos.length }
}

import { fundir } from './adaptacionesPlantillas.js'

/**
 * Del banco oficial a la adaptación de UN estudiante: se elige la barrera, no la
 * etiqueta.
 *
 * POR QUÉ. Elegir la necesidad fundía TODO el banco de ese tipo. «Discapacidad»
 * mezclaba visual, auditiva, motora e intelectual: los 4 estudiantes con
 * discapacidad guardados entre julio y septiembre de 2026 tenían braille Y lengua
 * de señas en la misma adaptación, y la media de «Dificultad de aprendizaje» era
 * de 1.241 caracteres. La guía 2026 lo marca como su primer error frecuente:
 * «no se adapta por etiqueta; se adapta frente a una barrera concreta».
 *
 * Ahora: necesidad → subtipo (si el banco los tiene) → barreras que se ven en
 * clase. Cada barrera trae su adaptación, su criterio y su indicador, y vienen
 * marcadas de entrada las que MENOS alteran (regla de mínima alteración).
 *
 * NO SE GUARDA QUÉ BARRERA SE MARCÓ. Se deduce de que su texto esté en el campo,
 * igual que las plantillas del curso: sobrevive a cerrar y reabrir el PDC sin
 * cambiar la forma de `adaptaciones`, y si el maestro reescribe el texto deja de
 * figurar como marcada, que es lo honesto.
 */

/** Orden de la regla de mínima alteración necesaria (guía 2026, §5). */
export const ORDEN_CATEGORIAS = [
  'acceso',
  'organizacion',
  'metodologia',
  'tiempo',
  'materiales',
  'evaluacion',
  'enriquecimiento',
  'priorizacion',
  'contenido',
]

/** Las que cambian el alcance del aprendizaje: nunca se marcan solas. */
export const alteraAlcance = (sug) => ['priorizacion', 'contenido'].includes(sug?.categoria)

/** Cuántas barreras se marcan de entrada. Dos concretas valen más que diez genéricas. */
export const PRESELECCION = 2

const ORDEN_SUBTIPOS = [
  'Visual',
  'Auditiva',
  'Física o motora',
  'Intelectual',
  'Mental o psíquica',
  'Múltiple',
  'Dislexia',
  'Discalculia',
  'Disgrafía',
  'Lenguaje',
  'General',
]

const normalizar = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .trim()

const limpio = (s) => String(s ?? '').trim()

const deTipo = (banco, tipo) =>
  (banco ?? []).filter((a) => a?.ambito === 'significativa' && a.tipo_nee === tipo)

/** Los subtipos del banco para una necesidad, en el orden de la guía. Vacío si no tiene. */
export function subtiposDe(banco, tipo) {
  // Uno por nombre sin importar mayúsculas ni tildes: el panel de administración
  // deja escribir «visual» y ya hubo «visual» y «Discapacidad visual» a la vez.
  const porNombre = new Map()
  for (const a of deTipo(banco, tipo)) {
    const s = limpio(a.subtipo)
    if (s && !porNombre.has(normalizar(s))) porNombre.set(normalizar(s), s)
  }
  const vistos = [...porNombre.values()]
  const pos = (s) => {
    const i = ORDEN_SUBTIPOS.indexOf(s)
    return i < 0 ? ORDEN_SUBTIPOS.length : i
  }
  return vistos.sort((a, b) => pos(a) - pos(b))
}

/**
 * ¿Esta fila del banco sirve para el PDC? Las filas sin área son de todas; las de
 * un área (las de Educación Física: la barrera está en la cancha, no en el aula)
 * sólo cuando el PDC la lleva. Sin `areas` no se filtra: sirve para reconocer
 * todo lo que vino del banco al cambiar de necesidad.
 */
export const especificaDeArea = (a) => Boolean(limpio(a?.area))
export function deLasAreas(a, areas) {
  if (!especificaDeArea(a) || !Array.isArray(areas)) return true
  const de = normalizar(a.area)
  return areas.some((x) => {
    const n = normalizar(x)
    return Boolean(n) && (n.includes(de) || de.includes(n))
  })
}

/**
 * Las barreras para un estudiante, en orden de mínima alteración. Si la necesidad
 * tiene subtipos y todavía no se eligió, no hay barreras que ofrecer: mezclar los
 * subtipos es justo el error que se corrige.
 *
 * @param areas las del PDC; las filas de otra área no se ofrecen
 */
export function barrerasDe(banco, tipo, subtipo, { areas } = {}) {
  const filas = deTipo(banco, tipo).filter((a) => deLasAreas(a, areas))
  const conSubtipo = subtiposDe(banco, tipo).length > 0
  const elegidas = conSubtipo
    ? subtipo
      ? filas.filter((a) => normalizar(a.subtipo) === normalizar(subtipo))
      : []
    : filas
  const cat = (a) => {
    const i = ORDEN_CATEGORIAS.indexOf(a.categoria)
    return i < 0 ? ORDEN_CATEGORIAS.length : i
  }
  return [...elegidas].sort((a, b) => cat(a) - cat(b) || (a.orden ?? 0) - (b.orden ?? 0))
}

/** ¿Esta barrera ya está puesta en el estudiante? Se deduce de su adaptación. */
export const barreraMarcada = (e, sug) => {
  const p = limpio(sug?.adaptacion)
  return Boolean(p) && String(e?.adaptacion ?? '').includes(p)
}

const quitarParrafo = (texto, parrafo) => {
  const p = limpio(parrafo)
  const t = String(texto ?? '')
  if (!p || !t.includes(p)) return t
  return t
    .replace(p, '')
    .replace(/\n{2,}/g, '\n')
    .replace(/^\s+|\s+$/g, '')
}

const CAMPOS = ['adaptacion', 'criterio', 'barrera', 'indicador']

/** Suma los textos de una barrera a lo que ya tiene el estudiante. */
export function ponerBarrera(e, sug) {
  const cambios = {}
  for (const c of CAMPOS) cambios[c] = sug?.[c] ? fundir(e?.[c] ?? '', sug[c]) : (e?.[c] ?? '')
  return cambios
}

/**
 * Quita los textos de una barrera. Un criterio o un indicador que comparte con
 * otra barrera que sigue marcada se queda: «Se evalúa el mismo aprendizaje que al
 * resto del curso» lo traen varias.
 */
export function quitarBarrera(e, sug, todas = []) {
  const siguen = todas.filter((o) => o !== sug && o?.id !== sug?.id && barreraMarcada(e, o))
  const cambios = {}
  for (const c of CAMPOS) {
    const compartido = siguen.some((o) => limpio(o[c]) && limpio(o[c]) === limpio(sug?.[c]))
    cambios[c] = compartido ? (e?.[c] ?? '') : quitarParrafo(e?.[c], sug?.[c])
  }
  return cambios
}

export const alternarBarrera = (e, sug, todas = []) =>
  barreraMarcada(e, sug) ? quitarBarrera(e, sug, todas) : ponerBarrera(e, sug)

/** Quita del estudiante todo lo que vino de estas barreras; lo escrito a mano se queda. */
export function quitarTodas(e, sugs = []) {
  let actual = { ...e }
  for (const s of sugs) {
    if (barreraMarcada(actual, s)) actual = { ...actual, ...quitarBarrera(actual, s, []) }
  }
  return CAMPOS.reduce((acc, c) => ({ ...acc, [c]: actual[c] ?? '' }), {})
}

/**
 * Las barreras que se marcan de entrada: las primeras que no alteran el alcance,
 * y antes las propias del área —en Educación Física, las de la cancha—.
 */
export const preseleccion = (sugs = [], n = PRESELECCION, { preferirArea = true } = {}) =>
  [...sugs.filter((s) => !alteraAlcance(s))]
    .sort((a, b) => (preferirArea ? Number(especificaDeArea(b)) - Number(especificaDeArea(a)) : 0))
    .slice(0, n)

/**
 * El momento sugerido: si todo lo marcado es de evaluación, se aplica en la
 * evaluación; si no, en todo el desarrollo (vacío), que es lo que significa en
 * el documento.
 */
export function momentoSugerido(e, sugs = []) {
  const marcadas = sugs.filter((s) => barreraMarcada(e, s))
  return marcadas.length > 0 && marcadas.every((s) => s.categoria === 'evaluacion')
    ? 'Evaluación'
    : ''
}

/**
 * Cambia la necesidad o el subtipo de un estudiante y rehace lo que venía del
 * banco: quita las barreras de la elección anterior, conserva lo escrito a mano y,
 * si la adaptación queda vacía, marca las que menos alteran de la nueva.
 */
export function elegirNecesidad(e, banco, { tipo = e?.tipo ?? '', subtipo = '', areas } = {}) {
  const anteriores = barrerasDe(banco, e?.tipo, e?.subtipo)
  let nuevo = { ...e, tipo, subtipo, ...quitarTodas(e, anteriores) }
  const nuevas = barrerasDe(banco, tipo, subtipo, { areas })
  if (!limpio(nuevo.adaptacion) && !limpio(nuevo.criterio)) {
    // Las de un área se marcan primero sólo si el PDC es de esa área sola: en un
    // PDC de Primaria con cinco áreas, las de la cancha no son las primeras.
    const preferirArea = !Array.isArray(areas) || areas.length === 1
    for (const s of preseleccion(nuevas, PRESELECCION, { preferirArea }))
      nuevo = { ...nuevo, ...ponerBarrera(nuevo, s) }
    if (!limpio(nuevo.momento)) nuevo.momento = momentoSugerido(nuevo, nuevas)
    if (nuevas.length && !limpio(nuevo.responsable)) nuevo.responsable = 'Maestra/o de aula'
  }
  return nuevo
}

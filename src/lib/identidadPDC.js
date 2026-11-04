/**
 * Qué hace que un PDC sea ESE PDC y no otro.
 *
 * POR QUÉ. Tras descargar, el editor recuerda la fila del historial para que
 * corregir una semana y volver a bajar el Word no cobre otra vez. Pero sólo se
 * olvidaba al cambiar de nivel: si el maestro volvía al paso 1 y pasaba de 5° a
 * 6°, o del PDC 1 al PDC 2, la descarga siguiente ACTUALIZABA la fila anterior
 * —el PDC 1 desaparecía del historial— y no cobraba (auditoría 25-09-2026:
 * 15 de 198 maestros descargaban el doble de veces que los PDC que tenían).
 *
 * Corregir temas, semanas u objetivos sigue siendo el mismo PDC. Otro curso,
 * otro trimestre, otro N° o una materia más ya es un documento distinto.
 * Quitar una materia no: es achicar el mismo plan.
 *
 * CAMBIO GRANDE (04-11-2026, decisión del dueño). Corregir seguía siendo gratis
 * aunque se cambiara TODO: con otro nombre de maestro u otra unidad educativa
 * salía el PDC de un colega, y cambiando todos los temas salía otro plan sin
 * pagar. Ahora también es otro PDC si cambia el maestro, la unidad educativa
 * o la mayoría de los temas (queda menos de la mitad de los que tenía). Cambiar
 * algunos temas, las semanas o el objetivo sigue siendo corregir.
 * Las identidades guardadas antes de este cambio no traen esos datos: para
 * ellas se compara como antes, sin cobrar de sorpresa a quien ya pagó.
 */

// Los campos que identifican el documento en cada editor. Los que un editor
// no tiene quedan vacíos y no molestan.
const CAMPOS = [
  'nivel',
  'grado',
  'paralelo',
  'trimestre',
  'num_pdc',
  'semestre',
  'rote',
  'campo',
  'area_atencion',
  'programa',
  'estudiante',
  'anios',
]

// Quién y dónde: con otro maestro u otra unidad educativa es el PDC de otra
// persona. Se comparan sin tildes, espacios ni signos, para que corregir
// «Unidad Educativa San José» por «U.E. San Jose» no cuente como cambio...
const PERSONA = ['maestro', 'unidad_educativa']
const sinSignos = (v) =>
  String(v ?? '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toUpperCase()
    .replace(/\bU\.?\s*E\.?\b|UNIDAD\s+EDUCATIVA/g, '')
    .replace(/[^A-Z0-9]/g, '')

const limpio = (v) =>
  Array.isArray(v)
    ? [...v].map((x) => String(x).trim().toUpperCase()).sort()
    : String(v ?? '')
        .trim()
        .toUpperCase()

const textoDeTema = (t) =>
  typeof t === 'string' ? t : (t?.titulo ?? t?.contenido ?? t?.nombre ?? t?.texto ?? '')

/**
 * Los temas de un PDC armado, de cualquier editor: los contenidos elegidos de
 * cada área y lo que dice cada semana. Sin repetidos y comparables.
 */
export function temasDePDC(pdc) {
  const temas = new Set()
  for (const a of pdc?.areas ?? []) {
    for (const t of [...(a?.temas ?? []), ...(a?.contenidos ?? [])]) temas.add(textoDeTema(t))
    for (const s of a?.semanas ?? []) temas.add(textoDeTema(s?.contenido))
  }
  return [...new Set([...temas].map(sinSignos))].filter((t) => t.length > 2).sort()
}

/** La identidad de un PDC: sus datos de documento, sus materias y sus temas. */
export function identidadPDC(datos = {}, areas = datos?.areas_iniciales ?? [], temas = null) {
  return {
    datos: Object.fromEntries(CAMPOS.map((c) => [c, limpio(datos?.[c])])),
    areas: limpio((areas ?? []).map((a) => (typeof a === 'string' ? a : a?.area)).filter(Boolean)),
    persona: Object.fromEntries(PERSONA.map((c) => [c, sinSignos(datos?.[c])])),
    ...(temas ? { temas } : {}),
  }
}

/**
 * ¿Lo que hay en pantalla sigue siendo el PDC que se guardó? Sin identidad
 * guardada (borradores de antes de este cambio) se da por el mismo.
 */
export function sigueSiendoElMismo(guardada, actual) {
  return porQueEsOtro(guardada, actual) === null
}

/**
 * Por qué lo que hay en pantalla ya es otro PDC: 'curso' (curso, trimestre, N°
 * o materias), 'persona' (maestro o unidad educativa) o 'temas' (cambió la
 * mayoría). null si sigue siendo el mismo.
 */
export function porQueEsOtro(guardada, actual) {
  if (!guardada) return null
  const iguales = CAMPOS.every(
    (c) => JSON.stringify(guardada.datos?.[c] ?? '') === JSON.stringify(actual.datos?.[c] ?? ''),
  )
  if (!iguales) return 'curso'
  const antes = new Set(guardada.areas ?? [])
  if (!(actual.areas ?? []).every((a) => antes.has(a))) return 'curso'

  // Lo que sigue sólo existe en identidades guardadas desde el 04-11-2026.
  // Un dato que antes estaba vacío y ahora se llena es completar, no cambiar.
  const persona = guardada.persona ?? {}
  const otraPersona = PERSONA.some(
    (c) => persona[c] && (actual.persona?.[c] ?? '') && persona[c] !== actual.persona[c],
  )
  if (otraPersona) return 'persona'

  const temasAntes = guardada.temas ?? []
  if (temasAntes.length >= 2 && Array.isArray(actual.temas) && actual.temas.length > 0) {
    const ahora = new Set(actual.temas)
    const quedan = temasAntes.filter((t) => ahora.has(t)).length
    if (quedan * 2 < temasAntes.length) return 'temas'
  }
  return null
}

/** Lo que se le dice al maestro antes de cobrar un PDC que ya es otro. */
export const MOTIVO_OTRO_PDC = {
  curso: 'Cambiaste el curso, el trimestre, el N° de PDC o las materias: es un PDC nuevo.',
  persona: 'Cambiaste el nombre del maestro o la unidad educativa: es el PDC de otra persona.',
  temas: 'Cambiaste la mayoría de los temas: ya es otro plan, no una corrección.',
}

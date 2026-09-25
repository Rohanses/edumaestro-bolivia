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

const limpio = (v) =>
  Array.isArray(v)
    ? [...v].map((x) => String(x).trim().toUpperCase()).sort()
    : String(v ?? '')
        .trim()
        .toUpperCase()

/** La identidad de un PDC: sus datos de documento y sus materias. */
export function identidadPDC(datos = {}, areas = datos?.areas_iniciales ?? []) {
  return {
    datos: Object.fromEntries(CAMPOS.map((c) => [c, limpio(datos?.[c])])),
    areas: limpio((areas ?? []).map((a) => (typeof a === 'string' ? a : a?.area)).filter(Boolean)),
  }
}

/**
 * ¿Lo que hay en pantalla sigue siendo el PDC que se guardó? Sin identidad
 * guardada (borradores de antes de este cambio) se da por el mismo.
 */
export function sigueSiendoElMismo(guardada, actual) {
  if (!guardada) return true
  const iguales = CAMPOS.every(
    (c) => JSON.stringify(guardada.datos?.[c] ?? '') === JSON.stringify(actual.datos?.[c] ?? ''),
  )
  if (!iguales) return false
  const antes = new Set(guardada.areas ?? [])
  return (actual.areas ?? []).every((a) => antes.has(a))
}

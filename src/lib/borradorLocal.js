// Lectura defensiva de borradores guardados en localStorage por los editores de
// PDC (regular, especial y modular). Extraída a lib para poder probarla con
// unit tests: es la pieza que decide si un docente recupera o no su trabajo.

const MS_POR_DIA = 24 * 60 * 60 * 1000

/**
 * Lee y valida un borrador guardado. Devuelve el objeto parseado o `null` si
 * no existe, está corrupto, no trae timestamp o ya venció.
 *
 * `almacen` es inyectable para las pruebas (por defecto, localStorage; en
 * Node no existe y la función simplemente devuelve null).
 */
export function leerBorradorLocal(clave, { maxDias = 7, almacen } = {}) {
  try {
    const st = almacen ?? globalThis.localStorage
    const raw = st?.getItem(clave)
    if (!raw) return null
    const borrador = JSON.parse(raw)
    if (!borrador || typeof borrador !== 'object') return null
    if (typeof borrador.ts !== 'number') return null
    if (Date.now() - borrador.ts >= maxDias * MS_POR_DIA) return null
    return borrador
  } catch {
    return null
  }
}

/**
 * El C.I. de los estudiantes en el respaldo del cuaderno: sólo los últimos 4.
 *
 * POR QUÉ. El cuaderno guardado en la cuenta (tabla `cuaderno_respaldos`) llevaba
 * el carnet completo de cada estudiante, que es el dato más sensible de la
 * lista y no hace falta en la cuenta: el dueño pidió (29-12-2026) quitarlo como
 * primer paso de «datos por colegio». El carnet completo sigue en el equipo del
 * maestro, que es donde se imprime la filiación; a la cuenta sube «***1234».
 *
 * AL VOLVER. Cuando el cuaderno baja de la cuenta a un equipo que ya tenía la
 * lista, el carnet completo de ese equipo se conserva (mismo curso, mismo
 * estudiante y los mismos últimos 4). En un equipo nuevo queda «***1234»: el
 * maestro puede volver a cargar la lista si necesita imprimir el carnet entero.
 */

export const CI_OCULTO = '***'

const digitos = (ci) => String(ci ?? '').replace(/\D/g, '')

/** ¿Ya viene recortado («***1234»)? */
export const ciOculto = (ci) => String(ci ?? '').startsWith(CI_OCULTO)

/** «7654321 LP» → «***4321». Un carnet de 4 dígitos o menos ya no dice más que eso. */
export function ocultarCi(ci) {
  if (ci == null || ci === '' || ciOculto(ci)) return ci
  const d = digitos(ci)
  if (d.length <= 4) return d.length ? `${CI_OCULTO}${d}` : ''
  return `${CI_OCULTO}${d.slice(-4)}`
}

// Recorre el paquete y cambia cada lista `students` (la unidad activa y las de
// `unidades.otras`, a cualquier profundidad) sin tocar nada más.
function mapearEstudiantes(valor, fn) {
  if (Array.isArray(valor)) return valor.map((v) => mapearEstudiantes(v, fn))
  if (!valor || typeof valor !== 'object') return valor
  const copia = {}
  for (const [k, v] of Object.entries(valor)) {
    copia[k] =
      k === 'students' && Array.isArray(v)
        ? v.map((s) => (s && typeof s === 'object' ? fn(s, valor) : s))
        : mapearEstudiantes(v, fn)
  }
  return copia
}

/** El paquete tal como sube a la cuenta: igual, salvo el C.I. de cada estudiante. */
export function ocultarCisDelPaquete(paquete) {
  if (!paquete || typeof paquete !== 'object') return paquete
  return mapearEstudiantes(paquete, (s) => ('ci' in s ? { ...s, ci: ocultarCi(s.ci) } : s))
}

const norm = (t) => String(t ?? '').trim().toUpperCase().replace(/\s+/g, ' ')
// Un estudiante se reconoce por su curso y su RUDE, o su nombre si no tiene RUDE.
const claves = (s, curso) => {
  const g = s.groupId ?? curso?.id ?? ''
  return [norm(s.rude) && `${g}|r|${norm(s.rude)}`, norm(s.name) && `${g}|n|${norm(s.name)}`].filter(Boolean)
}

/**
 * Lo que bajó de la cuenta, con el carnet completo de vuelta donde este equipo
 * lo tenía. `local` es el cuaderno que había en el equipo (puede faltar).
 */
export function recuperarCis(estado, local) {
  if (!estado || typeof estado !== 'object' || !local) return estado
  const completos = new Map()
  mapearEstudiantes(local, (s, curso) => {
    if (s.ci && !ciOculto(s.ci)) for (const k of claves(s, curso)) if (!completos.has(k)) completos.set(k, s.ci)
    return s
  })
  if (!completos.size) return estado
  return mapearEstudiantes(estado, (s, curso) => {
    if (!ciOculto(s.ci)) return s
    for (const k of claves(s, curso)) {
      const ci = completos.get(k)
      if (ci && ocultarCi(ci) === s.ci) return { ...s, ci }
    }
    return s
  })
}

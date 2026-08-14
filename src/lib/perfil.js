/**
 * Helpers puros del perfil del maestro (sin JSX, para que los componentes sólo
 * exporten componentes y Fast Refresh siga funcionando).
 */

/** Iniciales para el avatar cuando el docente aún no subió una foto. */
export function iniciales(nombre, email) {
  const base = (nombre || '').trim() || (email || '').split('@')[0] || ''
  const partes = base.split(/\s+/).filter(Boolean).slice(0, 2)
  const txt = partes.map((p) => p[0]).join('') || base[0] || '?'
  return txt.toUpperCase()
}

/**
 * Pasos del medidor «Perfil X% completo». Un perfil completo mejora los datos
 * que se imprimen en el PDC (distrito, unidad educativa, maestra/o) y
 * personaliza la app.
 */
export const PASOS_PERFIL = [
  { key: 'nombre_completo', etiqueta: 'Escribe tu nombre completo' },
  { key: 'unidad_educativa', etiqueta: 'Indica tu unidad educativa' },
  { key: 'distrito', etiqueta: 'Indica tu distrito' },
  { key: 'avatar_url', etiqueta: 'Sube tu foto de perfil' },
]

/** Pasos cumplidos, pendientes y porcentaje, a partir del perfil guardado. */
export function progresoDe(profile) {
  const hechos = PASOS_PERFIL.filter((p) => String(profile?.[p.key] ?? '').trim().length > 0)
  const faltan = PASOS_PERFIL.filter((p) => !hechos.includes(p))
  const porcentaje = Math.round((hechos.length / PASOS_PERFIL.length) * 100)
  return { porcentaje, hechos, faltan }
}

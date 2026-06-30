// Lógica de plan compartida entre vistas (perfil, layout, gate del cliente).
// La fuente de verdad del gate sigue siendo la Edge Function generar-pdc;
// esto es sólo para mostrar el estado correcto al usuario.

/** ¿El plan de pago sigue vigente? Pro/Institucional con plan_vence >= hoy. */
export function planVigente(profile) {
  if (!profile) return false
  if (profile.plan === 'free') return false
  if (!profile.plan_vence) return profile.plan !== 'free' // institucional sin vencimiento
  return profile.plan_vence >= new Date().toISOString().slice(0, 10)
}

/** Plan efectivo tras aplicar el vencimiento: 'free' si el Pro/Inst. ya venció. */
export function planEfectivo(profile) {
  if (!profile) return 'free'
  if (profile.plan === 'free') return 'free'
  // Si hay fecha y ya pasó, vuelve a free.
  if (profile.plan_vence && profile.plan_vence < new Date().toISOString().slice(0, 10)) {
    return 'free'
  }
  return profile.plan
}

/** PDC gratis por mes para el plan free. Fuente de verdad del gate: el trigger
 *  `limitar_pdc_free` en la DB. Esto es para reflejar el estado en la UI. */
export const LIMITE_FREE_PDC = 3

/** PDC creados este mes (contador monotónico que mantiene el trigger en DB). */
export function pdcsUsadosMes(profile) {
  if (!profile) return 0
  const mesActual = new Date().toISOString().slice(0, 7)
  return profile.mes_contador === mesActual ? profile.pdcs_mes ?? 0 : 0
}

/** Cupos de PDC que le quedan este mes. Infinity para Pro/Institucional vigente. */
export function cuposRestantes(profile) {
  if (planEfectivo(profile) !== 'free') return Infinity
  return Math.max(0, LIMITE_FREE_PDC - pdcsUsadosMes(profile))
}

/** ¿El usuario free ya agotó sus PDC gratis del mes? */
export function enLimiteFree(profile) {
  return cuposRestantes(profile) <= 0
}

/** Formatea una fecha 'YYYY-MM-DD' a algo legible en es-BO. */
export function formatoFecha(iso) {
  if (!iso) return ''
  const [y, m, d] = iso.split('-')
  return `${d}/${m}/${y}`
}

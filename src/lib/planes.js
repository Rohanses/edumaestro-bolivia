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

/** ¿La cuenta está ACTIVADA por el administrador? El acceso a generar PDC ya no
 *  es self-service: una cuenta puede generar SOLO si tiene un plan de pago
 *  vigente (Pro/Institucional no vencido). 'free' o vencida = NO activada. La
 *  fuente de verdad e inviolable es el trigger `limitar_pdc_free` en la DB. */
export function cuentaActivada(profile) {
  if (profile?.rol === 'admin') return true // el admin siempre tiene acceso
  return planEfectivo(profile) !== 'free'
}

/** Formatea una fecha 'YYYY-MM-DD' a algo legible en es-BO. */
export function formatoFecha(iso) {
  if (!iso) return ''
  const [y, m, d] = iso.split('-')
  return `${d}/${m}/${y}`
}

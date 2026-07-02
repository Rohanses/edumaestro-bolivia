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

// ── Modelo de CRÉDITOS (2026-07-02) ─────────────────────────────────
// 1 PDC nuevo guardado = 1 crédito (los derivados son gratis). Saldo sin
// caducidad; paquete de 20 = Bs. 25; 2 de bienvenida al registrarse.
// Legado: un plan Pro/Institucional VIGENTE sigue ilimitado hasta vencer.
// La fuente de verdad e inviolable es el trigger `limitar_pdc_free` en la DB.

/** Paquete comercial: 20 créditos por pago. */
export const CREDITOS_POR_PAQUETE = 20

/** Saldo de créditos del perfil (0 si aún no cargó o no tiene). */
export function creditosDe(profile) {
  return Math.max(0, Number(profile?.creditos ?? 0))
}

/** ¿Genera sin gastar créditos? Admin o plan de pago vigente (legado). */
export function esIlimitado(profile) {
  if (profile?.rol === 'admin') return true
  return planEfectivo(profile) !== 'free'
}

/** ¿Puede generar (guardar/descargar) un PDC nuevo ahora mismo? */
export function puedeGenerar(profile) {
  return esIlimitado(profile) || creditosDe(profile) > 0
}

/** Alias histórico (antes "cuenta activada"): hoy = puede generar. */
export function cuentaActivada(profile) {
  return puedeGenerar(profile)
}

/** Formatea una fecha 'YYYY-MM-DD' a algo legible en es-BO. */
export function formatoFecha(iso) {
  if (!iso) return ''
  const [y, m, d] = iso.split('-')
  return `${d}/${m}/${y}`
}

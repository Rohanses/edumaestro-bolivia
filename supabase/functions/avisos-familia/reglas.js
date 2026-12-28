// Reglas del recordatorio «¿10 minutos de CHISPA hoy?» (28-12-2026), sin
// dependencias: las usa la función avisos-familia (Deno) y las prueba vitest.

// Bolivia está en UTC−4 todo el año (no cambia de hora).
const DESFASE_MS = -4 * 60 * 60 * 1000

export const fechaBolivia = (ahora = new Date()) =>
  new Date(ahora.getTime() + DESFASE_MS).toISOString().slice(0, 10)

export const horaBolivia = (ahora = new Date()) =>
  new Date(ahora.getTime() + DESFASE_MS).getUTCHours()

/** «Ana», «Ana y Luis», «Ana, Luis y Sara». */
export function juntarNombres(nombres) {
  const n = [...new Set((nombres ?? []).map((x) => String(x ?? '').trim()).filter(Boolean))]
  if (n.length <= 1) return n[0] ?? ''
  return `${n.slice(0, -1).join(', ')} y ${n[n.length - 1]}`
}

/**
 * El aviso del día. Corto, en positivo y sin culpa: nunca «no jugó» ni
 * rachas perdidas. Con hijos, los nombra para que se sienta de la familia.
 */
export function mensajeRecordatorio(apodos) {
  const quien = juntarNombres(apodos)
  return {
    titulo: 'CHISPAS ✨',
    cuerpo: quien
      ? `¿10 minutos de juego con ${quien} hoy? Un juego corto ayuda a no olvidar.`
      : '¿10 minutos de juego hoy? Un juego corto ayuda a no olvidar.',
    url: '/familia',
  }
}

/**
 * ¿Le toca aviso a esta suscripción ahora? A su hora, una sola vez por día, y
 * sólo si nadie de la familia jugó hoy: si ya jugaron, el aviso sobra.
 */
export function tocaAvisar(sub, { hora, hoy, jugoHoy }) {
  if (!sub?.activa) return false
  if (Number(sub.hora) !== hora) return false
  if (sub.ultimo_envio && sub.ultimo_envio >= hoy) return false
  return !jugoHoy
}

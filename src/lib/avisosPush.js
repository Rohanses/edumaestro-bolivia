/**
 * Avisos al celular de CHISPA (propuesta 2 de nuevas tecnologías, 28-12-2026):
 * «¿10 minutos de juego con Ana hoy?» a la hora que elija la familia, sólo los
 * días que todavía no jugaron. Los manda la función avisos-familia de Supabase;
 * aquí, pedir el permiso y guardar la suscripción del celular.
 *
 * Funciona en Chrome para Android y en la computadora. En iPhone, sólo si la
 * app está instalada en la pantalla de inicio (iOS 16.4 o más).
 */

/** ¿Este navegador puede recibir avisos? */
export function avisosSoportados(win = typeof window === 'undefined' ? undefined : window) {
  return Boolean(
    win && 'Notification' in win && 'PushManager' in win && win.navigator?.serviceWorker,
  )
}

/** La clave pública VAPID viene en base64 «url»; el navegador la pide en bytes. */
export function claveEnBytes(base64) {
  const relleno = '='.repeat((4 - (base64.length % 4)) % 4)
  const b64 = (base64 + relleno).replace(/-/g, '+').replace(/_/g, '/')
  const bin = atob(b64)
  return Uint8Array.from(bin, (c) => c.charCodeAt(0))
}

/** Las horas que se ofrecen: de la tarde a la noche, cuando la familia está junta. */
export const HORAS_AVISO = [15, 16, 17, 18, 19, 20, 21]
export const etiquetaHora = (h) => `${h > 12 ? h - 12 : h}:00 ${h >= 12 ? 'p. m.' : 'a. m.'}`

/** Lo que el servidor necesita de la suscripción del navegador. */
export function datosDeSuscripcion(sub) {
  const j = typeof sub?.toJSON === 'function' ? sub.toJSON() : sub
  if (!j?.endpoint || !j?.keys?.p256dh || !j?.keys?.auth) return null
  return { endpoint: j.endpoint, p256dh: j.keys.p256dh, auth: j.keys.auth }
}

/** La clave pública, o null si los avisos todavía no están listos en el servidor. */
export async function clavePublica(supabase) {
  const { data, error } = await supabase.rpc('push_clave_publica')
  if (error || !data) return null
  return data
}

async function registro(win) {
  return win.navigator.serviceWorker.ready
}

/** La suscripción de este celular, si ya tiene. */
export async function suscripcionActual(win = window) {
  if (!avisosSoportados(win)) return null
  const reg = await registro(win)
  return reg.pushManager.getSubscription()
}

/**
 * Pide permiso (tiene que ser después de un toque), suscribe el celular y lo
 * guarda en la cuenta. Devuelve 'ok', 'negado' o 'no-disponible'.
 */
export async function activarAvisos(supabase, hora, win = window) {
  if (!avisosSoportados(win)) return 'no-disponible'
  const clave = await clavePublica(supabase)
  if (!clave) return 'no-disponible'
  const permiso = await win.Notification.requestPermission()
  if (permiso !== 'granted') return 'negado'
  const reg = await registro(win)
  const sub =
    (await reg.pushManager.getSubscription()) ??
    (await reg.pushManager.subscribe({
      userVisibleOnly: true,
      applicationServerKey: claveEnBytes(clave),
    }))
  const d = datosDeSuscripcion(sub)
  if (!d) return 'no-disponible'
  const { error } = await supabase.rpc('push_suscribir', {
    p_endpoint: d.endpoint,
    p_p256dh: d.p256dh,
    p_auth: d.auth,
    p_hora: hora,
  })
  if (error) throw error
  return 'ok'
}

/** Apaga los avisos en este celular. */
export async function apagarAvisos(supabase, win = window) {
  const sub = await suscripcionActual(win)
  if (!sub) return
  await supabase.rpc('push_desuscribir', { p_endpoint: sub.endpoint })
  await sub.unsubscribe()
}

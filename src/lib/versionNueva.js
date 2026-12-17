/**
 * Cuándo la app se pasa a la versión nueva, y cómo se comprueba.
 *
 * POR QUÉ. La app queda guardada en el equipo (service worker) y antes sólo
 * buscaba versión nueva una vez por hora: un maestro con la pestaña abierta
 * seguía viendo «sin plan sugerido» una hora después de quitarlo (13-09-2026).
 * Ahora la busca también cada vez que vuelve a la app.
 *
 * Pero pasarse a la versión nueva RECARGA la página, y hay pantallas donde eso
 * cuesta trabajo: el cuaderno guarda la lista de estudiantes sólo en memoria
 * (recargar la borra y exportarla otra vez vuelve a cobrar) y en Nuevo PDC el
 * maestro está a mitad del plan. Ahí la versión nueva espera a que cambie de
 * pantalla; en cualquier otra se aplica en el momento.
 *
 * Y POR QUÉ SE PUEDE VER Y FORZAR (23-09-2026). El usuario no veía los cambios
 * en su celular y no había forma de saber si era el despliegue, la caché o el
 * equipo: la única versión visible estaba en los archivos del servidor. Era el
 * service worker quedándose en la sala de espera —ver la nota de `skipWaiting`
 * en vite.config.js—. Desde aquí la versión se muestra y se puede pedir a mano,
 * que es lo que convierte «no me llegan los cambios» en algo comprobable.
 */

/** Qué versión es ésta: fecha y commit, inyectados al compilar. */
export const VERSION_APP = typeof __VERSION_APP__ === 'string' ? __VERSION_APP__ : 'desarrollo'

const PANTALLAS_CON_TRABAJO = [/^\/cuaderno(\/|$)/, /^\/nuevo-pdc/]

export const hayTrabajoAbierto = (ruta = '') => PANTALLAS_CON_TRABAJO.some((re) => re.test(ruta))

let aplicarPendiente = null
let registro = null
let destrabar = null
let preguntarAntes = false
const oyentes = new Set()

/**
 * CHISPA no recarga sola NUNCA (17-12-2026): ahí la pantalla abierta es un niño
 * a mitad de un juego, y una recarga le borra la ronda. La versión nueva queda
 * lista, se avisa con un letrero («Actualizar») y, si nadie lo toca, se estrena
 * la próxima vez que abran la app.
 */
export function preguntarAntesDeActualizar() {
  preguntarAntes = true
}

/** Para el letrero: avisa cuando hay versión nueva esperando. Devuelve cómo dejar de oír. */
export function alHaberVersionNueva(fn) {
  oyentes.add(fn)
  if (aplicarPendiente) fn()
  return () => oyentes.delete(fn)
}

/** Lo que main.jsx comparte para poder buscar y forzar la versión nueva. */
export function conectarServiceWorker({ registration, forzar } = {}) {
  registro = registration ?? null
  destrabar = forzar ?? null
}

/** Hay una versión nueva descargada: se aplica ya si la pantalla lo permite. */
export function versionNuevaLista(aplicar, ruta) {
  aplicarPendiente = aplicar
  const aplicada = intentarActualizar(ruta)
  if (!aplicada) oyentes.forEach((fn) => fn())
  return aplicada
}

/** Se llama al cambiar de pantalla. Devuelve true si aplicó la versión nueva. */
export function intentarActualizar(ruta) {
  if (!aplicarPendiente || preguntarAntes || hayTrabajoAbierto(ruta)) return false
  const aplicar = aplicarPendiente
  aplicarPendiente = null
  aplicar()
  return true
}

/** ¿Quedó una versión nueva esperando a que el maestro salga de su trabajo? */
export const versionEsperando = () => Boolean(aplicarPendiente)

/**
 * Buscar la versión nueva a pedido del maestro (el botón del pie).
 *
 * Devuelve qué pasó, para poder decírselo: 'llegando' si se está aplicando,
 * 'aldia' si ya tenía la última y 'sin-sw' si el equipo no guarda la app.
 */
export async function buscarVersionNueva() {
  // Si ya había una esperando por la pantalla, el maestro acaba de pedirla: va.
  if (aplicarPendiente) {
    const aplicar = aplicarPendiente
    aplicarPendiente = null
    aplicar()
    return 'llegando'
  }
  if (!registro) return 'sin-sw'
  try {
    await registro.update()
  } catch {
    return 'sin-sw'
  }
  // Una que quedó en espera (equipos que vienen de una versión anterior).
  if (registro.waiting && destrabar) {
    destrabar()
    return 'llegando'
  }
  // Puede estar instalándose todavía: se avisará sola al activarse.
  if (registro.installing) return 'llegando'
  return 'aldia'
}

/**
 * El último recurso: borrar lo guardado y volver a cargar desde el servidor.
 * No toca los datos del maestro —viven en su cuenta y en IndexedDB, no en la
 * caché—, sólo los archivos de la app.
 */
export async function recargarDesdeCero() {
  try {
    if ('caches' in globalThis) {
      const nombres = await caches.keys()
      await Promise.all(nombres.map((n) => caches.delete(n)))
    }
    const registros = (await navigator.serviceWorker?.getRegistrations?.()) ?? []
    await Promise.all(registros.map((r) => r.unregister()))
  } catch {
    // Si el navegador no deja limpiar, la recarga forzada sigue siendo mejor que nada.
  }
  window.location.reload()
}

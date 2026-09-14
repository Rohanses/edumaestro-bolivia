/**
 * Cuándo la app se pasa a la versión nueva.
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
 */

const PANTALLAS_CON_TRABAJO = [/^\/cuaderno(\/|$)/, /^\/nuevo-pdc/]

export const hayTrabajoAbierto = (ruta = '') => PANTALLAS_CON_TRABAJO.some((re) => re.test(ruta))

let aplicarPendiente = null

/** Hay una versión nueva descargada: se aplica ya si la pantalla lo permite. */
export function versionNuevaLista(aplicar, ruta) {
  aplicarPendiente = aplicar
  return intentarActualizar(ruta)
}

/** Se llama al cambiar de pantalla. Devuelve true si aplicó la versión nueva. */
export function intentarActualizar(ruta) {
  if (!aplicarPendiente || hayTrabajoAbierto(ruta)) return false
  const aplicar = aplicarPendiente
  aplicarPendiente = null
  aplicar()
  return true
}

/**
 * Cuando la página abierta es de una versión que ya no está en el servidor.
 *
 * POR QUÉ. Cada despliegue borra los archivos de la versión anterior, y el
 * service worker nuevo limpia la caché vieja. Pero la página que el maestro
 * tiene abierta —el cuaderno, toda la mañana— sigue siendo la vieja, y a
 * propósito: no se recarga con trabajo a medias. Si entonces abre otra
 * pantalla, pide un archivo que ya no existe y salía «Algo salió mal» hasta
 * que recargaba a mano (auditoría del 02-10-2026). Basta con recargar: llega
 * la versión nueva con sus archivos.
 *
 * Una sola vez por minuto: si después de recargar sigue fallando, el problema
 * es otro y se deja ver en vez de recargar en bucle.
 */
const CLAVE = 'pdcfast:recarga-por-version'
const ESPERA_MS = 60_000

// Lo que dicen Chrome, Firefox y Safari cuando no carga un módulo diferido,
// y lo que dice Vite cuando falla la precarga de uno.
const MENSAJES =
  /Failed to fetch dynamically imported module|error loading dynamically imported module|Importing a module script failed|Unable to preload CSS|is not a valid JavaScript MIME type|Failed to load module script/i

export const esErrorDeVersion = (error) => MENSAJES.test(String(error?.message ?? error ?? ''))

/** Recarga si no se recargó por esto en el último minuto. Devuelve si recargó. */
export function recargarUnaVez({
  ahora = Date.now(),
  almacen = globalThis.sessionStorage,
  recargar,
} = {}) {
  try {
    const ultima = Number(almacen?.getItem(CLAVE)) || 0
    if (ahora - ultima < ESPERA_MS) return false
    almacen?.setItem(CLAVE, String(ahora))
  } catch {
    // Sin sessionStorage (modo privado estricto) no hay cómo evitar el bucle.
    return false
  }
  ;(recargar ?? (() => globalThis.location.reload()))()
  return true
}

/**
 * Para los botones de descarga: si falló porque la pantalla es de una versión
 * que ya no está en el servidor, avisa y actualiza la app en vez de mostrar el
 * error. Devuelve true si se ocupó.
 *
 * POR QUÉ. En el cuaderno la app no se actualiza sola (hay trabajo abierto) y
 * cada despliegue borra los archivos viejos: el maestro con el cuaderno
 * abierto desde antes no podía bajar los cuadernillos ni las credenciales,
 * que cargan aparte la librería de QR, mientras el cuaderno en PDF sí salía
 * (02-10-2026, «en el celular no, en la computadora sí»).
 */
export function siEsVersionVieja(error, { avisar } = {}) {
  if (!esErrorDeVersion(error)) return false
  avisar?.(
    'Hay una versión nueva de la app y se está actualizando. Cuando cargue, vuelve a tocar el botón.',
  )
  setTimeout(() => {
    // Si ya se recargó hace poco y sigue fallando, lo guardado está viejo: se
    // limpia y se baja de nuevo (los datos del maestro no se tocan).
    if (!recargarUnaVez()) import('./versionNueva.js').then((m) => m.recargarDesdeCero())
  }, 1800)
  return true
}

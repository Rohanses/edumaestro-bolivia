/**
 * Con qué aparato entra el maestro. Sólo para saber si la app debe pensarse
 * para el pulgar o para el ratón: aquí no hay nada personal, ni el modelo, ni
 * el sistema, ni el navegador. Sólo «celular», «tableta» o «computadora».
 *
 * Se mide por el ANCHO de la ventana y por si la pantalla es táctil, no por el
 * user agent: el user agent miente y además identifica.
 */
export function tipoDeDispositivo({ ancho, tactil } = {}) {
  const w = Number(ancho) || 0
  if (!w) return 'desconocido'
  if (w < 768) return 'celular'
  if (w < 1024 && tactil) return 'tableta'
  return 'computadora'
}

/** Lo mismo, leyendo la ventana de verdad. */
export function dispositivoActual() {
  if (typeof window === 'undefined') return 'desconocido'
  return tipoDeDispositivo({
    ancho: window.innerWidth,
    tactil: (navigator.maxTouchPoints ?? 0) > 0,
  })
}

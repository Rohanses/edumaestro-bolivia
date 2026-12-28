/**
 * Registro de errores (propuesta 6 de nuevas tecnologías, 28-12-2026). Hasta
 * ahora, si la app fallaba en el celular de un maestro, el dueño se enteraba
 * sólo si el maestro escribía. Ahora cada error de JavaScript queda en la
 * tabla app_errores y se ve en /admin → Errores.
 *
 * Qué se manda: el mensaje y la pila cortados, la pantalla (sin lo que va
 * después de «?», que puede traer un código de familia), el sitio, la versión
 * y el navegador. Nunca datos del PDC, del cuaderno ni de estudiantes.
 */

const MAX_POR_SESION = 10

// Ruido que no es un error de la app: extensiones del navegador, el aviso del
// ResizeObserver, scripts de otros dominios y cortes de internet.
const RUIDO = [
  /ResizeObserver loop/i,
  /^Script error\.?$/i,
  /chrome-extension:|moz-extension:|safari-extension:/i,
  /Failed to fetch|Load failed|NetworkError|network error|ERR_INTERNET_DISCONNECTED/i,
  /AbortError|The operation was aborted/i,
]

export const esRuido = (texto) => RUIDO.some((r) => r.test(String(texto ?? '')))

/** Correos y números largos (C.I., RUDE, teléfonos) se tapan por si acaso. */
export function limpiar(texto, max) {
  return String(texto ?? '')
    .replace(/[\w.+-]+@[\w-]+\.[\w.]+/g, '[correo]')
    .replace(/\d{7,}/g, '[número]')
    .slice(0, max)
}

/** Lo que se guarda de un error. null si es ruido. */
export function armarRegistro(
  error,
  { ruta = '/', sitio = 'pdcfaster', version = '', navegador = '' } = {},
) {
  const mensaje = error?.message ?? (typeof error === 'string' ? error : String(error ?? ''))
  if (!mensaje || esRuido(mensaje) || esRuido(error?.stack)) return null
  return {
    p_mensaje: limpiar(
      `${error?.name && error.name !== 'Error' ? error.name + ': ' : ''}${mensaje}`,
      300,
    ),
    p_pila: limpiar(error?.stack ?? '', 1500),
    p_ruta: String(ruta).split('?')[0].split('#')[0].slice(0, 200),
    p_sitio: sitio,
    p_version: String(version).slice(0, 40),
    p_navegador: String(navegador).slice(0, 250),
  }
}

/** Un mismo error una sola vez por sesión, y como mucho 10 distintos. */
export function crearFiltro(max = MAX_POR_SESION) {
  const vistos = new Set()
  return (reg) => {
    if (!reg || vistos.size >= max) return false
    const clave = reg.p_mensaje + '|' + reg.p_ruta
    if (vistos.has(clave)) return false
    vistos.add(clave)
    return true
  }
}

/**
 * Escucha los errores de la página. `enviar` recibe el registro; si falla,
 * no pasa nada (no queremos un error por registrar un error).
 */
let registrarGlobal = null

/** Para los errores que React atrapa (ErrorBoundary) y no llegan a la ventana. */
export const registrarError = (error) => registrarGlobal?.(error)

export function escucharErrores({ enviar, contexto, win = window }) {
  const pasa = crearFiltro()
  const registrar = (error) => {
    try {
      const reg = armarRegistro(error, contexto())
      if (pasa(reg)) Promise.resolve(enviar(reg)).catch(() => {})
    } catch {
      /* nada */
    }
  }
  win.addEventListener('error', (e) => registrar(e.error ?? e.message))
  win.addEventListener('unhandledrejection', (e) => registrar(e.reason))
  registrarGlobal = registrar
  return registrar
}

/**
 * Para /admin → Errores: los mismos errores juntos, el más reciente primero.
 * `filas` vienen de app_errores ordenadas por fecha descendente.
 */
export function agruparErrores(filas) {
  const grupos = new Map()
  for (const f of filas ?? []) {
    let g = grupos.get(f.mensaje)
    if (!g) {
      g = {
        mensaje: f.mensaje,
        veces: 0,
        ultimo: f.creado,
        rutas: new Map(),
        sitios: new Set(),
        usuarios: new Set(),
        ejemplo: f,
      }
      grupos.set(f.mensaje, g)
    }
    g.veces++
    g.rutas.set(f.ruta, (g.rutas.get(f.ruta) ?? 0) + 1)
    g.sitios.add(f.sitio)
    if (f.usuario_id) g.usuarios.add(f.usuario_id)
  }
  return [...grupos.values()]
    .map((g) => ({
      ...g,
      rutas: [...g.rutas.entries()].sort((a, b) => b[1] - a[1]).map(([r]) => r),
      sitios: [...g.sitios],
      usuarios: g.usuarios.size,
    }))
    .sort((a, b) => (a.ultimo < b.ultimo ? 1 : -1))
}

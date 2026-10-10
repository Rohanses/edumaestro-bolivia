import { traducirErrorContrasena } from './contrasenaFiltrada.js'

/**
 * El texto que ve el maestro cuando algo falla contra el servidor.
 *
 * Supabase responde en inglés y, sin señal, el navegador ni siquiera llega a
 * Supabase: el error es un `TypeError: Failed to fetch`. Las pantallas de
 * acceso mostraban ese mensaje tal cual, y un maestro con datos móviles flojos
 * leía «Failed to fetch» bajo el botón Ingresar sin saber qué hacer. Lo que no
 * se reconoce sigue saliendo como viene, para no esconder un fallo nuevo.
 */
export function traducirError(err) {
  const msg = err?.message ?? String(err ?? '')
  if (/failed to fetch|networkerror|network request failed|load failed|fetch failed/i.test(msg)) {
    return 'No pudimos conectarnos. Revisa tu internet e intenta de nuevo.'
  }
  if (/rate limit|too many requests/i.test(msg)) {
    return 'Hiciste varios intentos seguidos. Espera unos minutos e inténtalo de nuevo.'
  }
  if (/invalid login credentials/i.test(msg)) return 'Correo o contraseña incorrectos.'
  if (/already registered|already been registered/i.test(msg)) {
    return 'Ya existe una cuenta con ese correo. Ingresa con él o recupera tu contraseña.'
  }
  if (/unable to validate email|invalid email|email address .* is invalid/i.test(msg)) {
    return 'Ese correo no parece válido. Revísalo.'
  }
  return traducirErrorContrasena(err)
}

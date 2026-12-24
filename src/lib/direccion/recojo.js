/**
 * Reglas del recojo de niños, sin pantalla ni base (diseño parte 2:
 * https://claude.ai/artifact/JoKktu2sGh2Rt7UojPQJvP).
 *
 * La base vuelve a validar TODO al registrar (direccion_registrar_recojo):
 * aquí se decide sólo lo que la puerta muestra, también sin señal.
 */
import { enBolivia } from './reglas.js'

/** QR del adulto: distinto prefijo que el carnet del estudiante, para que
 *  pasar un carnet de estudiante en «Salida» no se tome por un adulto. */
export const PREFIJO_QR_RECOJO = 'EDUR1:'

export const textoQRRecojo = (token) => `${PREFIJO_QR_RECOJO}${token}`

export function tokenRecojoDeQR(texto) {
  const t = String(texto ?? '').trim()
  if (!t.startsWith(PREFIJO_QR_RECOJO)) return null
  const token = t.slice(PREFIJO_QR_RECOJO.length)
  return /^[A-Za-z0-9]{12,64}$/.test(token) ? token : null
}

/**
 * Del CI se guardan SÓLO los últimos 4 dígitos. Si escriben el número entero
 * (lo más común), se toman los 4 últimos y el resto ni se manda.
 */
export function ultimos4(ci) {
  const d = String(ci ?? '').replace(/\D/g, '')
  return d.length >= 4 ? d.slice(-4) : null
}

/** ¿La autorización vale hoy? Sin fechas vale siempre; un día = desde = hasta. */
export function vigenteHoy(aut, fecha = enBolivia(new Date()).fecha) {
  return (!aut.desde || aut.desde <= fecha) && (!aut.hasta || aut.hasta >= fecha)
}

/** Los niños que este adulto puede llevar hoy, según el padrón guardado. */
export function ninosDeHoy(filaPadron, fecha) {
  return (filaPadron?.ninos ?? []).filter((n) => vigenteHoy(n, fecha))
}

/** Un permiso de un solo día para hoy («hoy lo recoge su tía Rosa»). */
export function permisoDeUnDia(fecha = enBolivia(new Date()).fecha) {
  return { valido_desde: fecha, valido_hasta: fecha }
}

/** Esperando aprobación: minutos que lleva, y si ya toca llamar (15 min). */
export const MINUTOS_PARA_LLAMAR = 15
export function esperaDe(solicitud, ahora = new Date()) {
  const min = Math.floor((ahora - new Date(solicitud.creada_en)) / 60000)
  return { minutos: min, llamar: solicitud.respuesta === 'pendiente' && min >= MINUTOS_PARA_LLAMAR }
}

/** Errores de la base que NO se arreglan reintentando: la entrega se aparta. */
export const esRechazoDefinitivo = (mensaje) =>
  /No autorizado|otro colegio/i.test(String(mensaje ?? ''))

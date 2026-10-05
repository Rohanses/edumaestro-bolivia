import { puedeElegirOrientacion } from '../constants/formatosPDC.js'

/**
 * El formato de hoja que el maestro quiere para TODOS sus PDC (pedido del
 * usuario, 05-10-2026: «que muestren si están para descargarse en vertical u
 * horizontal, para que todos salgan en un mismo formato»).
 *
 * POR QUÉ. La orientación se elegía en cada PDC y quedaba guardada en él: unos
 * salían verticales y otros horizontales, y en «Mis PDC» no se veía cuál era
 * cuál. Ahora hay una preferencia de la cuenta (`users.formato_pdc`) que manda
 * sobre lo guardado en cada PDC en TODAS las descargas: el editor, «Mis PDC»,
 * el cuaderno y WhatsApp. Sin preferencia, cada PDC sale como se guardó.
 *
 * Vive aquí (no en un hook) porque las descargas de PDC guardados son
 * funciones sueltas; el Layout la pone al día cuando cambia el perfil.
 */
const VALIDAS = ['vertical', 'horizontal']
let preferida = null

export function ponerOrientacionPreferida(valor) {
  preferida = VALIDAS.includes(valor) ? valor : null
}

export const orientacionPreferida = () => preferida

/**
 * Con qué orientación sale un PDC: la preferida si su nivel deja elegir, la
 * guardada en el PDC si no hay preferencia, y vertical si nada.
 */
export function orientacionDe(pdc, elegida = preferida) {
  if (!puedeElegirOrientacion(pdc?.nivel)) return 'vertical'
  if (VALIDAS.includes(elegida)) return elegida
  return VALIDAS.includes(pdc?.formato_salida?.orientacion)
    ? pdc.formato_salida.orientacion
    : 'vertical'
}

export const nombreOrientacion = (o) => (o === 'horizontal' ? 'Horizontal' : 'Vertical')

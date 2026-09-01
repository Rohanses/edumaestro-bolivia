/**
 * El enlace de WhatsApp con el que el equipo responde un reporte.
 *
 * El número puede venir del propio reporte —se pide al escribirlo, porque
 * NINGUNO de los 626 usuarios tenía teléfono guardado— o del perfil, si alguna
 * vez lo dejó. Bolivia usa 8 dígitos y `wa.me` exige el código de país, así que
 * a un número local se le antepone el 591; a uno que ya lo trae, no.
 */
export function hrefWhatsAppSoporte(reporte) {
  const crudo = reporte?.telefono || reporte?.usuario?.telefono || ''
  const digitos = String(crudo)
    .replace(/[^0-9]/g, '')
    .replace(/^0+/, '')
  if (digitos.length < 8) return ''
  const numero = digitos.length === 8 ? `591${digitos}` : digitos
  const texto = `Hola, te escribo de PDCFast Bolivia por tu mensaje: «${String(
    reporte?.mensaje ?? '',
  ).slice(0, 120)}»`
  return `https://wa.me/${numero}?text=${encodeURIComponent(texto)}`
}

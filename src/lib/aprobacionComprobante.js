/**
 * Qué pasa con el saldo del maestro al aprobar un comprobante.
 *
 * Al subir el comprobante se adelantan créditos (trigger
 * `anticipar_creditos_comprobante`), y la aprobación sólo suma lo que falta.
 * El panel decía «se acreditarán 20» aunque los 20 ya estuvieran en la cuenta,
 * y parecía que se daban dos veces. Este módulo dice el número de verdad, el
 * mismo que asienta `admin_aprobar_comprobante`.
 */

/** Créditos que vale el comprobante con el paquete `paquete` (o el suyo). */
export function totalDelComprobante(c, paquete, creditosPorDefecto) {
  const veces = Math.max(1, Number(c?.meses ?? 1))
  if (paquete) return paquete.creditos * veces
  return c?.creditos ?? veces * creditosPorDefecto
}

/** Lo que la aprobación SUMA (positivo) o DESCUENTA (negativo) ahora. */
export function diferenciaAlAprobar(total, anticipado = 0) {
  return total - (anticipado ?? 0)
}

/**
 * El texto de la confirmación. `paqueteCambiado` es el nombre del paquete
 * pagado cuando no coincide con el elegido.
 */
export function mensajeAprobacion({ nombre, total, anticipado = 0, paqueteCambiado = null }) {
  const diferencia = diferenciaAlAprobar(total, anticipado)
  const partes = []
  if (paqueteCambiado)
    partes.push(`Se aprobará como paquete ${paqueteCambiado} (⚡${total}), que es lo que pagó.`)
  if (anticipado > 0) partes.push(`Al subir el comprobante ya recibió ⚡${anticipado}.`)
  if (diferencia > 0)
    partes.push(
      anticipado > 0
        ? `Ahora se le suman ⚡${diferencia} más (total ⚡${total}).`
        : `Se acreditarán ⚡${diferencia} créditos a ${nombre}.`,
    )
  else if (diferencia < 0)
    partes.push(
      `Pagó menos de lo adelantado: se le descuentan ⚡${-diferencia} (queda en ⚡${total}).`,
    )
  else partes.push('No se suma nada más: lo adelantado ya cubre lo que pagó.')
  return partes.join(' ')
}

/** El aviso tras aprobar, con lo que la base dice que asentó. */
export function avisoAprobado(resultado, totalEsperado, anticipadoEsperado) {
  const acreditado =
    resultado?.acreditado ?? diferenciaAlAprobar(totalEsperado, anticipadoEsperado)
  if (acreditado > 0) return `⚡ ${acreditado} créditos sumados ✓`
  if (acreditado < 0) return `Aprobado: se descontaron ⚡${-acreditado} adelantados de más ✓`
  return 'Aprobado ✓ (lo adelantado ya cubría el pago)'
}

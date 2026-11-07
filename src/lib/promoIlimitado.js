// «Última promoción» (dueño, 07-11-2026): acceso ILIMITADO a PDC, herramientas
// del Cuaderno y Packs didácticos hasta el 31-12-2026 por Bs 33. Se compra
// hasta el 22-11-2026 (hora de Bolivia). El Pase familia NO entra: lo pagan
// los papás y su cobro (`pagar_pase_con_creditos`) no mira el plan.
//
// Cómo funciona: es un paquete más del catálogo `cat_paquetes` con 0 créditos
// (migración 2026-11-07-promo-ilimitado.sql), así que el comprobante pasa por
// el mismo QR y la misma revisión, y no se adelanta ningún crédito. Al aprobarlo,
// el panel deja la cuenta en plan 'pro' con `plan_vence` = 31-12: el plan
// vigente de siempre (`esIlimitado`, trigger `limitar_pdc_free`,
// `gastar_creditos`) ya no cobra nada. Los créditos del maestro quedan
// congelados y vuelven a usarse en enero.
// Sin importar supabase: así lo prueba vitest en Node 20 (ver CLAUDE.md).

export const PROMO_ILIMITADO = {
  clave: 'ilimitado-2026',
  precio: 33,
  // Último día con acceso ilimitado (inclusive): `plan_vence` se compara con
  // `>= current_date`.
  vence: '2026-12-31',
  // Último día para comprarla (inclusive), en Bolivia (UTC-4).
  ultimoDiaCompra: '2026-11-22',
}

// 00:00 del 23-11 en Bolivia = 04:00 UTC.
const FIN_COMPRA = Date.parse(`${PROMO_ILIMITADO.ultimoDiaCompra}T04:00:00Z`) + 24 * 60 * 60 * 1000

/** ¿Este paquete del catálogo es la promo? */
export function esPaquetePromo(paquete) {
  return paquete?.clave === PROMO_ILIMITADO.clave
}

/** ¿Todavía se puede comprar? */
export function promoAbierta(ahora = Date.now()) {
  return ahora < FIN_COMPRA
}

/** Días que quedan para comprarla, contando hoy (0 si ya cerró). */
export function diasParaComprar(ahora = Date.now()) {
  if (!promoAbierta(ahora)) return 0
  return Math.ceil((FIN_COMPRA - ahora) / (24 * 60 * 60 * 1000))
}

/**
 * Separa la promo de los paquetes de créditos: las tarjetas de siempre no la
 * muestran (no da créditos y rompería el «Bs./crédito»), va en su propia tarjeta.
 * Fuera de fecha, la promo desaparece aunque la base la tenga activa.
 */
export function separarPromo(paquetes, ahora = Date.now()) {
  const lista = paquetes ?? []
  const promo = lista.find(esPaquetePromo) ?? null
  return {
    promo: promo && promoAbierta(ahora) ? promo : null,
    paquetes: lista.filter((p) => !esPaquetePromo(p)),
  }
}

/** Lo que el panel escribe en la cuenta al aprobar el comprobante de la promo. */
export function planDePromo() {
  return { plan: 'pro', plan_vence: PROMO_ILIMITADO.vence }
}

/** Fecha corta para los textos: «31 de diciembre». */
export const VENCE_TEXTO = '31 de diciembre'
export const ULTIMO_DIA_TEXTO = '22 de noviembre'

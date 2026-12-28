/**
 * Oferta de la prueba en Perú (pieza 7, 27-12-2026): precios en soles y fechas.
 *
 * Los precios son la SUGERENCIA del plan («PDCFaster en Perú»): S/ 9.90 por 30
 * días con 3 sesiones gratis, por debajo de PeruandIA (S/ 19.90) sin pelear con
 * Profe Ágil (S/ 4.90), y un anual porque la comisión de Hotmart pesa menos en
 * una venta grande (20 % en ventas de US$ 5 o menos; 9.9 % + US$ 1 arriba).
 * Los fija el dueño. El cobro NO está activo: activarlo es otro PR, con su «sí».
 */
export const COBRO_ACTIVO = false
export const PRECIOS_CONFIRMADOS = false

export const SESIONES_GRATIS = 3

// Enlaces de pago de Hotmart (uno por plan). Los crea el dueño en su cuenta de
// productor; mientras estén vacíos, la página no ofrece pagar.
export const CHECKOUT_HOTMART = { mensual: '', anual: '' }

/** El enlace para pagar un plan, sólo si el cobro está activo y el enlace existe. */
export function enlaceDePago(planId, activo = COBRO_ACTIVO, enlaces = CHECKOUT_HOTMART) {
  return activo && enlaces[planId] ? enlaces[planId] : null
}

export const PLANES = [
  {
    id: 'mensual',
    nombre: 'Mensual',
    precio: 9.9,
    periodo: '30 días',
    nota: 'Sesiones ilimitadas',
  },
  {
    id: 'anual',
    nombre: 'Anual',
    precio: 79,
    periodo: 'año escolar 2027',
    nota: 'Sale a S/ 6.58 al mes',
    destacado: true,
  },
]

/** «S/ 9.90»: así escriben los precios en Perú (punto decimal). */
export const soles = (n) => `S/ ${Number(n).toFixed(2)}`

/** Lo que cada mes del anual le cuesta al docente, para compararlo con el mensual. */
export const porMes = (plan, meses = 12) => Math.round((plan.precio / meses) * 100) / 100

// Año escolar 2027 (norma presentada el 16-12-2026, El Peruano).
export const FECHAS_2027 = {
  gestion: '1 al 5 de marzo',
  inicioClases: '8 de marzo',
}

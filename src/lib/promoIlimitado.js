// «Última promoción» (dueño, 07-11-2026): acceso ILIMITADO a PDC, herramientas
// del Cuaderno y Packs didácticos hasta el 31-12-2026 por Bs 33. Se compra
// hasta el 22-11-2026 (hora de Bolivia).
// Espacio familia (dueño, 07-11-2026, opción «Docente Bs 33 + familia» a Bs 30):
//   · la cuenta con plan vigente tiene abiertos los juegos de TODOS sus hijos
//     (Familia.jsx trata `esIlimitado` como al admin), así que el maestro que
//     compra la promo recibe el Pase de sus hijos de regalo;
//   · las cuentas de familia tienen su propia promo, Bs 30, mismo plan y fechas.
// El candado del Pase sólo vive en el frontend (`estadoPaseHijo`).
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
  // La de las cuentas de familia (mismo plan, mismas fechas). Desde el
  // 15-11-2026 se cobra POR ESTUDIANTE (dueño): Bs 30 el primer hijo y Bs 20
  // cada hermano. Hay una fila del catálogo por cada cantidad de hijos
  // (`ilimitado-familia-2026-h1` … `-h5`, migración
  // 2026-11-15-promo-familia-por-hijo.sql): así el trigger
  // `fijar_importe_comprobante` sigue poniendo el monto exacto desde la base.
  // La fila sin sufijo es la de antes (Bs 30 hasta 5 hijos): queda apagada,
  // pero quien ya la pagó conserva sus 5 hijos.
  claveFamilia: 'ilimitado-familia-2026',
  precioFamilia: 30,
  precioHermano: 20,
  // Último día con acceso ilimitado (inclusive): `plan_vence` se compara con
  // `>= current_date`.
  vence: '2026-12-31',
  // Las familias siguen hasta el 31-01-2027, mismo precio (dueño, 17-12-2026:
  // «Pase vacaciones» hasta que empiecen las clases).
  venceFamilia: '2027-01-31',
  // Último día para comprarla (inclusive), en Bolivia (UTC-4).
  ultimoDiaCompra: '2026-11-22',
  // Las familias la compran hasta fin de año (dueño, 15-11-2026): al reabrir el
  // Espacio familia es su ÚNICA forma de pago (sin créditos) hasta el 31-12; en
  // 2027 viene un pago mensual.
  ultimoDiaCompraFamilia: '2027-01-31',
}

// 00:00 del 23-11 en Bolivia = 04:00 UTC.
const DIA = 24 * 60 * 60 * 1000
const FIN_COMPRA = Date.parse(`${PROMO_ILIMITADO.ultimoDiaCompra}T04:00:00Z`) + DIA
const FIN_COMPRA_FAMILIA = Date.parse(`${PROMO_ILIMITADO.ultimoDiaCompraFamilia}T04:00:00Z`) + DIA
const finCompra = (familia) => (familia ? FIN_COMPRA_FAMILIA : FIN_COMPRA)

/** ¿Es la de familia? (cualquiera de sus filas, también la de antes) */
export function esPromoFamilia(paquete) {
  const c = paquete?.clave
  return (
    typeof c === 'string' &&
    (c === PROMO_ILIMITADO.claveFamilia || c.startsWith(`${PROMO_ILIMITADO.claveFamilia}-`))
  )
}

/** ¿Este paquete del catálogo es una de las promos (maestro o familia)? */
export function esPaquetePromo(paquete) {
  return paquete?.clave === PROMO_ILIMITADO.clave || esPromoFamilia(paquete)
}

/** Máximo de hijos que se pagan juntos en la promo de familia. */
export const MAX_HIJOS_PROMO_FAMILIA = 5

/** Cantidad de hijos llevada a 1…5. */
function acotarHijos(n) {
  const v = Math.floor(Number(n) || 0)
  return Math.min(Math.max(v, 1), MAX_HIJOS_PROMO_FAMILIA)
}

/** La fila del catálogo para N hijos: `ilimitado-familia-2026-h3`. */
export function claveFamiliaPara(hijos) {
  return `${PROMO_ILIMITADO.claveFamilia}-h${acotarHijos(hijos)}`
}

/**
 * Hermanos que se suman DESPUÉS de pagar la promo (dueño, 15-11-2026): la
 * familia que pagó 1 hijo y a los días agrega otro paga Bs 20 por él, no la
 * promo entera otra vez. Filas `ilimitado-familia-2026-mas1` … `-mas4`.
 */
export function claveHermanosPara(n) {
  const v = Math.min(Math.max(Math.floor(Number(n) || 0), 1), MAX_HIJOS_PROMO_FAMILIA - 1)
  return `${PROMO_ILIMITADO.claveFamilia}-mas${v}`
}

/** ¿Es la fila de hermanos sumados después? */
export function esHermanosDespues(clave) {
  return typeof clave === 'string' && /^ilimitado-familia-2026-mas\d+$/.test(clave)
}

/** Bs 30 el primero y Bs 20 cada hermano: 1 → 30, 2 → 50, 3 → 70… */
export function precioFamiliaPara(hijos) {
  return PROMO_ILIMITADO.precioFamilia + PROMO_ILIMITADO.precioHermano * (acotarHijos(hijos) - 1)
}

/**
 * Cuántos hijos abre una promo pagada. La de maestro y la de familia de antes
 * (sin sufijo) abren hasta HIJOS_PROMO; la nueva, los que se pagaron.
 */
export function hijosDePromo(clave) {
  if (typeof clave !== 'string') return 0
  const m = clave.match(/^ilimitado-familia-2026-h(\d+)$/)
  if (m) return acotarHijos(m[1])
  const mas = clave.match(/^ilimitado-familia-2026-mas(\d+)$/)
  if (mas) return Math.max(0, Math.floor(Number(mas[1]) || 0))
  if (clave === PROMO_ILIMITADO.claveFamilia || clave === PROMO_ILIMITADO.clave) return HIJOS_PROMO
  return 0
}

/**
 * Cuántos hijos tiene abiertos la cuenta sumando TODOS sus pagos de promo
 * aprobados: la promo y los hermanos sumados después.
 */
export function hijosPagadosDe(claves) {
  return (claves ?? []).reduce((t, c) => t + hijosDePromo(c), 0)
}

/** ¿La cuenta es de familia (papá/mamá) y no de maestro? */
export function esCuentaFamilia(profile) {
  return profile?.tipo_cuenta === 'familia'
}

/** ¿Todavía se puede comprar? (`familia`: la de las cuentas de familia) */
export function promoAbierta(ahora = Date.now(), { familia = false } = {}) {
  return ahora < finCompra(familia)
}

/** Días que quedan para comprarla, contando hoy (0 si ya cerró). */
export function diasParaComprar(ahora = Date.now(), { familia = false } = {}) {
  if (!promoAbierta(ahora, { familia })) return 0
  return Math.ceil((finCompra(familia) - ahora) / DIA)
}

/**
 * Separa la promo de los paquetes de créditos: las tarjetas de siempre no la
 * muestran (no da créditos y rompería el «Bs./crédito»), va en su propia tarjeta.
 * Fuera de fecha, la promo desaparece aunque la base la tenga activa.
 */
export function separarPromo(
  paquetes,
  { familia = false, hijos = 1, pagados = 0, ahora = Date.now() } = {},
) {
  const lista = paquetes ?? []
  const abierta = promoAbierta(ahora, { familia })
  // Familia: una opción por cantidad de hijos, de 1 a 5, en orden. Si ya pagó
  // la promo, sólo los hermanos que faltan, a Bs 20 cada uno.
  const despues = familia && pagados > 0
  const clave = despues ? claveHermanosPara : claveFamiliaPara
  const cuantas = despues ? MAX_HIJOS_PROMO_FAMILIA - 1 : MAX_HIJOS_PROMO_FAMILIA
  const opciones =
    familia && abierta
      ? Array.from({ length: cuantas }, (_, i) =>
          lista.find((p) => p.clave === clave(i + 1)),
        ).filter(Boolean)
      : []
  const quiere = despues ? hijos - pagados : hijos
  const promo = familia
    ? (opciones.find((p) => p.clave === clave(quiere)) ?? opciones[0] ?? null)
    : abierta
      ? (lista.find((p) => p.clave === PROMO_ILIMITADO.clave) ?? null)
      : null
  return {
    promo,
    opciones,
    paquetes: lista.filter((p) => !esPaquetePromo(p)),
  }
}

/** Lo que el panel escribe en la cuenta al aprobar el comprobante de la promo. */
export function planDePromo({ familia = false } = {}) {
  return { plan: 'pro', plan_vence: familia ? PROMO_ILIMITADO.venceFamilia : PROMO_ILIMITADO.vence }
}

/** Cuántos hijos de la cuenta quedan abiertos con la promo (dueño, 07-11-2026). */
export const HIJOS_PROMO = 5

/** Fecha corta para los textos: «31 de diciembre». */
export const VENCE_TEXTO = '31 de diciembre'
export const ULTIMO_DIA_TEXTO = '22 de noviembre'
export const ULTIMO_DIA_FAMILIA_TEXTO = '31 de enero'
/** Hasta cuándo juegan las familias que pagan la promo. */
export const VENCE_FAMILIA_TEXTO = '31 de enero'

/** «1 hijo» / «3 hijos». */
export function textoHijos(n) {
  return n === 1 ? '1 hijo' : `${n} hijos`
}

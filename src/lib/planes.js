// Lógica de plan y créditos compartida entre vistas (perfil, layout, gate del
// cliente). Esto es sólo para mostrarle el estado correcto al maestro: QUIEN
// COBRA DE VERDAD es el trigger `limitar_pdc_free` de la base, y para el
// Cuaderno la RPC `gastar_creditos`.
//
// (Aquí decía que la fuente de verdad era la Edge Function `generar-pdc`. No
// existe: el proyecto no tiene ninguna Edge Function desplegada. Quien fuera a
// tocar el cobro confiando en ese comentario habría buscado donde no era.)

import { hoyEnBolivia } from './fechaBolivia.js'

/**
 * ¿El plan de pago sigue vigente? Pro/Institucional con plan_vence >= hoy.
 * «Hoy» es el de Bolivia: el plan vale hasta la medianoche de su último día.
 */
export function planVigente(profile, ahora = Date.now()) {
  if (!profile) return false
  if (profile.plan === 'free') return false
  if (!profile.plan_vence) return profile.plan !== 'free' // institucional sin vencimiento
  return profile.plan_vence >= hoyEnBolivia(ahora)
}

/** Plan efectivo tras aplicar el vencimiento: 'free' si el Pro/Inst. ya venció. */
export function planEfectivo(profile, ahora = Date.now()) {
  if (!profile) return 'free'
  if (profile.plan === 'free') return 'free'
  // Si hay fecha y ya pasó, vuelve a free.
  if (profile.plan_vence && profile.plan_vence < hoyEnBolivia(ahora)) {
    return 'free'
  }
  return profile.plan
}

// ── Modelo de CRÉDITOS (2026-07-02, cobro por materias 2026-08-16) ──
// Un PDC nuevo guardado cuesta según cuántas materias lleve (los derivados
// siguen gratis). Saldo sin caducidad; los paquetes viven en `cat_paquetes`;
// CREDITOS_BIENVENIDA al registrarse.
// Legado: un plan Pro/Institucional VIGENTE sigue ilimitado hasta vencer.
// La fuente de verdad e inviolable es el trigger `limitar_pdc_free` en la DB.

/**
 * Paquete comercial de siempre: 20 créditos por pago.
 *
 * Desde el catálogo `cat_paquetes` hay tres tamaños y el precio lo pone la
 * base. Esta constante sobrevive como RESPALDO —y sólo para eso—: es lo que
 * vale un comprobante que llegó sin paquete (los nueve anteriores al catálogo,
 * o uno enviado por WhatsApp). Debe coincidir con el `* 20` de
 * `fijar_importe_comprobante()`.
 */
export const CREDITOS_POR_PAQUETE = 20

/**
 * Créditos de regalo al registrarse (una vez por correo).
 *
 * Eran 2, y un PDC de Inicial o Primaria con todas sus áreas cuesta 3 o 4: el
 * maestro de esos niveles no podía probar ni uno. De los PDC guardados hasta el
 * 13-09-2026, 45 de 57 de Inicial y 52 de 190 de Primaria costaban más de 2.
 * Con 4 alcanza el más caro (`COSTO_MAXIMO_PDC`).
 *
 * DEBE coincidir con `v_creditos` en `handle_new_user()` de la base: lo vigila
 * `bienvenida.test.js`.
 */
export const CREDITOS_BIENVENIDA = 4

/**
 * Bs. por crédito. Es el número que de verdad compara dos paquetes, y el que
 * el maestro no debería tener que calcular de cabeza.
 */
export function precioPorCredito(paquete) {
  const creditos = Number(paquete?.creditos) || 0
  if (creditos <= 0) return 0
  return Number(paquete.precio) / creditos
}

/**
 * Cuánto se ahorra un paquete frente al MÁS CARO por crédito, en porcentaje
 * entero. Se compara contra el más caro y no contra el destacado porque el
 * ahorro tiene que crecer con el tamaño: si la referencia fuera el del medio,
 * el pequeño mostraría un ahorro negativo.
 */
export function ahorroPorcentaje(paquete, paquetes) {
  const referencia = Math.max(...(paquetes ?? []).map(precioPorCredito), 0)
  const propio = precioPorCredito(paquete)
  if (!referencia || !propio || propio >= referencia) return 0
  return Math.round((1 - propio / referencia) * 100)
}

/** Tope de créditos por PDC, por caro que sea (ver COSTO_MAXIMO en la DB). */
export const COSTO_MAXIMO_PDC = 4

/** Saldo de créditos del perfil (0 si aún no cargó o no tiene). */
export function creditosDe(profile) {
  return Math.max(0, Number(profile?.creditos ?? 0))
}

/**
 * Cuántas materias lleva un PDC, a partir de su `pdc_areas`.
 *
 * El campo tiene DOS formas según el flujo que lo creó:
 *   · array  — PDC regular multi-área: una entrada por materia.
 *   · objeto — modular/especial/multigrado: las áreas van anidadas bajo una
 *     única clave raíz, p. ej. {multigrado: {areas: [...]}}.
 * No se asumen los nombres de las claves raíz para que un flujo nuevo no
 * quede contando 1 por olvido.
 */
export function materiasDePDC(areas) {
  if (Array.isArray(areas)) return Math.max(1, areas.length)
  if (areas && typeof areas === 'object') {
    const anidadas = Object.values(areas)
      .map((v) => (Array.isArray(v?.areas) ? v.areas.length : 0))
      .filter((n) => n > 0)
    return anidadas.length > 0 ? Math.max(1, Math.max(...anidadas)) : 1
  }
  return 1
}

/**
 * Créditos que cuesta guardar un PDC: la primera materia vale 1 y cada
 * materia adicional media, con tope de 4.
 *
 *   1 materia → 1 · 2-3 → 2 · 4-5 → 3 · 6 o más → 4
 *
 * DEBE coincidir con `costo_creditos_pdc()` en la DB (migración
 * 2026-08-16-creditos-por-materia.sql). Acepta el `pdc_areas` completo o
 * directamente un número de materias.
 */
export function costoCreditosPDC(areasOCantidad) {
  const n =
    typeof areasOCantidad === 'number'
      ? Math.max(1, Math.floor(areasOCantidad))
      : materiasDePDC(areasOCantidad)
  return Math.min(1 + Math.ceil((n - 1) / 2), COSTO_MAXIMO_PDC)
}

/**
 * ¿Genera sin gastar créditos? Admin, o acceso ilimitado de cortesía vigente.
 *
 * OJO al activarlo: mientras dure, al maestro NO se le descuenta nada y su saldo
 * queda congelado. No es la forma de acreditar una recarga —para eso están los
 * créditos— sino un permiso aparte, para convenios. Mezclar las dos cosas dejó
 * 12 cuentas con 271 créditos que no se iban a gastar nunca.
 */
export function esIlimitado(profile) {
  if (profile?.rol === 'admin') return true
  return planEfectivo(profile) !== 'free'
}

/**
 * ¿Puede generar (guardar/descargar) un PDC ahora mismo?
 *
 * `costo` es lo que cobrará el trigger. Se comprueba contra el saldo REAL y
 * no contra "> 0": si no, la maestra armaría un plan de 6 materias con 2
 * créditos y recién al guardar recibiría `sin_creditos`, perdiendo el trabajo.
 */
export function puedeGenerar(profile, costo = 1) {
  return esIlimitado(profile) || creditosDe(profile) >= Math.max(1, costo)
}

/** Alias histórico (antes "cuenta activada"): hoy = puede generar. */
export function cuentaActivada(profile) {
  return puedeGenerar(profile)
}

/** Formatea una fecha 'YYYY-MM-DD' a algo legible en es-BO. */
export function formatoFecha(iso) {
  if (!iso) return ''
  const [y, m, d] = iso.split('-')
  return `${d}/${m}/${y}`
}

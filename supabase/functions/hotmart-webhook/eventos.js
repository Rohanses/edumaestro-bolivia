/**
 * Lógica del webhook de Hotmart (pieza 6 del plan de Perú, 28-12-2026). El
 * dueño eligió Hotmart: es el único camino que acepta Yape sin empresa ni socio
 * en Perú. Esta lógica es pura y se prueba aquí; la Edge Function
 * `supabase/functions/hotmart-webhook/` lleva una COPIA idéntica (eventos.js),
 * porque el empaquetador de Supabase no siempre resuelve archivos fuera de su
 * carpeta. Un test fija que las dos copias son iguales.
 *
 * Fuente: documentación de webhooks de Hotmart, versión 2.0.0 (eventos de
 * compra y de suscripción, cabecera X-HOTMART-HOTTOK). Antes de activar el
 * cobro hay que comparar con un envío de prueba real desde el panel de Hotmart.
 */

// Qué hacer con cada evento. Hotmart vuelve a mandar PURCHASE_APPROVED en cada
// renovación de la suscripción: por eso «activar» SUMA días, no los reemplaza.
const ACCIONES = {
  PURCHASE_APPROVED: 'activar',
  PURCHASE_COMPLETE: 'activar',
  PURCHASE_REFUNDED: 'quitar',
  PURCHASE_CHARGEBACK: 'quitar',
  PURCHASE_CANCELED: 'quitar',
  PURCHASE_PROTEST: 'quitar',
  // Cancelar la suscripción no corta lo ya pagado: deja de renovarse.
  SUBSCRIPTION_CANCELLATION: 'no_renovar',
}

export const DIAS_POR_PLAN = { mensual: 30, anual: 365 }

export function accionDeEvento(evento) {
  return ACCIONES[evento] ?? 'ignorar'
}

/** Lo que importa de un envío de Hotmart. El correo puede faltar: Hotmart lo omite si el comprador no lo dio. */
export function leerEvento(cuerpo) {
  const d = cuerpo?.data ?? {}
  const email = String(d.buyer?.email ?? '')
    .trim()
    .toLowerCase()
  return {
    evento: String(cuerpo?.event ?? ''),
    email: email || null,
    productoId: d.product?.id != null ? String(d.product.id) : null,
    transaccion: d.purchase?.transaction ? String(d.purchase.transaction) : null,
    suscriptor: d.subscription?.subscriber?.code ? String(d.subscription.subscriber.code) : null,
  }
}

/**
 * «123:mensual,456:anual» → { '123': 'mensual', '456': 'anual' }. Va en una
 * variable de entorno porque los ids de producto los crea el dueño en Hotmart.
 */
export function leerProductos(texto) {
  const mapa = {}
  for (const par of String(texto ?? '').split(',')) {
    const [id, plan] = par.split(':').map((x) => x?.trim())
    if (id && DIAS_POR_PLAN[plan]) mapa[id] = plan
  }
  return mapa
}

/** Nuevo vencimiento: desde hoy o desde el que ya tenía, lo que sea más tarde. */
export function nuevoVencimiento(venceActual, plan, ahora = new Date()) {
  const dias = DIAS_POR_PLAN[plan]
  if (!dias) return null
  const base = venceActual && new Date(venceActual) > ahora ? new Date(venceActual) : ahora
  return new Date(base.getTime() + dias * 86_400_000).toISOString()
}

/** Compara el token con tiempo constante, para no filtrar cuántos caracteres acierta un intruso. */
export function tokenValido(recibido, esperado) {
  const a = String(recibido ?? '')
  const b = String(esperado ?? '')
  if (!b || a.length !== b.length) return false
  let dif = 0
  for (let i = 0; i < a.length; i++) dif |= a.charCodeAt(i) ^ b.charCodeAt(i)
  return dif === 0
}

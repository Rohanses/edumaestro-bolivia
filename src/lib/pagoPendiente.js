/**
 * El pago que quedó a medias al irse a la app del banco.
 *
 * POR QUÉ. En el celular, pagar el QR obliga a salir de PDCFast: se abre la app
 * bancaria, se escanea, se confirma. Al volver, el sistema muchas veces ya
 * cerró la pestaña o la PWA para liberar memoria, y la recarga empieza de cero
 * —elegir el paquete otra vez— justo cuando lo único que faltaba era subir la
 * foto. De 14 maestros sin saldo que abrieron la recarga en un mes, 5 llegaron
 * al QR y ninguno subió el comprobante (medido el 12-10-2026).
 *
 * Se recuerda sólo el paquete elegido y cuándo: el precio lo vuelve a fijar la
 * base al subir el comprobante (`fijar_importe_comprobante`), así que lo que
 * se guarde aquí nunca decide cuánto se cobra.
 */
const CLAVE = 'pdcfast:pago-pendiente'

// Pasados dos días ya no es «volví del banco»: recordárselo sería insistir.
export const VIGENCIA_MS = 48 * 60 * 60 * 1000

export function guardarPagoPendiente(paquete, { ahora = Date.now(), almacen } = {}) {
  if (!paquete) return
  try {
    const st = almacen ?? globalThis.localStorage
    st?.setItem(
      CLAVE,
      JSON.stringify({
        clave: paquete.clave ?? null,
        nombre: paquete.nombre ?? '',
        precio: paquete.precio ?? null,
        creditos: paquete.creditos ?? null,
        desde: ahora,
      }),
    )
  } catch {
    /* sin almacenamiento (modo privado): se pierde el recordatorio, nada más */
  }
}

export function leerPagoPendiente({ ahora = Date.now(), almacen } = {}) {
  try {
    const st = almacen ?? globalThis.localStorage
    const crudo = st?.getItem(CLAVE)
    if (!crudo) return null
    const p = JSON.parse(crudo)
    if (!p || typeof p.desde !== 'number' || ahora - p.desde > VIGENCIA_MS) {
      st.removeItem(CLAVE)
      return null
    }
    return p
  } catch {
    return null
  }
}

export function borrarPagoPendiente({ almacen } = {}) {
  try {
    ;(almacen ?? globalThis.localStorage)?.removeItem(CLAVE)
  } catch {
    /* nada que borrar */
  }
}

import { createContext, useContext } from 'react'

// Contexto de la recarga de créditos. Separado del Provider
// (components/RecargaProvider.jsx) para que ese archivo exporte SÓLO
// componentes y no dispare react-refresh/only-export-components.
export const RecargaContext = createContext(null)

/**
 * `abrirRecarga(origen)` levanta el modal de pago encima de lo que el maestro
 * esté haciendo. El `origen` es sólo para la analítica: sirve para saber desde
 * dónde se compra de verdad (el aviso de saldo agotado, la píldora del saldo,
 * el muro al guardar…).
 *
 * Fuera del provider devuelve un no-op en vez de reventar: hay pantallas
 * legales y de acceso que se montan sin el Layout.
 */
export function useRecarga() {
  return useContext(RecargaContext) ?? { abrirRecarga: () => {} }
}

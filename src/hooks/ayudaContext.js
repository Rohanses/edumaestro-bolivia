import { createContext, useContext } from 'react'

// Contexto del centro de ayuda. Separado del Provider para que ese archivo
// exporte SÓLO componentes y no dispare react-refresh/only-export-components.
export const AyudaContext = createContext(null)

/**
 * `abrirAyuda({ tipo, contexto })` levanta el formulario de reporte desde
 * cualquier pantalla, ya apuntando al problema.
 *
 * El `contexto` es lo que sabe quien llama —nivel, área, grado, acción que
 * falló— y viaja con el mensaje: es la diferencia entre «no me funciona» y un
 * reporte que se puede resolver sin tres idas y vueltas.
 *
 * Fuera del provider no hace nada, en vez de reventar: hay pantallas legales y
 * de acceso que se montan sin el Layout.
 */
export function useAyuda() {
  return useContext(AyudaContext) ?? { abrirAyuda: () => {} }
}

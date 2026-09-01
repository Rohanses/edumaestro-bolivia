import { useCallback, useMemo, useState } from 'react'
import { AyudaContext } from '../hooks/ayudaContext.js'
import SugerenciaModal from './SugerenciaModal.jsx'
import { track } from '../lib/analytics.js'

/**
 * El formulario de ayuda, disponible desde cualquier pantalla.
 *
 * POR QUÉ ASÍ. El buzón vivía sólo en el pie de página y recibió UN mensaje en
 * toda la vida del producto, con 626 usuarios. Un reporte se escribe en el
 * momento en que algo falla y en la pantalla donde falló —no bajando hasta el
 * pie después—, así que la app tiene que poder abrirlo desde donde ocurre el
 * fallo y llevarse el contexto puesto.
 */
export default function AyudaProvider({ children }) {
  const [abierto, setAbierto] = useState(null) // { tipo, contexto } | null

  const abrirAyuda = useCallback((opciones = {}) => {
    track('ayuda_abierta', { origen: opciones.contexto?.accion ?? 'menu' })
    setAbierto({ tipo: opciones.tipo ?? 'problema', contexto: opciones.contexto ?? null })
  }, [])

  const valor = useMemo(() => ({ abrirAyuda }), [abrirAyuda])

  return (
    <AyudaContext.Provider value={valor}>
      {children}
      {abierto && (
        <SugerenciaModal
          open
          tipoInicial={abierto.tipo}
          contexto={abierto.contexto}
          onClose={() => setAbierto(null)}
        />
      )}
    </AyudaContext.Provider>
  )
}

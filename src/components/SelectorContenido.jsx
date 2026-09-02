import { useMemo, useState } from 'react'
import { useContenidos } from '../hooks/useCatalogoSEP.js'
import { buscarTemas, terminosDe } from '../lib/buscarTemas.js'
import Modal from './ui/Modal.jsx'
import CampoBusqueda from './ui/CampoBusqueda.jsx'
import Resaltado from './ui/Resaltado.jsx'

/**
 * Modal para elegir el contenido de UNA semana del PDC.
 * Lista los contenidos del trimestre con su semana sugerida.
 */
export default function SelectorContenido({ open, onClose, contexto, valorId, onElegir }) {
  const { contenidos, loading } = useContenidos(open ? contexto : null)
  // Misma búsqueda que en la ventana de temas del panel: el maestro que llena
  // una semana suelta busca igual que el que elige los temas del PDC.
  const [busqueda, setBusqueda] = useState('')
  const visibles = useMemo(() => buscarTemas(contenidos, busqueda), [contenidos, busqueda])
  const terminos = useMemo(() => terminosDe(busqueda), [busqueda])

  if (!open) return null

  return (
    <Modal open={open} onClose={onClose} title="Elige el contenido">
      <div className="max-h-[60vh] overflow-y-auto -mx-1 px-1">
        {loading ? (
          <div className="grid gap-2">
            {[1, 2, 3].map((i) => (
              <div key={i} className="h-20 rounded-xl bg-slate-100 animate-pulse" />
            ))}
          </div>
        ) : contenidos.length === 0 ? (
          <p className="text-sm text-slate-500 italic text-center py-6">
            El catálogo todavía no tiene contenidos para este contexto. Próximamente.
          </p>
        ) : (
          <div className="space-y-2">
            {contenidos.length > 5 && (
              <CampoBusqueda
                className="mb-1"
                valor={busqueda}
                onCambiar={setBusqueda}
                etiqueta="Buscar un contenido"
                placeholder="Buscar un contenido…"
                ayuda={`${contenidos.length} contenidos · escribe una palabra o «semana 3»`}
                resultado={busqueda ? `${visibles.length} de ${contenidos.length} contenidos` : ''}
              />
            )}
            {busqueda && visibles.length === 0 && (
              <p className="py-6 text-center text-sm text-slate-500">
                Ningún contenido dice «{busqueda}». Prueba con una palabra sola y sin tildes.
              </p>
            )}
            {visibles.map((c) => (
              <button
                key={c.id}
                type="button"
                onClick={() => {
                  onElegir(c)
                  onClose?.()
                }}
                className={`text-left w-full rounded-xl border-2 p-3 transition-colors hover:bg-surface
                  ${valorId === c.id ? 'border-primary bg-primary/5' : 'border-border bg-card'}`}
              >
                {c.semana_sugerida && (
                  <span className="text-[10px] uppercase tracking-wide text-primary font-semibold">
                    Semana sugerida: {c.semana_sugerida}
                  </span>
                )}
                <h3 className="font-semibold text-sm text-slate-900 mt-0.5">
                  <Resaltado texto={c.titulo} terminos={terminos} />
                </h3>
                {c.descripcion && (
                  <p className="text-xs text-slate-600 mt-1 leading-snug">
                    <Resaltado texto={c.descripcion} terminos={terminos} />
                  </p>
                )}
                {c.eje_articulador && (
                  <p className="text-[11px] text-slate-500 mt-1.5">🧭 {c.eje_articulador}</p>
                )}
              </button>
            ))}
          </div>
        )}
      </div>
    </Modal>
  )
}

import { useContenidos } from '../hooks/useCatalogoSEP.js'
import Modal from './ui/Modal.jsx'

/**
 * Modal para elegir el contenido de UNA semana del PDC.
 * Lista los contenidos del trimestre con su semana sugerida.
 */
export default function SelectorContenido({ open, onClose, contexto, valorId, onElegir }) {
  const { contenidos, loading } = useContenidos(open ? contexto : null)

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
            {contenidos.map((c) => (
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
                <h3 className="font-semibold text-sm text-slate-900 mt-0.5">{c.titulo}</h3>
                {c.descripcion && (
                  <p className="text-xs text-slate-600 mt-1 leading-snug">{c.descripcion}</p>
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

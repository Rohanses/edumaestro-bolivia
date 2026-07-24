import { useId, useState } from 'react'
import { useObjetivos } from '../hooks/useCatalogoSEP.js'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import Badge from './ui/Badge.jsx'

/**
 * Modal para elegir el objetivo de aprendizaje del PDC.
 * Muestra las variantes del catálogo + opción de escribir uno propio.
 */
export default function SelectorObjetivo({ open, onClose, contexto, valor, onElegir }) {
  const objetivos = useObjetivos(open ? contexto : null)
  const idBase = useId()
  const [modoPersonal, setModoPersonal] = useState(false)
  const [texto, setTexto] = useState(valor?.texto ?? '')

  if (!open) return null

  return (
    <Modal open={open} onClose={onClose} title="Objetivo de aprendizaje">
      <div className="max-h-[60vh] overflow-y-auto -mx-1 px-1">
        <p className="text-sm text-slate-600 mb-4">
          Elige una de las variantes del catálogo SEP o escribe el tuyo.
        </p>

        {!modoPersonal && (
          <div className="space-y-3 mb-4">
            {objetivos.map((o) => (
              <button
                key={o.id}
                type="button"
                onClick={() => {
                  onElegir({ id: o.id, texto: o.texto })
                  onClose?.()
                }}
                className={`text-left w-full rounded-xl border-2 p-3 hover:bg-surface transition-colors
                  ${valor?.id === o.id ? 'border-primary bg-primary/5' : 'border-border bg-card'}`}
              >
                <div className="flex flex-wrap items-center gap-1.5 mb-1">
                  <Badge variant="blue">Variante {o.variante}</Badge>
                  {o.ejes?.map((e) => (
                    <Badge key={e} variant="gray" className="text-[10px]">
                      {e}
                    </Badge>
                  ))}
                </div>
                <p className="text-sm text-slate-700">{o.texto}</p>
              </button>
            ))}
            {objetivos.length === 0 && (
              <p className="text-sm text-slate-500 italic text-center py-4">
                No hay objetivos en el catálogo para este contexto todavía.
              </p>
            )}
          </div>
        )}

        {modoPersonal ? (
          <div className="space-y-3">
            <label
              htmlFor={`${idBase}-objetivo`}
              className="block text-sm font-medium text-slate-700"
            >
              Escribe tu propio objetivo de aprendizaje
            </label>
            <textarea
              id={`${idBase}-objetivo`}
              value={texto}
              onChange={(e) => setTexto(e.target.value)}
              rows={5}
              placeholder="Ej: Comprende y aplica..."
              className="w-full rounded-xl border border-border bg-card px-3.5 py-2.5 text-sm
                focus:outline-none focus:ring-2 focus:ring-primary/40 focus:border-primary"
            />
            <div className="flex gap-2">
              <Button variant="secondary" className="flex-1" onClick={() => setModoPersonal(false)}>
                Atrás
              </Button>
              <Button
                className="flex-1"
                disabled={!texto.trim()}
                onClick={() => {
                  onElegir({ id: null, texto: texto.trim() })
                  onClose?.()
                }}
              >
                Usar este
              </Button>
            </div>
          </div>
        ) : (
          <button
            type="button"
            onClick={() => setModoPersonal(true)}
            className="w-full rounded-xl border-2 border-dashed border-accent bg-accent/5 p-3 hover:bg-accent/10 text-sm font-medium text-amber-800"
          >
            ✍️ Escribir el mío
          </button>
        )}
      </div>
    </Modal>
  )
}

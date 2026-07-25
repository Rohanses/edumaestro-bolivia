import { useState } from 'react'
import { useContenidos } from '../hooks/useCatalogoSEP.js'
import Modal from './ui/Modal.jsx'

const MAX_TEMAS = 4

/**
 * Modal para elegir los TEMAS del plan (1 a 4 contenidos pre-sembrados del
 * contexto). Con ellos se autocompleta el plan de forma coherente.
 *
 * Props:
 *  - open, onClose, contexto { nivel, area, grado, trimestre }
 *  - seleccionadosIds: ids ya elegidos (para precargar)
 *  - onConfirmar(temas): devuelve los contenidos elegidos (objetos completos)
 */
export default function SelectorTemas({ open, onClose, contexto, seleccionadosIds = [], onConfirmar }) {
  const { contenidos, loading } = useContenidos(open ? contexto : null)
  const [sel, setSel] = useState(seleccionadosIds)

  // Re-sincroniza la selección al abrir. Patrón oficial de React para "ajustar
  // estado cuando cambia una prop": se hace durante el render comparando con el
  // valor anterior, en vez de en un efecto (evita un render extra y el aviso
  // set-state-in-effect). https://react.dev/learn/you-might-not-need-an-effect
  const [prevOpen, setPrevOpen] = useState(open)
  if (open !== prevOpen) {
    setPrevOpen(open)
    if (open) setSel(seleccionadosIds)
  }

  if (!open) return null

  const toggle = (id) => {
    setSel((prev) => {
      if (prev.includes(id)) return prev.filter((x) => x !== id)
      if (prev.length >= MAX_TEMAS) return prev // tope alcanzado
      return [...prev, id]
    })
  }

  const confirmar = () => {
    const elegidos = contenidos.filter((c) => sel.includes(c.id))
    onConfirmar(elegidos)
    onClose?.()
  }

  return (
    <Modal open={open} onClose={onClose} title="¿Qué tema(s) abordarás? (1 a 4)">
      <div className="flex max-h-[70vh] flex-col">
        <p className="mb-2 text-sm text-slate-600">
          Elige entre 1 y {MAX_TEMAS} temas del catálogo (uno por semana en materias troncales; menos
          en materias de pocas horas). Con ellos armamos el plan repartiendo las semanas según su
          carga de períodos.
        </p>
        <div className="-mx-1 flex-1 overflow-y-auto px-1">
          {loading ? (
            <div className="grid gap-2">
              {[1, 2, 3].map((i) => (
                <div key={i} className="h-20 animate-pulse rounded-xl bg-slate-100" />
              ))}
            </div>
          ) : contenidos.length === 0 ? (
            <p className="py-6 text-center text-sm italic text-slate-500">
              El catálogo todavía no tiene contenidos para este contexto.
            </p>
          ) : (
            <div className="space-y-2">
              {contenidos.map((c) => {
                const activo = sel.includes(c.id)
                const bloqueado = !activo && sel.length >= MAX_TEMAS
                return (
                  <button
                    key={c.id}
                    type="button"
                    onClick={() => toggle(c.id)}
                    disabled={bloqueado}
                    className={`w-full text-left rounded-xl border-2 p-3 transition-colors
                      ${activo ? 'border-primary bg-primary/5' : 'border-border bg-card hover:bg-surface'}
                      ${bloqueado ? 'cursor-not-allowed opacity-50' : ''}`}
                  >
                    <div className="flex items-start gap-2">
                      <span className="mt-0.5" aria-hidden="true">
                        {activo ? '☑' : '☐'}
                      </span>
                      <div className="min-w-0">
                        <h3 className="text-sm font-semibold text-slate-900">{c.titulo}</h3>
                        {c.descripcion && (
                          <p className="mt-1 text-xs leading-snug text-slate-600">{c.descripcion}</p>
                        )}
                        <p className="mt-1.5 flex flex-wrap gap-x-3 text-[11px] text-slate-500">
                          {c.periodos_sugeridos != null && <span>⏱ {c.periodos_sugeridos} períodos</span>}
                          {c.eje_articulador && <span>🧭 {c.eje_articulador}</span>}
                        </p>
                      </div>
                    </div>
                  </button>
                )
              })}
            </div>
          )}
        </div>
        <div className="mt-3 flex items-center justify-between gap-3 border-t border-border pt-3">
          <span className="text-xs text-slate-500">
            {sel.length}/{MAX_TEMAS} elegidos
          </span>
          <button
            type="button"
            onClick={confirmar}
            disabled={sel.length === 0}
            className="rounded-xl bg-primary px-4 py-2 text-sm font-medium text-white hover:bg-primary-dark disabled:opacity-50"
          >
            Usar {sel.length || ''} tema{sel.length === 1 ? '' : 's'}
          </button>
        </div>
      </div>
    </Modal>
  )
}

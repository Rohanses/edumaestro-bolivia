import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import { useToast } from './ui/Toast.jsx'
import { areasDePDC, indicadoresDeArea, tieneCriterios, FORMATOS } from '../lib/evaluacion.js'

/**
 * Modal para generar el instrumento de evaluación de un PDC (rúbrica o lista de
 * cotejo), derivado de sus criterios. Vista previa + descarga .docx.
 *
 * Props: { open, onClose, pdc }  — pdc puede ser una fila guardada o el objeto del editor.
 */
export default function EvaluacionModal({ open, onClose, pdc }) {
  const { toast } = useToast()
  const [formato, setFormato] = useState('rubrica')
  const [descargando, setDescargando] = useState(false)

  if (!pdc) return null
  const areas = areasDePDC(pdc)
  const hay = tieneCriterios(areas)
  const escala = FORMATOS[formato].escala

  const onDescargar = async () => {
    setDescargando(true)
    try {
      const { generarYDescargarEvaluacion } = await import('../lib/docxGenerator.js')
      await generarYDescargarEvaluacion(pdc, { formato })
      toast('⬇️ Descargando la evaluación', 'info')
      onClose?.()
    } finally {
      setDescargando(false)
    }
  }

  return (
    <Modal open={open} onClose={onClose} title="📋 Generar evaluación" size="xl">
      {!hay ? (
        <p className="text-sm text-slate-600">
          Este PDC todavía no tiene criterios de evaluación. Elige las secuencias en el editor (o
          completa los criterios) y vuelve a intentarlo.
        </p>
      ) : (
        <div className="space-y-4">
          {/* Selector de formato */}
          <div>
            <p className="mb-1.5 text-sm font-medium text-slate-700">Formato del instrumento</p>
            <div className="flex flex-wrap gap-2">
              {Object.entries(FORMATOS).map(([key, f]) => (
                <button
                  key={key}
                  type="button"
                  onClick={() => setFormato(key)}
                  className={`rounded-xl border-2 px-4 py-2 text-sm font-medium transition-colors ${
                    formato === key
                      ? 'border-primary bg-primary/5 text-primary'
                      : 'border-border bg-card text-slate-600 hover:border-primary/50'
                  }`}
                >
                  {f.etiqueta}
                </button>
              ))}
            </div>
            <p className="mt-1.5 text-xs text-slate-500">
              Escala: {escala.join(' · ')}. Se deriva de los criterios del PDC, así queda alineada
              con tu planificación.
            </p>
          </div>

          {/* Vista previa */}
          <div className="max-h-[55vh] overflow-y-auto rounded-xl border border-border">
            {areas.map((a, i) => {
              const ind = indicadoresDeArea(a)
              if (ind.length === 0) return null
              return (
                <div key={i}>
                  {areas.length > 1 && (
                    <p className="bg-card/60 px-3 py-1.5 text-sm font-semibold text-slate-700">
                      Área: {a.area}
                    </p>
                  )}
                  <table className="w-full text-[12px]">
                    <thead>
                      <tr className="bg-primary text-white">
                        <th className="px-2 py-1.5 text-left font-medium">Dimensión</th>
                        <th className="px-2 py-1.5 text-left font-medium">Indicador (criterio)</th>
                        {escala.map((e) => (
                          <th key={e} className="px-2 py-1.5 font-medium">
                            {e}
                          </th>
                        ))}
                      </tr>
                    </thead>
                    <tbody>
                      {ind.map((row, j) => (
                        <tr key={j} className="border-t border-border align-top">
                          <td className="px-2 py-1.5 font-semibold text-slate-600">
                            {row.dimension}
                          </td>
                          <td className="px-2 py-1.5 text-slate-700">{row.texto}</td>
                          {escala.map((e) => (
                            <td key={e} className="px-2 py-1.5 text-center text-slate-300">
                              —
                            </td>
                          ))}
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              )
            })}
          </div>
        </div>
      )}

      <div className="mt-4 flex justify-end gap-2 border-t border-border pt-4">
        <Button variant="secondary" onClick={onClose}>
          Cerrar
        </Button>
        {hay && (
          <Button loading={descargando} onClick={onDescargar}>
            ⬇️ Descargar .docx
          </Button>
        )}
      </div>
    </Modal>
  )
}

import { useId, useState } from 'react'
import { useAuth } from '../hooks/useAuth.js'
import { reportarSecuencia, MOTIVOS_REPORTE } from '../lib/valoracionesQueries.js'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import { traducirError } from '../lib/traducirError.js'

/**
 * Botón pequeño que abre un modal para reportar una secuencia.
 * Solo se muestra para secuencias de origen 'comunidad' y si el usuario no es el creador.
 * Cuando una secuencia recibe 3+ reportes, el trigger la oculta automáticamente.
 */
export default function BotonReporte({ secuencia, onReportado }) {
  const { user } = useAuth()
  const idBase = useId()
  const [abierto, setAbierto] = useState(false)
  const [motivo, setMotivo] = useState('inapropiado')
  const [detalle, setDetalle] = useState('')
  const [enviando, setEnviando] = useState(false)
  const [error, setError] = useState('')
  const [reportado, setReportado] = useState(false)

  if (!user || user.id === secuencia.created_by) return null

  const enviar = async () => {
    setError('')
    setEnviando(true)
    try {
      await reportarSecuencia(secuencia.id, motivo, detalle)
      setReportado(true)
      onReportado?.()
      setTimeout(() => {
        setAbierto(false)
        setReportado(false)
        setDetalle('')
      }, 1800)
    } catch (e) {
      setError(traducirError(e))
    } finally {
      setEnviando(false)
    }
  }

  return (
    <>
      <button
        type="button"
        onClick={() => setAbierto(true)}
        className="inline-flex items-center gap-1 rounded-lg px-2 py-1 text-[11px] font-medium text-slate-500 hover:bg-danger/10 hover:text-danger"
        title="Reportar secuencia"
      >
        🚩 Reportar
      </button>

      <Modal open={abierto} onClose={() => setAbierto(false)} title="Reportar secuencia">
        {reportado ? (
          <div className="text-center py-6">
            <div className="text-4xl mb-2">✅</div>
            <p className="text-sm font-medium text-slate-800">Gracias por tu reporte</p>
            <p className="text-xs text-slate-500 mt-1">
              Si esta secuencia recibe 3 reportes, se ocultará automáticamente para revisión.
            </p>
          </div>
        ) : (
          <div className="space-y-3">
            <p className="text-sm text-slate-600">
              Estás reportando: <strong>{secuencia.titulo}</strong>
            </p>

            <div>
              {/* Título del grupo de opciones: cada radio ya tiene su propio
                  <label>, así que aquí corresponde un radiogroup, no un label. */}
              <span
                id={`${idBase}-motivo`}
                className="block text-sm font-medium text-slate-700 mb-1.5"
              >
                ¿Cuál es el motivo?
              </span>
              <div
                role="radiogroup"
                aria-labelledby={`${idBase}-motivo`}
                className="space-y-1.5"
              >
                {Object.entries(MOTIVOS_REPORTE).map(([key, label]) => (
                  <label
                    key={key}
                    className={`flex items-start gap-2 rounded-xl border-2 p-2.5 cursor-pointer transition-colors
                      ${motivo === key ? 'border-danger bg-danger/5' : 'border-border bg-card hover:border-danger/40'}`}
                  >
                    <input
                      type="radio"
                      name="motivo"
                      checked={motivo === key}
                      onChange={() => setMotivo(key)}
                      className="mt-0.5"
                    />
                    <span className="text-sm text-slate-700">{label}</span>
                  </label>
                ))}
              </div>
            </div>

            <div>
              <label
                htmlFor={`${idBase}-detalle`}
                className="block text-sm font-medium text-slate-700 mb-1.5"
              >
                Detalle (opcional)
              </label>
              <textarea
                id={`${idBase}-detalle`}
                value={detalle}
                onChange={(e) => setDetalle(e.target.value)}
                rows={3}
                placeholder="Cuéntanos más sobre el problema..."
                className="w-full rounded-xl border border-border bg-card px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-danger/30"
              />
            </div>

            {error && <p className="text-sm text-danger">{error}</p>}

            <div className="flex gap-2 pt-2 border-t border-border">
              <Button variant="secondary" className="flex-1" onClick={() => setAbierto(false)}>
                Cancelar
              </Button>
              <Button variant="danger" className="flex-1" loading={enviando} onClick={enviar}>
                Enviar reporte
              </Button>
            </div>
          </div>
        )}
      </Modal>
    </>
  )
}

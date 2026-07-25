import { useId, useState } from 'react'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import { useAuth } from '../hooks/useAuth.js'
import { useToast } from './ui/Toast.jsx'
import { enviarSugerencia, TIPOS_SUGERENCIA } from '../lib/sugerenciasQueries.js'

// Buzón de sugerencias/opiniones. Se puede abrir logueado o no; el correo solo se
// pide a quien no tiene sesión (para poder responderle).
export default function SugerenciaModal({ open, onClose }) {
  const { user } = useAuth()
  const { toast } = useToast()
  const idBase = useId()
  const [tipo, setTipo] = useState('sugerencia')
  const [mensaje, setMensaje] = useState('')
  const [email, setEmail] = useState('')
  const [enviando, setEnviando] = useState(false)
  const [error, setError] = useState('')

  const cerrar = () => {
    if (enviando) return
    setError('')
    onClose?.()
  }

  const onSubmit = async (e) => {
    e.preventDefault()
    setError('')
    setEnviando(true)
    try {
      await enviarSugerencia({ tipo, mensaje, email })
      toast('¡Gracias! Recibimos tu mensaje.', 'success')
      setMensaje('')
      setEmail('')
      setTipo('sugerencia')
      onClose?.()
    } catch (err) {
      setError(err.message)
    } finally {
      setEnviando(false)
    }
  }

  return (
    <Modal open={open} onClose={cerrar} title="Sugerencias y opiniones" size="md">
      <form onSubmit={onSubmit} className="space-y-3">
        <p className="text-sm text-slate-600">
          Tu opinión mejora PDCFast. Cuéntanos qué te gustaría, qué falla o qué contenido
          corregir. Lo leemos todo.
        </p>

        <div>
          <label htmlFor={`${idBase}-tipo`} className="mb-1 block text-sm font-medium text-slate-700">
            Tipo de mensaje
          </label>
          <select
            id={`${idBase}-tipo`}
            value={tipo}
            onChange={(e) => setTipo(e.target.value)}
            className="w-full rounded-xl border border-border bg-card px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-primary/40"
          >
            {Object.entries(TIPOS_SUGERENCIA).map(([k, v]) => (
              <option key={k} value={k}>
                {v}
              </option>
            ))}
          </select>
        </div>

        <div>
          <label
            htmlFor={`${idBase}-mensaje`}
            className="mb-1 block text-sm font-medium text-slate-700"
          >
            Tu mensaje
          </label>
          <textarea
            id={`${idBase}-mensaje`}
            value={mensaje}
            onChange={(e) => setMensaje(e.target.value)}
            rows={4}
            placeholder="Escribe aquí tu sugerencia, idea o el problema que encontraste…"
            className="w-full resize-y rounded-xl border border-border bg-card px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-primary/40"
          />
        </div>

        {!user && (
          <div>
            <label
              htmlFor={`${idBase}-email`}
              className="mb-1 block text-sm font-medium text-slate-700"
            >
              Tu correo (opcional, para responderte)
            </label>
            <input
              id={`${idBase}-email`}
              type="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="docente@ejemplo.com"
              className="w-full rounded-xl border border-border bg-card px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-primary/40"
            />
          </div>
        )}

        {error && <p className="text-sm text-danger">{error}</p>}

        <div className="flex justify-end gap-2 pt-1">
          <Button type="button" variant="secondary" onClick={cerrar} disabled={enviando}>
            Cancelar
          </Button>
          <Button type="submit" loading={enviando}>
            Enviar
          </Button>
        </div>
      </form>
    </Modal>
  )
}

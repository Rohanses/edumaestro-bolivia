import { useId, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import { useAuth } from '../hooks/useAuth.js'
import { useToast } from './ui/Toast.jsx'
import { enviarSugerencia, TIPOS_SUGERENCIA } from '../lib/sugerenciasQueries.js'
import { contextoDeReporte, resumenContexto } from '../lib/contextoReporte.js'
import { track } from '../lib/analytics.js'
import { traducirError } from '../lib/traducirError.js'

const CAMPO =
  'w-full rounded-xl border border-border bg-card px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-primary/40'

/**
 * El formulario del centro de ayuda.
 *
 * `tipoInicial` y `contexto` permiten abrirlo YA APUNTANDO al problema desde el
 * sitio donde ocurrió —«no se pudo descargar», con el nivel y el área dentro—.
 * Es la diferencia entre un reporte que se puede resolver y un «no me
 * funciona»: hasta ahora el único acceso estaba en el pie de página, y en un
 * año llegó UN mensaje.
 */
export default function SugerenciaModal({ open, onClose, tipoInicial, contexto }) {
  const { user, profile } = useAuth()
  const { toast } = useToast()
  const navigate = useNavigate()
  const idBase = useId()
  const [tipo, setTipo] = useState(tipoInicial ?? 'problema')
  const [mensaje, setMensaje] = useState('')
  const [email, setEmail] = useState('')
  const [telefono, setTelefono] = useState(profile?.telefono ?? '')
  const [enviando, setEnviando] = useState(false)
  const [error, setError] = useState('')

  const detalle = resumenContexto(contexto)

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
      await enviarSugerencia({
        tipo,
        mensaje,
        email,
        telefono,
        // Lo que la app sabe y el maestro no tiene por qué escribir.
        contexto: contextoDeReporte(contexto ?? {}),
      })
      track('reporte_enviado', { tipo, con_contexto: !!contexto })
      toast(
        user
          ? '¡Gracias! Te responderemos aquí mismo, en Ayuda.'
          : '¡Gracias! Recibimos tu mensaje.',
        'success',
      )
      setMensaje('')
      setEmail('')
      onClose?.()
      // A quien tiene cuenta se le enseña dónde va a llegar la respuesta: si no,
      // no vuelve a mirar y la conversación se queda a medias.
      if (user) navigate('/ayuda')
    } catch (err) {
      setError(traducirError(err))
    } finally {
      setEnviando(false)
    }
  }

  return (
    <Modal open={open} onClose={cerrar} title="Centro de ayuda" size="md">
      <form onSubmit={onSubmit} className="space-y-3 pb-2">
        <p className="text-sm text-slate-600">
          Cuéntanos qué falla, qué contenido hay que corregir o qué te gustaría.{' '}
          {user ? 'Te respondemos en esta misma pantalla.' : 'Lo leemos todo.'}
        </p>

        <div>
          <label
            htmlFor={`${idBase}-tipo`}
            className="mb-1 block text-sm font-medium text-slate-700"
          >
            ¿De qué se trata?
          </label>
          <select
            id={`${idBase}-tipo`}
            value={tipo}
            onChange={(e) => setTipo(e.target.value)}
            className={CAMPO}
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
            placeholder="Ej.: al descargar mi plan de Parvularia dice que se descarga pero no aparece el archivo."
            className={`${CAMPO} resize-y`}
          />
        </div>

        {/* Lo que ya sabemos, a la vista: el maestro entiende que no tiene que
            explicar dónde estaba, y ve exactamente qué se envía con su mensaje. */}
        {detalle && (
          <p className="rounded-xl bg-surface p-2.5 text-xs text-slate-500">
            Se enviará junto a tu mensaje: <span className="text-slate-600">{detalle}</span>
          </p>
        )}

        {user ? (
          <div>
            <label
              htmlFor={`${idBase}-tel`}
              className="mb-1 block text-sm font-medium text-slate-700"
            >
              WhatsApp (opcional)
            </label>
            <input
              id={`${idBase}-tel`}
              type="tel"
              inputMode="tel"
              value={telefono}
              onChange={(e) => setTelefono(e.target.value)}
              placeholder="Ej.: 71234567"
              className={CAMPO}
            />
            <p className="mt-1 text-xs text-slate-500">
              Si lo dejas, podemos escribirte por WhatsApp además de responderte aquí.
            </p>
          </div>
        ) : (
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
              className={CAMPO}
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

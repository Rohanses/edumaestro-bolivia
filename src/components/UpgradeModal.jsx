import { useNavigate } from 'react-router-dom'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'

export default function UpgradeModal({ open, onClose }) {
  const navigate = useNavigate()

  return (
    <Modal open={open} onClose={onClose} title="Alcanzaste tu límite mensual">
      <p className="text-sm text-slate-600 mb-4">
        Ya usaste tus <strong>3 PDCs gratuitos</strong> de este mes. Pasa al plan Pro y genera PDCs
        sin límite.
      </p>

      <div className="rounded-xl border-2 border-accent bg-accent/10 p-4 mb-4">
        <div className="flex items-baseline gap-1.5 mb-2">
          <span className="text-2xl font-semibold text-slate-900">Bs. 39</span>
          <span className="text-sm text-slate-500">/mes</span>
        </div>
        <ul className="space-y-1.5 text-sm text-slate-700">
          {[
            'PDCs ilimitados',
            'Clonar y reutilizar plantillas',
            'Dictado por voz',
            'Vista previa antes de descargar',
            'Compartir por WhatsApp',
          ].map((b) => (
            <li key={b} className="flex items-center gap-2">
              <svg
                className="h-4 w-4 text-success shrink-0"
                fill="none"
                viewBox="0 0 24 24"
                stroke="currentColor"
                strokeWidth={2.5}
              >
                <path strokeLinecap="round" strokeLinejoin="round" d="m4.5 12.75 6 6 9-13.5" />
              </svg>
              {b}
            </li>
          ))}
        </ul>
      </div>

      <div className="flex gap-2">
        <Button variant="secondary" className="flex-1" onClick={onClose}>
          Más tarde
        </Button>
        <Button
          className="flex-1"
          onClick={() => {
            onClose?.()
            navigate('/perfil')
          }}
        >
          Ver cómo pagar
        </Button>
      </div>
    </Modal>
  )
}

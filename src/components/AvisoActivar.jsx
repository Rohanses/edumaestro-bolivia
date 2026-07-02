import { Link } from 'react-router-dom'
import Card from './ui/Card.jsx'
import { hrefContactoAdmin } from '../constants/legal.js'

/**
 * Aviso de "cuenta no activada". La activación es por suscripción: el docente
 * paga con QR en /suscripcion (o coordina por WhatsApp) y el admin la aprueba.
 * variant: 'pantalla' (bloque grande, reemplaza el editor) | 'banner' (compacto).
 */
export default function AvisoActivar({ variant = 'pantalla' }) {
  if (variant === 'banner') {
    return (
      <div className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-amber-200 bg-amber-50 px-3.5 py-2.5 text-sm text-amber-800">
        <span>
          Tu cuenta aún no está activada. Suscríbete pagando con QR para generar tus PDC.
        </span>
        <Link to="/suscripcion" className="shrink-0 font-semibold text-primary hover:underline">
          Ver beneficios y pagar →
        </Link>
      </div>
    )
  }

  return (
    <Card className="p-6 text-center space-y-4">
      <p className="text-4xl" aria-hidden="true">
        🔒
      </p>
      <h2 className="text-lg font-semibold text-slate-800">Tu cuenta aún no está activada</h2>
      <p className="text-sm text-slate-600">
        Suscríbete para generar Planes de Desarrollo Curricular sin límite: paga con QR desde tu
        app bancaria y sube tu comprobante. Activamos tu cuenta apenas verifiquemos el pago.
      </p>
      <div className="flex flex-col items-center gap-2 pt-1">
        <Link
          to="/suscripcion"
          className="btn-grad inline-flex items-center justify-center gap-2 rounded-xl px-6 py-3 text-base font-medium text-white"
        >
          Ver beneficios y pagar con QR
        </Link>
        <a
          href={hrefContactoAdmin()}
          target="_blank"
          rel="noopener noreferrer"
          className="text-sm font-medium text-primary hover:underline"
        >
          o escríbenos por WhatsApp
        </a>
      </div>
    </Card>
  )
}

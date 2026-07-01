import Card from './ui/Card.jsx'
import { hrefContactoAdmin } from '../constants/legal.js'

/**
 * Aviso de "cuenta no activada". El acceso a generar PDC lo habilita el
 * administrador; este bloque explica cómo pedir la activación.
 * variant: 'pantalla' (bloque grande, reemplaza el editor) | 'banner' (compacto).
 */
export default function AvisoActivar({ variant = 'pantalla' }) {
  const href = hrefContactoAdmin()

  if (variant === 'banner') {
    return (
      <div className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-amber-200 bg-amber-50 px-3.5 py-2.5 text-sm text-amber-800">
        <span>
          Tu cuenta aún no está activada. Para generar PDC, pide su activación al administrador.
        </span>
        <a
          href={href}
          target="_blank"
          rel="noopener noreferrer"
          className="shrink-0 font-semibold text-primary hover:underline"
        >
          Activar mi cuenta →
        </a>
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
        El acceso para generar Planes de Desarrollo Curricular lo habilita el administrador. Escríbenos
        para activar tu cuenta y empezar a usar EduMaestro.
      </p>
      <div className="pt-1">
        <a
          href={href}
          target="_blank"
          rel="noopener noreferrer"
          className="btn-grad inline-flex items-center justify-center gap-2 rounded-xl px-6 py-3 text-base font-medium text-white"
        >
          Solicitar activación
        </a>
      </div>
    </Card>
  )
}

import { useState } from 'react'
import { Link } from 'react-router-dom'
import { creditosDe } from '../lib/planes.js'
import { avisoFinIlimitado, claveDescartado, fechaCorta } from '../lib/avisoFinIlimitado.js'

/**
 * «Tu acceso ilimitado termina / terminó» en Inicio (lib/avisoFinIlimitado.js).
 * Dice la fecha, qué cambia (cada PDC nuevo usa créditos; volver a bajar uno
 * que ya tiene sigue gratis) y cuántos créditos le esperan, que estuvieron
 * congelados mientras duró. Se cierra con la ✕ y no vuelve en esa fase.
 */
export default function AvisoFinIlimitado({ profile }) {
  // La hora, una vez al montar: llamarla en cada render no es puro.
  const [ahora] = useState(() => Date.now())
  const aviso = avisoFinIlimitado(profile, ahora)
  const [cerrado, setCerrado] = useState(() => {
    if (!aviso) return true
    try {
      return localStorage.getItem(claveDescartado(aviso)) === '1'
    } catch {
      return false
    }
  })
  if (!aviso || cerrado) return null

  const cerrar = () => {
    try {
      localStorage.setItem(claveDescartado(aviso), '1')
    } catch {
      /* si no se puede recordar, al menos se oculta ahora */
    }
    setCerrado(true)
  }
  const creditos = creditosDe(profile)
  const cuando =
    aviso.dias === 0 ? 'hoy' : aviso.dias === 1 ? 'mañana' : `el ${fechaCorta(aviso.vence)}`

  return (
    <div className="rounded-xl border border-primary/30 bg-primary/5 px-4 py-3" role="status">
      <div className="flex items-start justify-between gap-3">
        <div className="min-w-0 text-sm text-slate-700">
          <p className="font-semibold text-slate-800">
            {aviso.fase === 'antes'
              ? `⏳ Tu acceso ilimitado termina ${cuando}`
              : `Tu acceso ilimitado terminó el ${fechaCorta(aviso.vence)}`}
          </p>
          <p className="mt-0.5 text-slate-600">
            {aviso.fase === 'antes'
              ? 'Después, cada PDC nuevo usa créditos. '
              : 'Ahora cada PDC nuevo usa créditos. '}
            Volver a bajar un PDC que ya tienes sigue gratis. Tus créditos te esperan enteros:{' '}
            <strong>⚡ {creditos}</strong>.{' '}
            <Link to="/suscripcion" className="font-medium text-primary hover:underline">
              {creditos > 0 ? 'Ver mis créditos' : 'Ver cómo recargar'}
            </Link>
          </p>
        </div>
        <button
          type="button"
          onClick={cerrar}
          aria-label="Entendido, no mostrar de nuevo"
          className="shrink-0 rounded-lg p-1 text-slate-400 hover:bg-slate-100 hover:text-slate-600"
        >
          <svg
            className="h-4 w-4"
            fill="none"
            viewBox="0 0 24 24"
            stroke="currentColor"
            strokeWidth={2}
          >
            <path strokeLinecap="round" strokeLinejoin="round" d="M6 18 18 6M6 6l12 12" />
          </svg>
        </button>
      </div>
    </div>
  )
}

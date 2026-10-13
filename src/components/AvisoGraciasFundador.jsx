import { useState } from 'react'
import { Link } from 'react-router-dom'
import { creditosDe } from '../lib/planes.js'

const STORAGE_KEY = 'edumaestro:gracias-fundador-visto'

/**
 * Para las maestras y maestros que tuvieron acceso ilimitado en los primeros
 * meses. Ese acceso convivía con los créditos y los apagaba: mientras estaba
 * vigente no se les descontaba nada y su saldo quedaba congelado.
 *
 * Al unificar el cobro en créditos había que contárselo, y contarlo por lo que
 * fue: un agradecimiento por confiar primero, no un recorte. Nadie pierde nada
 * —los créditos que compraron siguen enteros— pero de aquí en adelante se
 * gastan como los de todos.
 *
 * Se marca en la base con `users.gracias_fundador_at`; se descarta a mano y no
 * vuelve. Retirar el componente cuando ya no quede nadie por avisar.
 */
export default function AvisoGraciasFundador({ profile }) {
  // La hora, una vez al montar: llamarla en cada render no es puro.
  const [ahora] = useState(() => Date.now())
  const [visible, setVisible] = useState(() => {
    try {
      return localStorage.getItem(STORAGE_KEY) !== '1'
    } catch {
      // Modo privado o almacenamiento bloqueado: mejor mostrarlo que romper.
      return true
    }
  })

  // Treinta días y se retira solo (revisión del 05-10-2026): se guardaba como
  // visto en ESTE equipo, así que volvía en cada celular nuevo, para siempre.
  const vigente =
    ahora - new Date(profile?.gracias_fundador_at ?? 0).getTime() < 30 * 24 * 3600 * 1000
  if (!profile?.gracias_fundador_at || !vigente || !visible) return null

  const descartar = () => {
    try {
      localStorage.setItem(STORAGE_KEY, '1')
    } catch {
      /* si no se puede recordar, al menos se oculta en esta sesión */
    }
    setVisible(false)
  }

  return (
    <div className="rounded-xl border border-primary/30 bg-primary/5 px-4 py-3">
      <div className="flex items-start justify-between gap-3">
        <div className="min-w-0 text-sm text-slate-700">
          <p className="font-semibold text-slate-800">
            Gracias por ser de los primeros en confiar 🙌
          </p>
          <p className="mt-0.5 text-slate-600">
            Estas semanas tuviste acceso ilimitado, de nuestra parte, por haber apostado por PDCFast
            cuando recién empezaba. Desde ahora la app funciona con créditos para todo el mundo, y
            los tuyos te esperan enteros: <strong>⚡ {creditosDe(profile)} créditos</strong> — no
            gastaste ninguno.{' '}
            <Link to="/suscripcion" className="font-medium text-primary hover:underline">
              Ver cómo recargar
            </Link>
          </p>
        </div>
        <button
          type="button"
          onClick={descartar}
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

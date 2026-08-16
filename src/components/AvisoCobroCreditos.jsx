import { useState } from 'react'
import { Link } from 'react-router-dom'

const STORAGE_KEY = 'edumaestro:aviso-cobro-materias-visto'

/**
 * Aviso único del cambio de cobro (2026-08-16): de 1 crédito por PDC a un
 * costo proporcional a las materias.
 *
 * Va en el Dashboard porque a Suscripción sólo entra quien ya va a recargar, y
 * un cambio de precio que el usuario descubre al momento de pagar quema
 * confianza. Se descarta a mano y no vuelve.
 *
 * Retirar el componente pasada la gestión: para entonces nadie recuerda el
 * esquema anterior y el aviso ya es ruido.
 */
export default function AvisoCobroCreditos() {
  const [visible, setVisible] = useState(() => {
    try {
      return localStorage.getItem(STORAGE_KEY) !== '1'
    } catch {
      // Modo privado o almacenamiento bloqueado: mejor mostrarlo que romper.
      return true
    }
  })

  if (!visible) return null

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
          <p className="font-semibold text-slate-800">Cambió cómo se cobran los créditos</p>
          <p className="mt-0.5 text-slate-600">
            Ahora un PDC cuesta según cuántas materias lleve: <strong>1 materia = 1 crédito</strong>,
            y <strong>4 como máximo</strong> por completo que sea. Te sumamos{' '}
            <strong>3 créditos de regalo</strong> por el cambio.{' '}
            <Link to="/suscripcion" className="font-medium text-primary hover:underline">
              Ver el detalle
            </Link>
          </p>
        </div>
        <button
          type="button"
          onClick={descartar}
          aria-label="Descartar aviso"
          className="shrink-0 rounded-lg px-2 py-1 text-slate-400 hover:bg-card hover:text-slate-600"
        >
          ✕
        </button>
      </div>
    </div>
  )
}

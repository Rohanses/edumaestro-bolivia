import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { llevaMembrete, obtenerIdentidad } from '../lib/identidadInstitucional.js'

/**
 * Debajo de «Descargar mi PDC»: si el maestro ya configuró su membrete, la
 * casilla para quitarlo SÓLO de este PDC (lo guardado no cambia); si no, el
 * camino corto al Perfil para agregar el escudo de su colegio.
 */
export default function MembreteDelPDC({ sinMembrete, onCambiar }) {
  const [estado, setEstado] = useState('cargando')

  useEffect(() => {
    let vivo = true
    obtenerIdentidad()
      .then((i) => vivo && setEstado(llevaMembrete(i) ? (i?.imagenes?.ue ? 'con' : 'bolivia') : 'sin'))
      .catch(() => vivo && setEstado('sin'))
    return () => {
      vivo = false
    }
  }, [])

  if (estado === 'cargando') return null
  if (estado === 'sin')
    return (
      <Link
        to="/perfil#identidad"
        className="block px-1 text-center text-xs font-medium text-primary hover:underline"
      >
        🏫 Agrega el escudo de tu colegio a tus PDC
      </Link>
    )
  const casilla = (
    <label className="flex cursor-pointer items-center justify-center gap-2 px-1 text-xs text-slate-600">
      <input
        type="checkbox"
        checked={!sinMembrete}
        onChange={(e) => onCambiar(!e.target.checked)}
        className="h-4 w-4 accent-[var(--color-primary)]"
      />
      Con membrete y marca de agua
    </label>
  )
  // Con sólo el escudo de Bolivia (viene incluido), el camino a subir el del colegio sigue a mano.
  if (estado === 'bolivia')
    return (
      <div className="space-y-1">
        {casilla}
        <Link
          to="/perfil#identidad"
          className="block px-1 text-center text-xs font-medium text-primary hover:underline"
        >
          🏫 Agrega el escudo de tu colegio
        </Link>
      </div>
    )
  return casilla
}

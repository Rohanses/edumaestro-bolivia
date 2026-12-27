import { Link } from 'react-router-dom'
import { useAuth } from '../../hooks/useAuth.js'
import { paisesDisponibles } from '../../lib/peru/pais.js'

/**
 * «¿Para qué país es el documento?» Con Perú cerrado al público, un maestro
 * sólo tendría Bolivia: entonces no se muestra nada y su pantalla queda igual.
 */
export default function ElegirPais({ actual = 'bolivia' }) {
  const { profile } = useAuth()
  const paises = paisesDisponibles(profile)
  if (paises.length < 2) return null
  return (
    <nav
      aria-label="País del documento"
      className="grid grid-cols-2 gap-1 rounded-xl bg-surface p-1"
    >
      {paises.map((p) => (
        <Link
          key={p.id}
          to={p.ruta}
          aria-current={p.id === actual ? 'page' : undefined}
          className={`rounded-lg px-3 py-2 text-center text-sm font-medium transition-colors ${
            p.id === actual
              ? 'bg-card text-primary shadow-sm'
              : 'text-slate-500 hover:text-slate-700'
          }`}
        >
          <span aria-hidden="true">{p.bandera}</span> {p.nombre}
          <span className="block text-xs font-normal text-slate-500">{p.documento}</span>
        </Link>
      ))}
    </nav>
  )
}

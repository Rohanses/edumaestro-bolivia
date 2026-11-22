import { Link, useNavigate } from 'react-router-dom'
import { BOTON_PENDIENTE, MAX_PENDIENTES_INICIO } from '../../lib/pendientesInicio.js'

const ICONO = { calendario: '📅', pdc: '📝', lista: '✍️', tareas: '📷', confirmar: '✅' }

/**
 * Lo que el maestro dejó pendiente en el Cuaderno, a lo más tres a la vez
 * (dueño, 21-11-2026: «con demasiadas opciones se atrofian»). Cada uno con UN
 * botón que abre el Cuaderno justo donde se resuelve (`state.aviso`).
 */
export default function PendientesInicio({ pendientes = [] }) {
  const navigate = useNavigate()
  if (!pendientes.length) return null
  const visibles = pendientes.slice(0, MAX_PENDIENTES_INICIO)
  return (
    <section className="rounded-3xl border border-border bg-card p-5 shadow-sm">
      <div className="flex items-center justify-between gap-2">
        <h2 className="text-lg font-extrabold text-slate-900">Pendientes</h2>
        <span className="rounded-full bg-muted px-2.5 py-0.5 text-sm font-bold text-slate-600">{pendientes.length}</span>
      </div>
      <ul className="mt-2 divide-y divide-border">
        {visibles.map((p, i) => (
          <li key={`${p.tipo}-${p.cursoId ?? ''}-${i}`} className="flex items-center gap-3 py-2.5">
            <span className="shrink-0 text-xl" aria-hidden="true">
              {ICONO[p.tipo] ?? '•'}
            </span>
            <p className="min-w-0 flex-1 text-sm text-slate-700">{p.texto}</p>
            <button
              type="button"
              onClick={() => navigate('/cuaderno', { state: { aviso: p } })}
              className="shrink-0 rounded-xl border border-primary/40 px-3 py-1.5 text-sm font-bold text-primary hover:bg-primary/5"
            >
              {BOTON_PENDIENTE[p.tipo] ?? 'Ver'} ›
            </button>
          </li>
        ))}
      </ul>
      {pendientes.length > visibles.length && (
        <Link to="/cuaderno" className="mt-1 block text-center text-sm font-semibold text-primary underline underline-offset-2">
          Ver los {pendientes.length} en el Cuaderno
        </Link>
      )}
    </section>
  )
}

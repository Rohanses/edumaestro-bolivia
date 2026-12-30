import { Link, useNavigate } from 'react-router-dom'
import { semanaDelResumen } from '../../lib/pendientesInicio.js'

/**
 * El horario de la semana (días × clases), con el que el Cuaderno guarda en
 * este equipo (lib/resumenHoy.js): no hay tabla aparte en la base. Lo usan
 * «Ver semana» de la línea de hoy y el botón «Mi horario» del Inicio.
 * Tocar una clase abre «Pasar lista» de ese curso.
 */
export default function HorarioSemana({ resumen, ahora }) {
  const navigate = useNavigate()
  const pasarLista = (cursoId) => navigate('/cuaderno', { state: { pasarLista: cursoId } })
  const dias = semanaDelResumen(resumen)
  const hoyDia = ahora.getDay()
  return (
    <>
      {dias.length ? (
        <div
          className="mt-3 grid gap-1.5"
          style={{ gridTemplateColumns: `repeat(${dias.length}, minmax(0, 1fr))` }}
        >
          {dias.map((d) => (
            <div key={d.dia} className="flex min-w-0 flex-col gap-1.5">
              <p
                className={`text-center text-xs font-bold ${d.dia === hoyDia ? 'text-success' : 'text-slate-500'}`}
              >
                {d.nombre}
                {d.dia === hoyDia ? ' · hoy' : ''}
              </p>
              {d.clases.map((c, i) => (
                <button
                  key={`${c.cursoId}-${i}`}
                  type="button"
                  onClick={() => pasarLista(c.cursoId)}
                  className={`rounded-xl border px-1 py-1.5 text-center leading-tight transition-colors active:scale-95 ${
                    d.dia === hoyDia
                      ? 'border-success/40 bg-success/10 hover:bg-success/15'
                      : 'border-border bg-muted/40 hover:bg-muted'
                  }`}
                >
                  {c.inicio ? (
                    <span className="block text-[11px] text-slate-500">{c.inicio}</span>
                  ) : null}
                  <span className="block truncate text-sm font-bold text-slate-800">{c.label}</span>
                </button>
              ))}
            </div>
          ))}
        </div>
      ) : (
        <p className="mt-3 text-sm text-slate-600">Todavía no pusiste en qué días das clase.</p>
      )}
      <p className="mt-3 text-sm text-slate-500">
        Toca un curso para pasar lista ·{' '}
        <Link to="/cuaderno" className="font-semibold text-primary underline underline-offset-2">
          cambiar horario
        </Link>
      </p>
    </>
  )
}

import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { nombreDia } from '../../lib/horarioCuaderno.js'
import { esperaEnPalabras, semanaDelResumen } from '../../lib/pendientesInicio.js'

/**
 * El día del maestro en Inicio (dueño, 21-11-2026: «que se note el horario del
 * maestro y cuándo necesita pasar lista»). Una línea de tiempo: lo que ya pasó
 * con su lista, la clase de AHORA con UN botón grande, y lo que viene con
 * cuánto falta. «Ver semana» muestra el horario completo en el mismo lugar.
 *
 * Todo sale del resumen que el Cuaderno deja en este equipo (lib/resumenHoy.js):
 * sin nombres de estudiantes, sólo cursos, horas y cuántos tienen lista hoy.
 */
export default function TarjetaHoy({ hoy, resumen, ahora }) {
  const navigate = useNavigate()
  const [semana, setSemana] = useState(false)
  const minutos = ahora.getHours() * 60 + ahora.getMinutes()
  const pasarLista = (cursoId) => navigate('/cuaderno', { state: { pasarLista: cursoId } })
  const items = hoy?.items ?? []
  const listaCompleta = (c) => Boolean(c.total) && c.lista >= c.total
  // La que se resalta: la de ahora; si no hay, la siguiente; si ya pasaron
  // todas, la primera que quedó sin lista.
  const destacada =
    items.find((x) => x.estado === 'en-curso') ??
    items.find((x) => x.estado === 'siguiente' || x.estado === 'sin-hora') ??
    items.find((x) => !listaCompleta(x.curso)) ??
    null

  if (semana) {
    const dias = semanaDelResumen(resumen)
    const hoyDia = ahora.getDay()
    return (
      <section className="rounded-3xl border border-border bg-card p-5 shadow-sm">
        <div className="flex items-center justify-between gap-2">
          <h2 className="text-lg font-extrabold text-slate-900">Mi horario de la semana</h2>
          <button type="button" onClick={() => setSemana(false)} className="text-sm font-semibold text-primary">
            ‹ Hoy
          </button>
        </div>
        {dias.length ? (
          <div className="mt-3 grid gap-1.5" style={{ gridTemplateColumns: `repeat(${dias.length}, minmax(0, 1fr))` }}>
            {dias.map((d) => (
              <div key={d.dia} className="flex min-w-0 flex-col gap-1.5">
                <p className={`text-center text-xs font-bold ${d.dia === hoyDia ? 'text-success' : 'text-slate-500'}`}>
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
                    {c.inicio ? <span className="block text-[11px] text-slate-500">{c.inicio}</span> : null}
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
      </section>
    )
  }

  return (
    <section className="rounded-3xl border border-border bg-card p-5 shadow-sm">
      <div className="flex items-center justify-between gap-2">
        <h2 className="text-lg font-extrabold text-slate-900">
          Hoy, {nombreDia(ahora.getDay()).toLowerCase()} {ahora.getDate()}
        </h2>
        <button type="button" onClick={() => setSemana(true)} className="text-sm font-semibold text-primary">
          Ver semana ›
        </button>
      </div>
      <ol className="mt-3">
        {items.map((x, i) => {
          const c = x.curso
          const lista = listaCompleta(c)
          const esAhora = x.estado === 'en-curso'
          const grande = x === destacada && !lista
          const espera = esperaEnPalabras(x.estado, x.bloque, minutos)
          const ultimo = i === items.length - 1
          return (
            <li key={c.id} className="flex gap-3">
              <div className="w-12 shrink-0 pt-3 text-right text-sm font-semibold text-slate-500">
                {x.bloque?.inicio ?? ''}
              </div>
              <div className="flex w-4 shrink-0 flex-col items-center">
                <span
                  className={`mt-3.5 h-3.5 w-3.5 rounded-full ${
                    lista ? 'bg-success' : esAhora ? 'bg-success ring-4 ring-success/25' : 'bg-slate-300'
                  }`}
                />
                {!ultimo && <span className="w-0.5 flex-1 bg-slate-200" />}
              </div>
              <div
                className={`mb-2.5 min-w-0 flex-1 rounded-2xl border p-3 ${
                  grande ? 'border-2 border-success bg-success/5' : 'border-border bg-muted/30'
                }`}
              >
                <div className="flex items-center justify-between gap-2">
                  <p className="truncate text-base font-bold text-slate-900">{c.label}</p>
                  {lista ? (
                    <span className="text-lg font-bold text-success" aria-label="Lista pasada">
                      ✓
                    </span>
                  ) : esAhora ? (
                    <span className="rounded-full bg-success px-2 py-0.5 text-[11px] font-bold text-white">AHORA</span>
                  ) : null}
                </div>
                <p className="text-sm text-slate-600">
                  {lista
                    ? `Lista pasada · ${c.lista} de ${c.total}`
                    : x.estado === 'terminada'
                      ? 'Ya terminó · falta la lista'
                      : espera || 'Hoy tienes clase'}
                </p>
                {!lista &&
                  (grande ? (
                    <button
                      type="button"
                      onClick={() => pasarLista(c.id)}
                      className="mt-2.5 block w-full rounded-2xl bg-success px-4 py-3 text-center text-base font-bold text-white transition-colors hover:bg-success/90 active:scale-[0.98]"
                    >
                      ✓ Pasar lista de {c.label}
                    </button>
                  ) : x.estado === 'terminada' ? (
                    <button
                      type="button"
                      onClick={() => pasarLista(c.id)}
                      className="mt-1.5 text-sm font-semibold text-success underline underline-offset-2"
                    >
                      Pasar lista ahora
                    </button>
                  ) : null)}
              </div>
            </li>
          )
        })}
      </ol>
    </section>
  )
}

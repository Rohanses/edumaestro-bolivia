import { useEffect, useState } from 'react'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import { supabase } from '../lib/supabase.js'
import { agruparErrores } from '../lib/registroErrores.js'

const PERIODOS = [
  { dias: 1, label: 'Últimas 24 horas' },
  { dias: 7, label: '7 días' },
  { dias: 30, label: '30 días' },
]

const fechaBolivia = (iso) =>
  new Date(iso).toLocaleString('es-BO', {
    timeZone: 'America/La_Paz',
    day: '2-digit',
    month: '2-digit',
    hour: '2-digit',
    minute: '2-digit',
  })

/**
 * /admin → Errores (28-12-2026): lo que falló en los celulares de maestros y
 * familias, agrupado por mensaje. Sale de app_errores (lib/registroErrores.js).
 */
export default function AdminErrores() {
  const [dias, setDias] = useState(7)
  const [estado, setEstado] = useState({ cargando: true })
  const [abierto, setAbierto] = useState(null)

  useEffect(() => {
    let vivo = true
    const desde = new Date(Date.now() - dias * 86400000).toISOString()
    supabase
      .from('app_errores')
      .select('creado, usuario_id, sitio, ruta, mensaje, pila, version, navegador')
      .gte('creado', desde)
      .order('creado', { ascending: false })
      .limit(1000)
      .then(({ data, error }) => {
        if (!vivo) return
        if (error)
          setEstado({
            error:
              error.code === 'PGRST205' || error.code === '42P01'
                ? 'Falta crear la tabla de errores en la base (migración 2026-12-28-registro-errores.sql).'
                : 'No se pudieron leer los errores. Revise su internet.',
          })
        else setEstado({ filas: data ?? [] })
      })
    return () => {
      vivo = false
    }
  }, [dias])

  const grupos = estado.filas ? agruparErrores(estado.filas) : []

  return (
    <Card className="flex flex-col gap-4 p-5">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <h2 className="font-display text-lg font-extrabold text-slate-900">
            🐞 Errores de la app
          </h2>
          <p className="text-sm text-slate-500">
            Lo que falló en los celulares, sin datos de maestros ni de estudiantes. Se borran solos
            a los 30 días.
          </p>
        </div>
        <div className="flex gap-1">
          {PERIODOS.map((p) => (
            <button
              key={p.dias}
              type="button"
              onClick={() => setDias(p.dias)}
              className={`rounded-full px-3 py-1 text-sm font-semibold ${
                dias === p.dias ? 'bg-primary text-white' : 'bg-surface text-slate-600'
              }`}
            >
              {p.label}
            </button>
          ))}
        </div>
      </div>

      {estado.cargando ? <p className="text-sm text-slate-500">Cargando…</p> : null}
      {estado.error ? <p className="text-sm text-danger">{estado.error}</p> : null}
      {estado.filas && !grupos.length ? (
        <p className="rounded-xl bg-success/10 p-3 text-sm text-slate-700">
          ✅ Ningún error en este periodo.
        </p>
      ) : null}

      <ul className="flex flex-col gap-2">
        {grupos.map((g) => (
          <li key={g.mensaje} className="rounded-xl border border-slate-200 p-3">
            <button
              type="button"
              className="flex w-full flex-col gap-1 text-left"
              onClick={() => setAbierto(abierto === g.mensaje ? null : g.mensaje)}
            >
              <span className="flex flex-wrap items-center gap-2">
                <Badge>
                  {g.veces} {g.veces === 1 ? 'vez' : 'veces'}
                </Badge>
                {g.usuarios ? (
                  <span className="text-xs text-slate-500">
                    {g.usuarios} {g.usuarios === 1 ? 'persona' : 'personas'}
                  </span>
                ) : null}
                <span className="text-xs text-slate-500">
                  último: {fechaBolivia(g.ultimo)} · {g.sitios.join(', ')}
                </span>
              </span>
              <span className="break-words font-mono text-sm text-slate-900">{g.mensaje}</span>
              <span className="text-xs text-slate-500">
                Pantallas: {g.rutas.slice(0, 4).join(', ')}
              </span>
            </button>
            {abierto === g.mensaje ? (
              <div className="mt-2 flex flex-col gap-1 text-xs text-slate-600">
                <span>Versión: {g.ejemplo.version || '—'}</span>
                <span className="break-words">Navegador: {g.ejemplo.navegador || '—'}</span>
                <pre className="max-h-60 overflow-auto whitespace-pre-wrap rounded-lg bg-surface p-2">
                  {g.ejemplo.pila || 'Sin pila'}
                </pre>
              </div>
            ) : null}
          </li>
        ))}
      </ul>
    </Card>
  )
}

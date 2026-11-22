import { useMemo, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { ACCIONES } from '../lib/accionesInicio.js'
import { filtrarHerramientas } from '../lib/panelCuaderno.js'
import { useRecarga } from '../hooks/recargaContext.js'

// Lo que más se busca: un toque sin escribir nada.
const ATAJOS = ['lista', 'crear-pdc', 'notas', 'ruta', 'recargar']

/**
 * «¿Qué quieres hacer?» en Inicio: un buscador de toda la app, que lleva
 * directo a la herramienta (ver lib/accionesInicio.js). Sin tildes ni
 * mayúsculas, y con sinónimos: «faltas» encuentra Pasar lista.
 */
export default function BuscadorInicio({ sinAtajos = false }) {
  const navigate = useNavigate()
  const { abrirRecarga } = useRecarga()
  const [busqueda, setBusqueda] = useState('')
  const resultados = useMemo(
    () => (busqueda.trim() ? filtrarHerramientas(ACCIONES, { busqueda }).slice(0, 6) : []),
    [busqueda],
  )
  const ir = (a) => {
    if (a.recargar) abrirRecarga('buscador')
    else navigate(a.a, a.herramienta ? { state: { herramienta: a.herramienta } } : undefined)
  }

  return (
    <section aria-labelledby="buscador-inicio" className="space-y-2">
      <h2 id="buscador-inicio" className="sr-only">
        ¿Qué quieres hacer?
      </h2>
      <form
        role="search"
        onSubmit={(e) => {
          e.preventDefault()
          if (resultados[0]) ir(resultados[0])
        }}
        className="relative"
      >
        <span className="pointer-events-none absolute inset-y-0 left-4 flex items-center text-slate-400" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" className="h-5 w-5">
            <circle cx="11" cy="11" r="7" />
            <path strokeLinecap="round" d="m20 20-3.5-3.5" />
          </svg>
        </span>
        <input
          type="search"
          value={busqueda}
          onChange={(e) => setBusqueda(e.target.value)}
          aria-label="¿Qué quieres hacer?"
          placeholder="¿Qué quieres hacer?"
          className="w-full rounded-2xl border border-border bg-card py-3.5 pl-12 pr-4 text-sm text-slate-800 shadow-sm placeholder:text-slate-400 focus:border-primary focus:outline-none"
        />
      </form>

      {busqueda.trim() ? (
        resultados.length ? (
          <ul className="overflow-hidden rounded-2xl border border-border bg-card">
            {resultados.map((a) => (
              <li key={a.id} className="border-b border-border last:border-0">
                <button
                  type="button"
                  onClick={() => ir(a)}
                  className="flex w-full items-center gap-3 px-4 py-3 text-left hover:bg-primary/5"
                >
                  <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-primary/10 text-lg" aria-hidden="true">
                    {a.icono}
                  </span>
                  <span className="min-w-0 flex-1">
                    <span className="block text-sm font-semibold text-slate-800">{a.titulo}</span>
                    <span className="block truncate text-xs text-slate-500">{a.que}</span>
                  </span>
                  <span className="shrink-0 rounded-full bg-slate-100 px-2 py-0.5 text-[11px] font-semibold text-slate-500">
                    {a.grupo}
                  </span>
                </button>
              </li>
            ))}
          </ul>
        ) : (
          <p className="rounded-2xl border border-border bg-card px-4 py-3 text-sm text-slate-500">
            No encontré «{busqueda}». Prueba con otra palabra o escríbenos en Ayuda.
          </p>
        )
      ) : sinAtajos ? null : (
        <div className="-mx-1 flex gap-1.5 overflow-x-auto px-1 pb-1">
          {ATAJOS.map((id) => ACCIONES.find((a) => a.id === id)).map((a) => (
            <button
              key={a.id}
              type="button"
              onClick={() => ir(a)}
              className="shrink-0 rounded-full border border-border bg-card px-3 py-1.5 text-xs font-semibold text-slate-600 hover:border-primary hover:text-primary"
            >
              <span aria-hidden="true">{a.icono} </span>
              {a.titulo}
            </button>
          ))}
        </div>
      )}
    </section>
  )
}

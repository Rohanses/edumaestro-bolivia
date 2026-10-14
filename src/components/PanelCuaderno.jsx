import { useMemo, useState } from 'react'
import { GRUPOS, filtrarHerramientas } from '../lib/panelCuaderno.js'

/**
 * El tablero del «Día a día» del Cuaderno: todas las herramientas en un solo
 * lugar, con un buscador y filtros por para qué sirven.
 *
 * POR QUÉ. El usuario pidió (14-10-2026) un panel «más intuitivo, interactivo,
 * que maneje de mejor manera todo». Antes, debajo de «Hoy en clase» venían seis
 * bloques sueltos, cada uno con su estilo (evaluación del trimestre, ruta de
 * refuerzo, carga a mano, NEE, ausencias, proyecto), y había que bajar y leer
 * para encontrar un botón. Aquí cada herramienta es una tarjeta con lo que hace
 * en una línea y, si tiene algo pendiente, su número.
 *
 * Sólo ordena: cada tarjeta llama a lo mismo que llamaba el botón de antes.
 */
const TONOS = {
  primary: 'bg-primary/10 text-primary',
  success: 'bg-success/15 text-success',
  accent: 'bg-accent-soft text-accent',
  danger: 'bg-danger/10 text-danger',
  slate: 'bg-slate-100 text-slate-700',
}

const CLAVE_FILTRO = 'pdcfaster:panel-cuaderno:filtro'

function leerFiltro() {
  try {
    const v = localStorage.getItem(CLAVE_FILTRO)
    return GRUPOS.some((g) => g.id === v) ? v : 'todo'
  } catch {
    return 'todo'
  }
}

export default function PanelCuaderno({ resumen = [], herramientas = [], detalles = {} }) {
  const [grupo, setGrupoEstado] = useState(leerFiltro)
  const [busqueda, setBusqueda] = useState('')
  const setGrupo = (g) => {
    setGrupoEstado(g)
    try {
      localStorage.setItem(CLAVE_FILTRO, g)
    } catch {
      /* sin almacenamiento: el filtro vuelve a «Todo» la próxima vez */
    }
  }
  const visibles = useMemo(
    () => filtrarHerramientas(herramientas, { grupo, busqueda }),
    [herramientas, grupo, busqueda],
  )
  const cuantos = useMemo(
    () =>
      Object.fromEntries(
        GRUPOS.map((g) => [g.id, filtrarHerramientas(herramientas, { grupo: g.id }).length]),
      ),
    [herramientas],
  )
  const detalle = !busqueda && detalles[grupo]

  return (
    <section className="space-y-3" aria-labelledby="panel-cuaderno">
      <h2 id="panel-cuaderno" className="sr-only">
        Herramientas del cuaderno
      </h2>

      {resumen.length ? (
        <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
          {resumen.map((r) => {
            const Tag = r.onClick ? 'button' : 'div'
            return (
              <Tag
                key={r.etiqueta}
                {...(r.onClick ? { type: 'button', onClick: r.onClick } : {})}
                className={`rounded-2xl border border-border bg-card px-3 py-2.5 text-left ${r.onClick ? 'hover:border-primary hover:bg-primary/5' : ''}`}
              >
                <span className={`block text-2xl font-extrabold tabular-nums ${r.alerta ? 'text-danger' : 'text-slate-800'}`}>
                  {r.valor}
                </span>
                <span className="block text-xs font-medium text-slate-500">{r.etiqueta}</span>
              </Tag>
            )
          })}
        </div>
      ) : null}

      <div className="rounded-2xl border border-border bg-card p-3 sm:p-4">
        <label className="relative block">
          <span className="sr-only">¿Qué quieres hacer?</span>
          <span className="pointer-events-none absolute inset-y-0 left-3 flex items-center text-slate-400" aria-hidden="true">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" className="h-4 w-4">
              <circle cx="11" cy="11" r="7" />
              <path strokeLinecap="round" d="m20 20-3.5-3.5" />
            </svg>
          </span>
          <input
            type="search"
            value={busqueda}
            onChange={(e) => setBusqueda(e.target.value)}
            placeholder="¿Qué quieres hacer? Ej.: notas, ausencia, imprimir"
            className="w-full rounded-xl border border-border bg-surface py-2.5 pl-9 pr-3 text-sm text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none"
          />
        </label>

        <div className="-mx-1 mt-3 flex gap-1.5 overflow-x-auto px-1 pb-1" role="tablist" aria-label="Filtrar herramientas">
          {GRUPOS.filter((g) => g.id === 'todo' || cuantos[g.id]).map((g) => (
            <button
              key={g.id}
              type="button"
              role="tab"
              aria-selected={grupo === g.id}
              onClick={() => setGrupo(g.id)}
              className={`shrink-0 rounded-full px-3.5 py-1.5 text-sm font-semibold ${grupo === g.id ? 'bg-primary text-white' : 'bg-slate-100 text-slate-600 hover:bg-primary/10 hover:text-primary'}`}
            >
              {g.etiqueta}
              <span className={`ml-1.5 text-xs ${grupo === g.id ? 'text-white/80' : 'text-slate-400'}`}>{cuantos[g.id]}</span>
            </button>
          ))}
        </div>

        {visibles.length ? (
          <ul className="mt-3 grid grid-cols-2 gap-2 lg:grid-cols-3">
            {visibles.map((h) => (
              <li key={h.id}>
                <button
                  type="button"
                  onClick={h.onClick}
                  disabled={h.ocupado}
                  className={`flex h-full w-full flex-col items-center gap-2 rounded-xl border p-3 text-center sm:flex-row sm:items-start sm:gap-3 sm:text-left transition-colors disabled:opacity-60 ${h.destacada ? 'border-primary/40 bg-primary/5 hover:bg-primary/10' : 'border-border bg-card hover:border-primary hover:bg-primary/5'}`}
                >
                  <span
                    className={`flex h-11 w-11 shrink-0 items-center justify-center rounded-full text-xl ${TONOS[h.tono] ?? TONOS.primary}`}
                    aria-hidden="true"
                  >
                    {h.icono}
                  </span>
                  <span className="min-w-0 flex-1">
                    <span className="flex flex-wrap items-center justify-center gap-1.5 sm:justify-start">
                      <span className="text-sm font-semibold text-slate-800">{h.titulo}</span>
                      {h.contador ? (
                        <span className={`rounded-full px-1.5 text-xs font-bold ${h.contadorAlerta ? 'bg-danger text-white' : 'bg-primary/10 text-primary'}`}>
                          {h.contador}
                        </span>
                      ) : null}
                    </span>
                    {/* En el celular sólo el nombre: con la descripción, 15 tarjetas eran cuatro pantallas. */}
                    <span className="mt-0.5 hidden text-xs leading-snug text-slate-500 sm:block">{h.que}</span>
                  </span>
                </button>
              </li>
            ))}
          </ul>
        ) : (
          <p className="mt-4 rounded-xl bg-slate-50 p-4 text-center text-sm text-slate-500">
            No encontré «{busqueda}». Prueba con otra palabra o elige «Todo».
          </p>
        )}

        {detalle ? <div className="mt-3">{detalle}</div> : null}
      </div>
    </section>
  )
}

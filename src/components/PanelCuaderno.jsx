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
 *
 * En el celular (pedido del 14-10-2026, «navegación intuitiva y sencilla»): lo
 * de cada día (`principal`) va arriba en dos botones grandes, y el resto por
 * grupos con su título, tres por fila. Antes los filtros se salían de la
 * pantalla por el costado y nadie veía «Imprimir»; el buscador quedó en Inicio.
 */
const TONOS = {
  primary: 'bg-primary/10 text-primary',
  success: 'bg-success/15 text-success',
  accent: 'bg-accent-soft text-accent-strong',
  danger: 'bg-danger/10 text-danger',
  slate: 'bg-slate-100 text-slate-700',
}

function Tarjeta({ h }) {
  return (
    <button
      type="button"
      onClick={h.onClick}
      disabled={h.ocupado}
      className={`relative flex h-full w-full flex-col items-center gap-1 rounded-xl border px-1 py-2.5 text-center transition-colors disabled:opacity-60 sm:flex-row sm:items-start sm:gap-3 sm:p-3 sm:text-left ${h.destacada ? 'border-primary/40 bg-primary/5 hover:bg-primary/10' : 'border-border bg-card hover:border-primary hover:bg-primary/5'}`}
    >
      <span
        className={`flex h-9 w-9 shrink-0 items-center justify-center rounded-full text-lg sm:h-11 sm:w-11 sm:text-xl ${TONOS[h.tono] ?? TONOS.primary}`}
        aria-hidden="true"
      >
        {h.icono}
      </span>
      <span className="min-w-0 flex-1">
        <span className="block text-xs font-semibold leading-tight text-slate-800 sm:text-sm">{h.titulo}</span>
        {/* En el celular sólo el nombre: con la descripción, 15 tarjetas eran cuatro pantallas. */}
        <span className="mt-0.5 hidden text-xs leading-snug text-slate-500 sm:block">{h.que}</span>
      </span>
      {h.contador ? (
        <span
          className={`absolute right-1.5 top-1.5 rounded-full px-1.5 text-[11px] font-bold ${h.contadorAlerta ? 'bg-danger text-white' : 'bg-primary/10 text-primary'}`}
        >
          {h.contador}
        </span>
      ) : null}
    </button>
  )
}

export default function PanelCuaderno({ resumen = [], herramientas = [], detalles = {} }) {
  const principales = filtrarHerramientas(herramientas).filter((h) => h.principal)
  const grupos = GRUPOS.filter((g) => g.id !== 'todo')
    .map((g) => ({ ...g, items: filtrarHerramientas(herramientas, { grupo: g.id }).filter((h) => !h.principal) }))
    .filter((g) => g.items.length)

  return (
    <section className="space-y-3" aria-labelledby="panel-cuaderno">
      <h2 id="panel-cuaderno" className="sr-only">
        Herramientas del cuaderno
      </h2>

      {principales.length ? (
        <div className="grid grid-cols-2 gap-2">
          {principales.map((h) => (
            <button
              key={h.id}
              type="button"
              onClick={h.onClick}
              className="flex flex-col items-center gap-1 rounded-2xl bg-primary px-2 py-3.5 text-center text-white shadow-sm hover:bg-primary-dark sm:flex-row sm:justify-center sm:gap-2"
            >
              <span className="text-2xl" aria-hidden="true">
                {h.icono}
              </span>
              <span className="text-sm font-bold">{h.titulo}</span>
            </button>
          ))}
        </div>
      ) : null}

      {/* Los números del curso ayudan en la compu; en el celular empujaban las herramientas hacia abajo. */}
      {resumen.length ? (
        <div className="hidden gap-2 sm:grid sm:grid-cols-4">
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

      <div className="space-y-4 rounded-2xl border border-border bg-card p-3 sm:p-4">
        {grupos.map((g) => (
          <div key={g.id}>
            <h3 className="mb-1.5 px-0.5 text-[11px] font-bold uppercase tracking-wider text-slate-500">{g.etiqueta}</h3>
            <ul className="grid grid-cols-3 gap-1.5 sm:gap-2 lg:grid-cols-4">
              {g.items.map((h) => (
                <li key={h.id}>
                  <Tarjeta h={h} />
                </li>
              ))}
            </ul>
            {detalles[g.id] ? <div className="mt-2 hidden sm:block">{detalles[g.id]}</div> : null}
          </div>
        ))}
      </div>
    </section>
  )
}

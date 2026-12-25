import { useRef, useState } from 'react'
import { GRUPOS, esNueva, filtrarHerramientas } from '../lib/panelCuaderno.js'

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
 *
 * 31-10-2026 (el dueño no encontró las fotos de tareas): lo recién salido lleva
 * «NUEVO» hasta su `nuevoHasta`, y en el celular, donde la tarjeta sólo muestra
 * el nombre, mantenerla apretada dice para qué sirve.
 */
const MANTENER_MS = 500
const TONOS = {
  primary: 'bg-primary/10 text-primary',
  success: 'bg-success/15 text-success',
  accent: 'bg-accent-soft text-accent-strong',
  danger: 'bg-danger/10 text-danger',
  slate: 'bg-slate-100 text-slate-700',
}

function Tarjeta({ h, onExplicar }) {
  const reloj = useRef(null)
  const explicada = useRef(false)
  const soltar = () => clearTimeout(reloj.current)
  return (
    <button
      type="button"
      onClick={() => {
        // Si se mantuvo apretada, sólo se explicó: no se abre.
        if (explicada.current) {
          explicada.current = false
          return
        }
        h.onClick?.()
      }}
      onPointerDown={() => {
        explicada.current = false
        soltar()
        reloj.current = setTimeout(() => {
          explicada.current = true
          onExplicar?.(h)
        }, MANTENER_MS)
      }}
      onPointerUp={soltar}
      onPointerLeave={soltar}
      onPointerCancel={soltar}
      onContextMenu={(event) => event.preventDefault()}
      disabled={h.ocupado}
      className={`relative flex h-full w-full flex-row items-start gap-2 rounded-xl border px-2 py-2.5 text-left transition-colors disabled:opacity-60 sm:gap-3 sm:p-3 ${h.destacada ? 'border-primary/40 bg-primary/5 hover:bg-primary/10' : 'border-border bg-card hover:border-primary hover:bg-primary/5'}`}
    >
      <span
        className={`flex h-9 w-9 shrink-0 items-center justify-center rounded-full text-lg sm:h-11 sm:w-11 sm:text-xl ${TONOS[h.tono] ?? TONOS.primary}`}
        aria-hidden="true"
      >
        {h.icono}
      </span>
      <span className="min-w-0 flex-1">
        <span className="block text-xs font-semibold leading-tight text-slate-800 sm:text-sm">{h.titulo}</span>
        {/* En el celular, una línea corta (`corto`); la descripción completa en la computadora. */}
        <span className="mt-0.5 block text-[11px] leading-snug text-slate-500 sm:hidden">{h.corto ?? h.que}</span>
        <span className="mt-0.5 hidden text-xs leading-snug text-slate-500 sm:block">{h.que}</span>
      </span>
      {esNueva(h) ? (
        <span className="absolute right-1.5 bottom-1.5 rounded-full bg-accent px-1.5 text-[10px] font-extrabold tracking-wide text-white">
          NUEVO
        </span>
      ) : null}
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

/** Las herramientas de todos los días: siempre a la vista en el panel. */
const DIARIAS = new Set(['ficha', 'estudiantes', 'ayuda', 'trabajo', 'evaluaciones', 'ausencias', 'sin-clases', 'notas', 'porcentajes', 'cuaderno'])

export default function PanelCuaderno({ resumen = [], herramientas = [], detalles = {} }) {
  const [explicando, setExplicando] = useState(null)
  // A la vista sólo las de todos los días (y las destacadas de su curso); el
  // resto detrás de «Ver todas». POR QUÉ (31-10-2026): 15 tarjetas con sólo el
  // nombre obligaban a adivinar o a «mantener apretada» para saber qué hacían.
  const [todas, setTodas] = useState(false)
  const visibles = filtrarHerramientas(herramientas).filter((h) => !h.principal)
  const ocultas = visibles.filter((h) => !DIARIAS.has(h.id) && !h.destacada).length
  const principales = filtrarHerramientas(herramientas).filter((h) => h.principal)
  const grupos = GRUPOS.filter((g) => g.id !== 'todo')
    .map((g) => ({ ...g, items: filtrarHerramientas(herramientas, { grupo: g.id }).filter((h) => !h.principal).filter((h) => todas || DIARIAS.has(h.id) || h.destacada) }))
    .filter((g) => g.items.length)

  // Mantener apretada una tarjeta sigue explicándola, ahora con la línea corta a la vista.
  const explicacion = explicando ? (
              <div role="status" className="mt-2 flex items-start gap-2 rounded-xl bg-primary/5 px-3 py-2 text-xs text-slate-700">
                <span className="min-w-0 flex-1">
                  <strong>{explicando.icono} {explicando.titulo}:</strong> {explicando.que}
                </span>
                <button
                  type="button"
                  onClick={() => explicando.onClick?.()}
                  className="shrink-0 font-semibold text-primary underline"
                >
                  Abrir
                </button>
                <button
                  type="button"
                  aria-label="Cerrar la explicación"
                  onClick={() => setExplicando(null)}
                  className="shrink-0 px-1 text-slate-500"
                >
                  ✕
                </button>
              </div>
  ) : null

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
        {!todas && (
          <ul className="grid grid-cols-2 gap-1.5 sm:gap-2 lg:grid-cols-4">
            {grupos.flatMap((g) => g.items).map((h) => (
              <li key={h.id}>
                <Tarjeta h={h} onExplicar={setExplicando} />
              </li>
            ))}
          </ul>
        )}
        {!todas && explicacion}
        {todas && grupos.map((g) => (
          <div key={g.id}>
            <h3 className="mb-1.5 px-0.5 text-[11px] font-bold uppercase tracking-wider text-slate-500">{g.etiqueta}</h3>
            <ul className="grid grid-cols-2 gap-1.5 sm:gap-2 lg:grid-cols-4">
              {g.items.map((h) => (
                <li key={h.id}>
                  <Tarjeta h={h} onExplicar={setExplicando} />
                </li>
              ))}
            </ul>
            {explicando && g.items.some((h) => h.id === explicando.id) ? explicacion : null}
            {detalles[g.id] ? <div className="mt-2 hidden sm:block">{detalles[g.id]}</div> : null}
          </div>
        ))}
        {ocultas > 0 && (
          <button type="button" onClick={() => setTodas((v) => !v)} className="w-full rounded-xl border border-dashed border-border py-2.5 text-sm font-semibold text-primary">
            {todas ? 'Ver menos' : `Ver todas las herramientas (${ocultas} más)`}
          </button>
        )}
      </div>
    </section>
  )
}

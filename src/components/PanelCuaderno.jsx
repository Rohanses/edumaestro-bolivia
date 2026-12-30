import { useRef, useState } from 'react'
import { GRUPOS, esNueva, filtrarHerramientas, tarjetasALaVista } from '../lib/panelCuaderno.js'
import Icono3D from './buho/Icono3D.jsx'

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
// Los tres de cada día llevan el dibujo del boceto del búho (public/buho/); el
// resto, desde el 30-12-2026, su dibujo 3D de arcilla (lib/iconos3d.js) en el
// mismo círculo de color, o su emoji si todavía no tiene dibujo.
const DIBUJOS = { lista: '/buho/clase.webp', evaluar: '/buho/notas.webp' }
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
      // .arcilla es píldora: en una tarjeta de dos o tres líneas se veía ovalada.
      style={{ borderRadius: 20 }}
      className={`arcilla relative flex h-full w-full flex-row items-start gap-2 rounded-[20px] px-2.5 py-3 text-left disabled:opacity-60 sm:gap-3 sm:p-3 ${h.destacada ? 'shadow-[inset_0_0_0_2px_var(--buho-violeta),inset_0_-4px_0_var(--buho-arcilla-sombra)]' : ''}`}
    >
      <span
        className={`flex h-9 w-9 shrink-0 items-center justify-center rounded-full text-lg sm:h-11 sm:w-11 sm:text-xl ${TONOS[h.tono] ?? TONOS.primary}`}
        aria-hidden="true"
      >
        <Icono3D emoji={h.icono} tam={30} />
      </span>
      <span className="min-w-0 flex-1">
        <span className="buho-tinta block text-[13px] font-extrabold leading-tight sm:text-sm">{h.titulo}</span>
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

export default function PanelCuaderno({ resumen = [], herramientas = [], detalles = {} }) {
  const [explicando, setExplicando] = useState(null)
  const [todas, setTodas] = useState(false)
  const visibles = filtrarHerramientas(herramientas).filter((h) => !h.principal)
  const aLaVista = tarjetasALaVista(herramientas)
  const ocultas = visibles.length - aLaVista.length
  const principales = filtrarHerramientas(herramientas).filter((h) => h.principal)
  const grupos = GRUPOS.filter((g) => g.id !== 'todo')
    .map((g) => ({ ...g, items: filtrarHerramientas(herramientas, { grupo: g.id }).filter((h) => !h.principal) }))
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
        <div className={`grid gap-2 ${principales.length === 3 ? 'grid-cols-3' : 'grid-cols-2'}`}>
          {principales.map((h) => (
            <button
              key={h.id}
              type="button"
              onClick={h.onClick}
              className="arcilla-principal flex flex-col items-center justify-center gap-1 px-2 py-3 text-center sm:flex-row sm:gap-2"
              // .arcilla-principal es píldora; tres en fila quedaban como círculos.
              style={{ borderRadius: 24 }}
            >
              {DIBUJOS[h.id] ? (
                <img src={DIBUJOS[h.id]} alt="" width={44} height={44} decoding="async" className="h-11 w-11 rounded-xl bg-white/90 object-contain p-0.5" />
              ) : (
                <span className="flex h-11 w-11 items-center justify-center rounded-xl bg-white/90 text-2xl" aria-hidden="true">
                  <Icono3D emoji={h.icono} tam={38} />
                </span>
              )}
              <span className="text-sm font-bold leading-tight">{h.grande ?? h.titulo}</span>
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

      <div className="space-y-4">
        {!todas && (
          <ul className="grid grid-cols-2 gap-2.5 lg:grid-cols-4">
            {aLaVista.map((h) => (
              <li key={h.id}>
                <Tarjeta h={h} onExplicar={setExplicando} />
              </li>
            ))}
          </ul>
        )}
        {!todas && explicacion}
        {todas && grupos.map((g) => (
          <div key={g.id}>
            <h3 className="buho-suave mb-2 px-1 text-xs font-extrabold uppercase tracking-wider">{g.etiqueta}</h3>
            <ul className="grid grid-cols-2 gap-2.5 lg:grid-cols-4">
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
          <button type="button" onClick={() => setTodas((v) => !v)} className="arcilla arcilla-chica w-full rounded-full py-2.5 text-sm font-extrabold text-primary">
            {todas ? 'Ver menos' : `Más herramientas (${ocultas})`}
          </button>
        )}
      </div>
    </section>
  )
}

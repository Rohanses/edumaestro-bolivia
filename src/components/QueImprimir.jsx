import { ATAJOS, GRUPOS, aplicarAtajo, elegido, partesDisponibles } from '../lib/queImprimir.js'

/**
 * «¿Qué quieres imprimir?»: cada parte del cuaderno y de los PDC, marcable por
 * separado, con atajos de un toque (pedido del usuario, 08-10-2026). Antes las
 * opciones estaban escondidas en «Más opciones» y casi todo salía siempre.
 *
 * Props:
 *  - config / onCambiar(clave, valor): las marcas viven en el config del cuaderno
 *  - conPdc: si hay PDC conectados (sin ellos, lo que sale de ellos no se ofrece)
 * El tamaño de hoja también se cambia aquí (clave «hoja»).
 */
export default function QueImprimir({ config, onCambiar, conPdc = true }) {
  const partes = partesDisponibles({ conPdc })
  const marcadas = partes.filter((p) => elegido(config, p.clave)).length
  const atajo = (id) => {
    for (const [clave, valor] of Object.entries(aplicarAtajo(id, partes))) onCambiar(clave, valor)
  }
  return (
    <section aria-labelledby="que-imprimir" className="mb-4 rounded-xl border border-primary/30 bg-primary/5 p-3">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <h3 id="que-imprimir" className="text-sm font-semibold text-slate-800">
          ¿Qué quieres imprimir? <span className="font-normal text-slate-500">· {marcadas} de {partes.length}</span>
        </h3>
        <label className="flex items-center gap-2 text-sm text-slate-700">
          Hoja
          <select
            value={config.hoja}
            onChange={(e) => onCambiar('hoja', e.target.value)}
            className="rounded-lg border border-slate-300 bg-card px-2 py-1.5 text-sm"
          >
            <option value="carta">Carta</option>
            <option value="oficio">Oficio</option>
            <option value="a4">A4</option>
          </select>
        </label>
      </div>
      <div className="mt-2 flex flex-wrap gap-1.5">
        {ATAJOS.filter((a) => conPdc || a.id === 'todo' || a.id === 'registro').map((a) => (
          <button
            key={a.id}
            type="button"
            onClick={() => atajo(a.id)}
            className="rounded-full border border-primary/40 bg-card px-3 py-1 text-xs font-semibold text-primary hover:bg-primary/10"
          >
            {a.etiqueta}
          </button>
        ))}
      </div>
      <div className="mt-3 grid gap-3 sm:grid-cols-2">
        {GRUPOS.map((g) => {
          const delGrupo = partes.filter((p) => p.grupo === g.id)
          if (!delGrupo.length) return null
          return (
            <fieldset key={g.id} className="rounded-lg bg-card p-2.5">
              <legend className="px-1 text-xs font-semibold uppercase tracking-wide text-slate-500">
                {g.titulo} <span className="normal-case tracking-normal text-primary">· {g.archivos}</span>
              </legend>
              <div className="space-y-1.5">
                {delGrupo.map((p) => (
                  <label key={p.clave} className="flex cursor-pointer items-start gap-2 text-sm text-slate-700">
                    <input
                      type="checkbox"
                      checked={elegido(config, p.clave)}
                      onChange={(e) => onCambiar(p.clave, e.target.checked)}
                      className="mt-0.5 h-4 w-4 shrink-0 accent-primary"
                    />
                    <span>
                      {p.etiqueta}
                      {p.soloPdf ? <span className="ml-1 text-xs text-slate-400">(sólo PDF)</span> : null}
                    </span>
                  </label>
                ))}
              </div>
            </fieldset>
          )
        })}
      </div>
    </section>
  )
}

import { useState } from 'react'

/**
 * Sugerencias para un campo de texto (05-10-2026: «me gusta que haya
 * sugerencias; amplíalas a más espacios»). Plegadas, para no tapar el campo en
 * el celular, y sólo PRELLENAN: elegir una pone el texto y el campo sigue siendo
 * del maestro. Cada una puede decir de dónde sale, porque una propuesta sin
 * motivo no ayuda a decidir.
 *
 * @param opciones [{ texto, detalle? }]
 */
export default function SugerenciasCampo({ opciones = [], onUsar, titulo = 'Ver sugerencias' }) {
  const [abierto, setAbierto] = useState(false)
  const lista = opciones.filter((o) => String(o?.texto ?? '').trim())
  if (!lista.length) return null
  return (
    <div className="mt-1.5">
      <button
        type="button"
        aria-expanded={abierto}
        onClick={() => setAbierto((v) => !v)}
        className="inline-block py-1 text-xs font-medium text-primary hover:underline"
      >
        💡 {abierto ? 'Ocultar sugerencias' : `${titulo} (${lista.length})`}
      </button>
      {abierto && (
        <div className="mt-1 flex flex-col gap-1.5 rounded-xl border border-primary/30 bg-primary/5 p-2">
          {lista.map((o) => (
            <button
              key={o.texto}
              type="button"
              onClick={() => {
                onUsar(o.texto)
                setAbierto(false)
              }}
              className="rounded-lg border border-border bg-card px-2.5 py-1.5 text-left text-xs text-slate-700 transition-colors hover:border-primary/50 hover:bg-primary/10"
            >
              {o.texto}
              {o.detalle ? (
                <span className="mt-0.5 block text-[11px] text-slate-500">{o.detalle}</span>
              ) : null}
            </button>
          ))}
        </div>
      )}
    </div>
  )
}

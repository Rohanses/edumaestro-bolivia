import { AREAS_SIN_CATALOGO, avisoSinCatalogo } from '../constants/sep.js'

/**
 * Las áreas casi sin contenidos en el catálogo (hoy, Lengua Originaria), al margen:
 * un botón pequeño debajo de las demás y, si se elige, el aviso de que sus temas
 * los escribe el maestro. Sin esto salía como un área más y el PDC llegaba a la
 * descarga con esa materia en blanco.
 */
export default function AreasSinCatalogo({ disponibles, elegidas = [], onToggle }) {
  const areas = AREAS_SIN_CATALOGO.filter((a) => disponibles.includes(a))
  if (!areas.length) return null
  return (
    <div className="mt-2 space-y-1">
      {areas.map((a) => {
        const sel = elegidas.includes(a)
        return (
          <div key={a}>
            <button
              type="button"
              aria-pressed={sel}
              onClick={() => onToggle(a)}
              className={`rounded-full border px-2.5 py-1 text-xs ${sel ? 'border-amber-500 bg-amber-50 font-semibold text-amber-800' : 'border-dashed border-border text-slate-500 hover:border-amber-400 hover:text-amber-700'}`}
            >
              {sel ? '✓' : '+'} {a} · casi sin contenidos
            </button>
            {sel && <p className="mt-1 text-xs text-amber-700">⚠ {avisoSinCatalogo(a)}</p>}
          </div>
        )
      })}
    </div>
  )
}

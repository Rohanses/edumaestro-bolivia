import { formatosDeNivel } from '../constants/formatosPDC.js'
import MiniaturaFormato from './MiniaturaFormato.jsx'

/**
 * Elige con qué formato se exporta el PDC, mostrando cada uno dibujado.
 *
 * Va junto al botón de descargar, no en el paso de datos: el maestro decide el
 * formato cuando ya ve su plan armado, que es cuando la pregunta tiene sentido.
 *
 * Si el nivel sólo admite un formato no se muestra nada: una elección de una
 * sola opción es ruido.
 */
export default function SelectorFormatoPDC({ nivel, valor, onCambiar }) {
  const formatos = formatosDeNivel(nivel)
  if (formatos.length < 2) return null

  return (
    <div className="space-y-2">
      <p className="text-sm font-medium text-slate-700">¿En qué formato lo quieres?</p>
      <div className="grid gap-2 sm:grid-cols-3">
        {formatos.map((f) => {
          const activo = f.id === valor
          return (
            <button
              key={f.id}
              type="button"
              onClick={() => onCambiar(f.id)}
              aria-pressed={activo}
              className={`rounded-xl border-2 p-2 text-left transition-colors ${
                activo
                  ? 'border-primary bg-primary/5'
                  : 'border-border bg-card hover:border-primary/40'
              }`}
            >
              <MiniaturaFormato formato={f} seleccionado={activo} />
              <p className="mt-1.5 flex items-center gap-1 text-xs font-semibold text-slate-900">
                <span
                  className={`inline-flex h-4 w-4 shrink-0 items-center justify-center rounded text-[10px] ${
                    activo ? 'bg-primary text-white' : 'bg-slate-200 text-slate-600'
                  }`}
                >
                  {f.letra}
                </span>
                {f.nombre}
              </p>
              <p className="mt-0.5 text-[11px] leading-snug text-slate-500">{f.resumen}</p>
            </button>
          )
        })}
      </div>
    </div>
  )
}

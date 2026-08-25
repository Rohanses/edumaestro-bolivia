import { useId, useState } from 'react'
import { formatosDeNivel } from '../constants/formatosPDC.js'
import MiniaturaFormato from './MiniaturaFormato.jsx'
import EjemploFormato from './EjemploFormato.jsx'

/**
 * Elige con qué formato se exporta el PDC, mostrando cada uno dibujado.
 *
 * Va en los datos básicos, ANTES de entrar al editor: el formato decide qué
 * columna se llena —períodos o perfiles de salida—, así que preguntarlo al
 * final obligaba a rehacer el criterio cuando la dirección distrital pedía la
 * otra tabla. Antes vivía al pie de la vista previa.
 *
 * Si el nivel sólo admite un formato no se muestra nada: una elección de una
 * sola opción es ruido.
 */
export default function SelectorFormatoPDC({ nivel, valor, onCambiar }) {
  const formatos = formatosDeNivel(nivel)
  const tituloId = useId()
  // Qué formato se está viendo en grande. La miniatura sola no se lee: las
  // columnas son barritas de pocos píxeles y se elegía a ciegas entre A y B.
  const [ampliado, setAmpliado] = useState(null)
  if (formatos.length < 2) return null

  return (
    <div className="space-y-2" role="group" aria-labelledby={tituloId}>
      <div>
        <p id={tituloId} className="text-sm font-medium text-slate-700">
          ¿En qué formato quieres el documento?
        </p>
        <p className="text-xs text-slate-500">
          Distintas direcciones distritales piden distintas columnas. Elige la que te piden a ti.
        </p>
      </div>
      <div className="grid gap-2 sm:grid-cols-3">
        {formatos.map((f) => {
          const activo = f.id === valor
          return (
            <button
              key={f.id}
              type="button"
              onClick={() => onCambiar(f.id)}
              aria-pressed={activo}
              // La miniatura va aria-hidden (es decorativa), así que sin esto el
              // botón se anuncia sin nombre.
              aria-label={`Formato ${f.letra}: ${f.nombre}`}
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

      {/* Ver en grande va aparte del botón de elegir: uno selecciona y el otro
          enseña. Anidarlos no se puede (un botón dentro de otro) y mezclarlos
          haría que mirar el ejemplo cambiara la elección sin querer. */}
      <div className="grid gap-2 sm:grid-cols-3">
        {formatos.map((f) => (
          <button
            key={f.id}
            type="button"
            onClick={() => setAmpliado(f.id)}
            className="rounded-lg border border-border bg-card px-2 py-1 text-[11px] font-medium text-slate-600 hover:border-primary/50 hover:text-primary"
          >
            🔍 Ver el formato {f.letra} en grande
          </button>
        ))}
      </div>

      <EjemploFormato
        formatoId={ampliado}
        open={Boolean(ampliado)}
        onClose={() => setAmpliado(null)}
        onElegir={() => {
          onCambiar(ampliado)
          setAmpliado(null)
        }}
      />
    </div>
  )
}

import { useId } from 'react'
import { useTema } from '../hooks/useTema.js'

/**
 * Elegir entre claro, oscuro y el del sistema.
 *
 * Va a la vista, no escondido en una pantalla de ajustes: la app seguía al
 * sistema operativo y no había ningún control, así que quien tenía Windows en
 * modo oscuro no tenía forma de volver al claro desde aquí.
 *
 * Tres opciones y no un interruptor de dos: «sistema» es lo que la mayoría
 * quiere —que acompañe al modo nocturno del teléfono— y con un interruptor de
 * dos posiciones esa opción no se puede expresar.
 */
const OPCIONES = [
  { id: 'claro', icono: '☀️', etiqueta: 'Claro' },
  { id: 'oscuro', icono: '🌙', etiqueta: 'Oscuro' },
  { id: 'sistema', icono: '💻', etiqueta: 'Sistema' },
]

export default function SelectorTema({ className = '' }) {
  const { tema, cambiar } = useTema()
  const tituloId = useId()

  return (
    <div className={className} role="group" aria-labelledby={tituloId}>
      <p id={tituloId} className="mb-1 px-0.5 text-[11px] font-medium text-slate-500">
        Apariencia
      </p>
      <div className="flex gap-0.5 rounded-xl border border-border bg-card p-0.5">
        {OPCIONES.map((o) => {
          const activo = tema === o.id
          return (
            <button
              key={o.id}
              type="button"
              onClick={() => cambiar(o.id)}
              aria-pressed={activo}
              title={`Tema ${o.etiqueta.toLowerCase()}`}
              className={`flex flex-1 items-center justify-center gap-1 rounded-lg px-2 py-1.5 text-[11px] font-medium transition-colors ${
                activo
                  ? 'bg-primary text-white'
                  : 'text-slate-600 hover:bg-primary/10 hover:text-primary'
              }`}
            >
              <span aria-hidden="true">{o.icono}</span>
              {o.etiqueta}
            </button>
          )
        })}
      </div>
    </div>
  )
}

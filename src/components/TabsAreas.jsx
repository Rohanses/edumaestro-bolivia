/**
 * Barra de pestañas para múltiples áreas (campos) en un mismo PDC.
 * Solo se renderiza si hay más de 1 área o si el nivel es multi-área.
 *
 * Props:
 *  - areas: ['Comunicación y Lenguajes', 'Matemática', ...]
 *  - activa: índice de la pestaña activa (0-based)
 *  - onCambiar(index)
 *  - onAgregar(): abre el selector para agregar una nueva área
 *  - onEliminar(index): si hay más de 1 área, permite eliminar
 *  - nombreSingular: 'Área' o 'Campo' según el nivel
 *  - completadas: array con índices de áreas con ✓
 */
import { useToast } from './ui/Toast.jsx'

export default function TabsAreas({
  areas,
  activa,
  onCambiar,
  onAgregar,
  onEliminar,
  nombreSingular = 'Área',
  completadas = [],
}) {
  const { confirmar } = useToast()

  // Se usa desde el clic y desde el teclado (Enter/Espacio) del aspa de quitar.
  const pedirEliminar = async (e, area, i) => {
    e.stopPropagation()
    const ok = await confirmar({
      titulo: 'Quitar área',
      mensaje: `¿Quitar "${area}" del PDC? Se perderán sus contenidos.`,
      textoConfirmar: 'Quitar',
      peligro: true,
    })
    if (ok) onEliminar(i)
  }

  if (areas.length === 0) return null

  return (
    <div className="flex items-center gap-1.5 overflow-x-auto pb-2 -mx-1 px-1 scrollbar-thin">
      {areas.map((a, i) => {
        const esActiva = i === activa
        const completa = completadas.includes(i)
        return (
          <div key={`${a}-${i}`} className="shrink-0">
            <button
              type="button"
              onClick={() => onCambiar(i)}
              className={`group inline-flex items-center gap-1.5 rounded-xl border px-3 py-2 text-xs font-medium transition-colors
                ${
                  esActiva
                    ? 'bg-primary text-white border-primary'
                    : 'bg-card text-slate-600 border-border hover:border-primary/50'
                }`}
            >
              {completa && <span className="text-success">✓</span>}
              <span className="max-w-[160px] truncate">{a}</span>
              {onEliminar && areas.length > 1 && esActiva && (
                // No puede ser <button> porque ya está dentro de uno (HTML no
                // permite anidarlos): se emula con role + tabIndex + teclado.
                <span
                  role="button"
                  tabIndex={0}
                  onClick={(e) => pedirEliminar(e, a, i)}
                  onKeyDown={(e) => {
                    if (e.key === 'Enter' || e.key === ' ') {
                      e.preventDefault()
                      pedirEliminar(e, a, i)
                    }
                  }}
                  className="ml-1 rounded-full px-1 text-white/80 hover:bg-white/20 hover:text-white"
                  title="Quitar área"
                  aria-label={`Quitar ${nombreSingular.toLowerCase()} ${a}`}
                >
                  ✕
                </span>
              )}
            </button>
          </div>
        )
      })}
      {onAgregar && (
        <button
          type="button"
          onClick={onAgregar}
          className="shrink-0 inline-flex items-center gap-1.5 rounded-xl border-2 border-dashed border-accent bg-accent/5 px-3 py-2 text-xs font-medium text-amber-800 hover:bg-accent/10"
        >
          + Agregar {nombreSingular.toLowerCase()}
        </button>
      )}
    </div>
  )
}

import { ORIENTACIONES } from '../constants/formatosPDC.js'

/**
 * Cómo va la hoja del documento. Dos botones y un rectángulo que se pone de pie
 * o se acuesta: no hace falta explicar más, y en la vista previa se ve girar.
 *
 * No cambia el contenido —son las mismas columnas con más o menos espacio— así
 * que se ofrece junto a la descarga y no en el paso de datos.
 */
export default function SelectorOrientacion({ valor, onCambiar, etiqueta = 'Hoja', buho = false }) {
  // Dentro de una pantalla del búho, dos botones de arcilla en vez del
  // interruptor azul: el mismo «tocar para elegir» que en sus preguntas.
  if (buho)
    return (
      <div className="flex items-center gap-2" role="group" aria-label="Orientación de la hoja">
        {ORIENTACIONES.map((o) => (
          <button
            key={o.id}
            type="button"
            onClick={() => onCambiar(o.id)}
            aria-pressed={valor === o.id}
            title={o.resumen}
            className="arcilla arcilla-chica flex items-center gap-1.5 px-3 text-xs"
          >
            <span
              aria-hidden="true"
              className={`inline-block rounded-[2px] border-2 border-current ${
                o.id === 'vertical' ? 'h-3.5 w-2.5' : 'h-2.5 w-3.5'
              }`}
            />
            {o.nombre}
          </button>
        ))}
      </div>
    )
  return (
    <div className="flex items-center gap-2">
      {etiqueta && <span className="text-xs text-slate-500">{etiqueta}:</span>}
      <div
        className="flex items-center gap-1 rounded-lg border border-border bg-card p-0.5"
        role="group"
        aria-label="Orientación de la hoja"
      >
        {ORIENTACIONES.map((o) => (
          <button
            key={o.id}
            type="button"
            onClick={() => onCambiar(o.id)}
            aria-pressed={valor === o.id}
            title={o.resumen}
            className={`flex items-center gap-1.5 rounded-md px-2 py-1 text-[11px] font-medium transition-colors ${
              valor === o.id
                ? 'bg-primary text-white'
                : 'text-slate-600 hover:bg-primary/10 hover:text-primary'
            }`}
          >
            <span
              aria-hidden="true"
              className={`inline-block rounded-[2px] border-2 border-current ${
                o.id === 'vertical' ? 'h-3.5 w-2.5' : 'h-2.5 w-3.5'
              }`}
            />
            {o.nombre}
          </button>
        ))}
      </div>
    </div>
  )
}

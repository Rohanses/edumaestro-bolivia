import { useId, useRef } from 'react'
import Icono from './Icono.jsx'

/**
 * Campo de búsqueda con su lupa: escribir para filtrar una lista larga.
 *
 * POR QUÉ NO ES UN `Input` MÁS. Un buscador se comporta distinto de un campo de
 * formulario: la lupa dice para qué sirve sin leer nada, la ✕ borra sin
 * seleccionar el texto, Escape también borra —el gesto que ya tiene aprendido
 * quien busca en el navegador— y el contador de resultados va pegado al campo,
 * que es donde se mira después de teclear.
 *
 * SIN FOCO AUTOMÁTICO: en el celular levantaría el teclado y taparía justo la
 * lista que se acaba de abrir (y la regla de accesibilidad del proyecto lo
 * prohíbe, por lo mismo).
 */
export default function CampoBusqueda({
  valor = '',
  onCambiar,
  etiqueta = 'Buscar',
  placeholder = 'Buscar…',
  ayuda,
  resultado,
  className = '',
}) {
  const id = useId()
  const ref = useRef(null)

  const limpiar = () => {
    onCambiar('')
    ref.current?.focus()
  }

  return (
    <div className={className}>
      <label htmlFor={id} className="sr-only">
        {etiqueta}
      </label>
      <div className="relative">
        <span className="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3 text-slate-400">
          <Icono nombre="lupa" className="h-4 w-4" />
        </span>
        <input
          id={id}
          ref={ref}
          type="search"
          inputMode="search"
          autoComplete="off"
          value={valor}
          onChange={(e) => onCambiar(e.target.value)}
          onKeyDown={(e) => {
            // Escape borra la búsqueda; sin esto cerraría la ventana entera y el
            // maestro perdería lo que estaba eligiendo.
            if (e.key === 'Escape' && valor) {
              e.stopPropagation()
              e.preventDefault()
              limpiar()
            }
          }}
          placeholder={placeholder}
          className="w-full appearance-none rounded-xl border border-border bg-card/70 py-2 pl-9 pr-9 text-sm text-slate-800
            placeholder:text-slate-400 transition-[box-shadow,border-color] duration-200
            focus:border-primary focus:outline-none focus:ring-4 focus:ring-primary/20
            [&::-webkit-search-cancel-button]:appearance-none"
        />
        {valor && (
          <button
            type="button"
            onClick={limpiar}
            aria-label="Limpiar la búsqueda"
            className="absolute inset-y-0 right-0 flex items-center px-3 text-slate-400 transition-colors hover:text-slate-600"
          >
            ✕
          </button>
        )}
      </div>
      {(resultado || ayuda) && (
        <p className="mt-1 px-0.5 text-[11px] text-slate-500" aria-live="polite">
          {resultado || ayuda}
        </p>
      )}
    </div>
  )
}

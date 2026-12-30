/**
 * Piezas del chat con el búho (src/index.css, «Conversación con el búho»).
 * El búho no es un dibujo de adorno: es quien pregunta, así que va siempre al
 * lado de su burbuja y la pantalla se lee como una conversación.
 */
export function Buho({ tamano = 38, flota = false, className = '' }) {
  return (
    <img
      src="/buho.webp"
      alt=""
      width={tamano}
      height={tamano}
      decoding="async"
      className={`shrink-0 select-none ${flota ? 'buho-flota' : ''} ${className}`}
      draggable="false"
    />
  )
}

export function BuhoDice({ children, nueva = true, flota = true, className = '' }) {
  return (
    <div className={`flex items-end gap-2 ${className}`}>
      <Buho flota={flota} />
      <div
        className={`burbuja-del-buho buho-tinta min-w-0 px-4 py-3 text-[17px] font-bold leading-snug ${
          nueva ? 'entra-burbuja' : ''
        }`}
      >
        {children}
      </div>
    </div>
  )
}

/** Tocar una respuesta ya dada vuelve a esa pregunta, como corregir en un chat. */
export function MiRespuesta({ children, onCambiar }) {
  const clase = 'burbuja-mia px-4 py-2.5 text-left text-[15px] font-semibold leading-snug'
  return (
    <div className="flex justify-end pl-10">
      {onCambiar ? (
        <button
          type="button"
          onClick={onCambiar}
          className={clase}
          aria-label={`Cambiar: ${children}`}
        >
          {children} <span className="ml-1 text-xs font-bold opacity-80">✎</span>
        </button>
      ) : (
        <p className={clase}>{children}</p>
      )}
    </div>
  )
}

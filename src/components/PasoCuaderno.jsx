/**
 * Un paso del cuaderno, de los cuatro, con su estado a la vista.
 *
 * POR QUÉ. El cuaderno mostraba las cuatro secciones abiertas, una debajo de
 * otra: en el celular eran varias pantallas de desplazamiento y el maestro no
 * sabía en cuál estaba ni qué le faltaba. Ahora se abre UNO a la vez y los
 * demás se resumen en una línea («7 cursos · 229 estudiantes»), que es lo que
 * de verdad necesita saber para seguir.
 *
 * El paso terminado no se bloquea: se toca y se vuelve a abrir. Bloquearlo
 * obligaría a rehacer el camino entero para corregir una hora.
 */
export default function PasoCuaderno({
  numero,
  titulo,
  descripcion,
  resumen,
  listo = false,
  abierto,
  onAbrir,
  children,
}) {
  return (
    <section
      id={`paso-cuaderno-${numero}`}
      // Estilo del búho (30-12-2026): tarjeta de arcilla; la abierta se marca con
      // el violeta, como el botón elegido, en vez de un borde crema que no se veía.
      className={`tarjeta-buho scroll-mt-20 overflow-hidden transition-shadow ${
        abierto ? 'shadow-[inset_0_0_0_2px_var(--buho-violeta),inset_0_-4px_0_var(--buho-arcilla-sombra)]' : ''
      }`}
    >
      <button
        type="button"
        onClick={onAbrir}
        aria-expanded={abierto}
        className="flex w-full items-center gap-3 p-4 text-left"
      >
        <span
          className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-full text-base font-extrabold ${
            listo
              ? 'bg-success/15 text-success'
              : abierto
                ? 'arcilla-principal'
                : 'arcilla'
          }`}
          // .arcilla-principal pide 50 px de alto para los botones; el número no lo es.
          style={{ minHeight: 0 }}
        >
          {listo ? '✓' : numero}
        </span>
        <span className="min-w-0 flex-1">
          <span className="buho-tinta block text-[17px] font-extrabold">{titulo}</span>
          <span className="buho-suave block truncate text-sm">{resumen || descripcion}</span>
        </span>
        <svg
          className={`h-5 w-5 shrink-0 text-slate-400 transition-transform ${abierto ? 'rotate-180' : ''}`}
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
          aria-hidden="true"
        >
          <path strokeLinecap="round" strokeLinejoin="round" d="m19.5 8.25-7.5 7.5-7.5-7.5" />
        </svg>
      </button>
      {abierto ? <div className="px-4 pb-5 pt-1">{children}</div> : null}
    </section>
  )
}

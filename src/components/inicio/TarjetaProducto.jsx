/**
 * Una de las dos tarjetas grandes de Inicio (PDC y Cuaderno): imagen que se
 * reconoce sin leer, qué es, lo que toca, y UN botón principal (dueño,
 * 21-11-2026). Las acciones secundarias van chicas, debajo.
 */
export default function TarjetaProducto({ imagen, eyebrow, tono, titulo, detalle, children, ...rest }) {
  return (
    <section className="rounded-3xl border border-border bg-card p-5 shadow-sm" {...rest}>
      <div className="flex items-center gap-4">
        <img src={imagen} alt="" className="h-20 w-20 shrink-0 object-contain drop-shadow-md" />
        <div className="min-w-0 flex-1">
          <p className={`text-xs font-bold uppercase tracking-wide ${tono}`}>{eyebrow}</p>
          <h2 className="text-2xl font-extrabold leading-tight text-slate-900">{titulo}</h2>
          {detalle ? <p className="mt-1 text-sm text-slate-600">{detalle}</p> : null}
        </div>
      </div>
      <div className="mt-4">{children}</div>
    </section>
  )
}

/** Las acciones chicas bajo el botón principal: «o hacer otro PDC · ver mis PDC». */
export function AccionesChicas({ children }) {
  return (
    <p className="mt-2.5 flex flex-wrap items-center justify-center gap-x-1.5 text-center text-sm text-slate-500">
      {children}
    </p>
  )
}

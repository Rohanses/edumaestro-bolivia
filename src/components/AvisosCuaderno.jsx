import { Buho } from './buho/Buho.jsx'

const BOTON = {
  pdc: 'Crear el PDC',
  lista: 'Pasar esa lista',
  tareas: 'Anotar entregas',
  confirmar: 'Cerrar el PDC',
  calendario: 'Poner mis clases',
}

/**
 * Lo que conviene hacer ahora (lib/avisosCuaderno.js), cada cosa con su botón.
 * Sin avisos, una línea tranquila: «Todo al día».
 */
export default function AvisosCuaderno({ avisos = [], onAccion }) {
  if (!avisos.length) {
    return (
      <p className="rounded-xl bg-success/10 px-3 py-2 text-sm text-success">
        ✓ Todo al día: listas pasadas, PDC conectados y notas confirmadas.
      </p>
    )
  }
  return (
    // Estilo del búho (30-12-2026): los pendientes los dice el búho, como en el
    // Inicio; el fondo crema sobre el degradado se perdía.
    <section className="flex items-start gap-2" aria-label="Pendientes">
      <Buho tamano={40} className="mt-1" />
      <div className="burbuja-del-buho min-w-0 flex-1 p-3.5">
        <p className="buho-tinta text-[15px] font-extrabold">Te queda pendiente</p>
        <ul className="mt-2 space-y-2">
          {avisos.slice(0, 6).map((a, i) => (
            <li
              key={`${a.tipo}-${a.cursoId ?? ''}-${i}`}
              className="flex flex-wrap items-center gap-2"
            >
              <span className="min-w-0 flex-1 text-sm text-slate-700">{a.texto}</span>
              <button
                type="button"
                onClick={() => onAccion(a)}
                className="shrink-0 rounded-lg border border-primary/40 bg-card px-3 py-1.5 text-xs font-semibold text-primary hover:bg-primary/10"
              >
                {BOTON[a.tipo] ?? 'Ver'}
              </button>
            </li>
          ))}
        </ul>
        {avisos.length > 6 ? (
          <p className="mt-2 text-xs text-slate-500">Y {avisos.length - 6} más.</p>
        ) : null}
      </div>
    </section>
  )
}

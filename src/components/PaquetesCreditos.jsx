import { ahorroPorcentaje, precioPorCredito } from '../lib/planes.js'

/**
 * Las tarjetas de paquete, tal como las ve el maestro al recargar.
 *
 * POR QUÉ TARJETAS Y NO UN CAMPO NUMÉRICO. Antes esto era «¿cuántos paquetes
 * pagaste?» con un input y una multiplicación que el maestro tenía que hacer de
 * cabeza antes de ir a su banco. Elegir entre tres cosas visibles es una
 * decisión; calcular un total es una tarea, y las tareas se posponen.
 *
 * El Bs./crédito va escrito en cada tarjeta a propósito: es lo único que
 * compara de verdad dos paquetes, y si no está, el más grande sólo parece
 * «más caro».
 *
 * Se usa en dos sitios (el modal de recarga y la página de créditos) y por eso
 * no sabe nada de pagos: recibe la lista, avisa cuál se tocó, y ya.
 */
export default function PaquetesCreditos({ paquetes, valor, onElegir, className = '' }) {
  if (!paquetes?.length) return null

  return (
    <div className={`grid gap-2.5 sm:grid-cols-3 ${className}`}>
      {paquetes.map((p) => {
        const elegido = valor === p.clave
        const ahorro = ahorroPorcentaje(p, paquetes)
        return (
          <button
            key={p.clave ?? p.nombre}
            type="button"
            onClick={() => onElegir(p)}
            aria-pressed={elegido}
            className={`relative flex flex-col rounded-2xl border-2 p-4 text-left transition-all
              hover:-translate-y-0.5 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-primary/40
              ${
                elegido
                  ? 'border-primary bg-primary/5 shadow-[0_10px_30px_-12px_rgba(37,99,235,0.45)]'
                  : 'border-border bg-card hover:border-primary/40'
              }`}
          >
            {p.destacado && (
              <span className="absolute -top-2.5 left-4 rounded-full bg-primary px-2 py-0.5 text-[10px] font-bold uppercase tracking-wide text-white">
                Recomendado
              </span>
            )}

            <span className="text-xs font-semibold uppercase tracking-wide text-slate-500">
              {p.nombre}
            </span>

            <span className="mt-1 flex items-baseline gap-1">
              <span className="text-2xl font-bold text-slate-900">⚡ {p.creditos}</span>
              <span className="text-xs text-slate-500">créditos</span>
            </span>

            <span className="mt-2 text-lg font-semibold text-primary">Bs. {p.precio}</span>
            <span className="text-[11px] text-slate-500">
              Bs. {precioPorCredito(p).toFixed(2).replace('.', ',')} por crédito
            </span>

            {ahorro > 0 && (
              <span className="mt-2 self-start rounded-full bg-success/15 px-2 py-0.5 text-[11px] font-semibold text-success">
                Ahorras {ahorro}%
              </span>
            )}

            {p.descripcion && (
              <span className="mt-2 text-xs leading-snug text-slate-500">{p.descripcion}</span>
            )}

            {elegido && (
              <span
                className="absolute right-3 top-3 flex h-5 w-5 items-center justify-center rounded-full bg-primary text-[11px] font-bold text-white"
                aria-hidden="true"
              >
                ✓
              </span>
            )}
          </button>
        )
      })}
    </div>
  )
}

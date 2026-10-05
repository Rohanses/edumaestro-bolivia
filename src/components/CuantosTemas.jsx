import { OPCIONES_TEMAS } from '../lib/temasPorPdc.js'

/**
 * «¿Cuántos temas avanzas en este PDC?» (ver lib/temasPorPdc.js). Lo usan el
 * PDC regular y el multigrado.
 */
export default function CuantosTemas({ valor, onCambiar, className = '' }) {
  return (
    <div className={`flex flex-wrap items-center gap-x-3 gap-y-1.5 ${className}`}>
      <span className="text-xs font-medium text-slate-700">
        ¿Cuántos temas avanzas en este PDC?
      </span>
      <span className="flex gap-1.5" role="group" aria-label="Temas que avanzas en este PDC">
        {OPCIONES_TEMAS.map((n) => (
          <button
            key={n}
            type="button"
            aria-pressed={valor === n}
            onClick={() => onCambiar(n)}
            className={`h-8 w-8 rounded-lg border text-sm font-semibold transition-colors ${
              valor === n
                ? 'border-primary bg-primary text-white'
                : 'border-border bg-card text-slate-700 hover:border-primary/50'
            }`}
          >
            {n}
          </button>
        ))}
      </span>
      <span className="w-full text-[11px] text-slate-500">
        {valor === 4
          ? 'Un tema por semana.'
          : `Te sugerimos ${valor} ${valor === 1 ? 'tema' : 'temas'} y las 4 semanas se reparten entre ${valor === 1 ? 'ese' : 'ellos'}.`}{' '}
        Siempre puedes elegir a mano hasta 4.
      </span>
    </div>
  )
}

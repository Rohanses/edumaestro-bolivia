import { textoGuardado } from '../lib/estadoGuardado.js'

const TONOS = {
  ok: 'border-success/40 bg-success/10 text-success',
  espera: 'border-border bg-muted text-slate-600',
  alerta: 'border-danger/40 bg-danger/10 text-danger',
}

/** El aviso fijo de dónde quedó guardado el cuaderno (lib/estadoGuardado.js). */
export default function EstadoGuardado({ estado, onReintentar, className = '' }) {
  const { tono, texto, reintentar } = textoGuardado(estado)
  return (
    <div
      role="status"
      aria-live="polite"
      className={`flex items-center gap-2 rounded-lg border px-3 py-1.5 text-xs font-medium ${TONOS[tono]} ${className}`}
    >
      <span className="min-w-0 flex-1">{texto}</span>
      {reintentar && onReintentar ? (
        <button type="button" onClick={onReintentar} className="shrink-0 font-semibold underline">
          Reintentar
        </button>
      ) : null}
    </div>
  )
}

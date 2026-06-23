/**
 * Card especial "Crea tu propia secuencia" que aparece como 4ª opción en el selector.
 */
export default function CrearSecuenciaCard({ onCrear }) {
  return (
    <button
      type="button"
      onClick={onCrear}
      className="rounded-2xl border-2 border-dashed border-accent bg-accent/5 p-4 hover:bg-accent/10 transition-colors flex flex-col items-center justify-center text-center gap-2 min-h-[180px]"
    >
      <div className="text-3xl">✍️</div>
      <h3 className="font-semibold text-slate-900">Crea la tuya</h3>
      <p className="text-xs text-slate-600 max-w-[200px]">
        Redacta tu propia secuencia didáctica y compártela con los docentes de Bolivia.
      </p>
      <span className="rounded-full bg-accent/30 px-2 py-0.5 text-[11px] font-medium text-amber-800 mt-1">
        + Aporte de la comunidad
      </span>
    </button>
  )
}

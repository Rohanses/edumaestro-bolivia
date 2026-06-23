/**
 * Celda inteligente del editor PDC.
 * - Si está vacía → muestra botón "+ Elegir [tipo]"
 * - Si tiene valor → muestra el contenido + botones ✎ Cambiar / ✕ Quitar
 */
export default function CeldaSelector({
  vacio,
  textoBoton = 'Elegir',
  icono = '➕',
  onClick,
  onQuitar,
  badge,
  children,
}) {
  if (vacio) {
    return (
      <button
        type="button"
        onClick={onClick}
        className="w-full rounded-xl border-2 border-dashed border-border bg-surface px-3 py-3 text-sm font-medium text-slate-500 hover:border-primary hover:text-primary hover:bg-primary/5 transition-colors flex items-center justify-center gap-1.5"
      >
        <span>{icono}</span>
        {textoBoton}
      </button>
    )
  }

  return (
    <div className="rounded-xl border border-border bg-card p-3 flex flex-col gap-2">
      {badge && <div>{badge}</div>}
      <div className="text-sm text-slate-800">{children}</div>
      <div className="flex gap-1.5 mt-1 pt-1.5 border-t border-border/60">
        <button
          type="button"
          onClick={onClick}
          className="flex-1 rounded-lg bg-surface px-2.5 py-1 text-[11px] font-medium text-slate-600 hover:bg-slate-100"
        >
          ✎ Cambiar
        </button>
        {onQuitar && (
          <button
            type="button"
            onClick={onQuitar}
            className="rounded-lg bg-danger/10 px-2.5 py-1 text-[11px] font-medium text-danger hover:bg-danger/20"
          >
            ✕ Quitar
          </button>
        )}
      </div>
    </div>
  )
}

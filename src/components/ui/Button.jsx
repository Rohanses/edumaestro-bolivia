const VARIANTES = {
  primary: 'btn-grad text-white focus-visible:ring-primary/50',
  secondary: 'glass text-slate-700 hover:bg-card focus-visible:ring-primary/30',
  ghost: 'text-primary hover:bg-primary/10 focus-visible:ring-primary/30',
  danger:
    'bg-danger text-white hover:bg-red-700 focus-visible:ring-danger/50 shadow-[0_8px_24px_-8px_rgba(220,38,38,0.55)]',
}

// Alturas pensadas para el pulgar: `md` queda en 44 px y `lg` en 52, que es lo
// que recomienda Android para un objetivo que se toca sin mirar.
const TAMANOS = {
  sm: 'px-3 py-2 text-sm',
  md: 'px-5 py-3 text-sm',
  lg: 'px-6 py-4 text-base',
}

export default function Button({
  variant = 'primary',
  size = 'md',
  className = '',
  loading = false,
  disabled,
  children,
  ...props
}) {
  return (
    <button
      disabled={disabled || loading}
      className={`inline-flex items-center justify-center gap-2 rounded-2xl font-semibold
        transition-[transform,filter,background-color,box-shadow] duration-200 ease-out
        hover:-translate-y-0.5 active:translate-y-0 active:scale-[0.98]
        focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-offset-2 focus-visible:ring-offset-surface
        disabled:opacity-50 disabled:cursor-not-allowed disabled:hover:translate-y-0
        ${VARIANTES[variant]} ${TAMANOS[size]} ${className}`}
      {...props}
    >
      {loading && (
        <span className="h-4 w-4 rounded-full border-2 border-current border-t-transparent animate-spin" />
      )}
      {children}
    </button>
  )
}

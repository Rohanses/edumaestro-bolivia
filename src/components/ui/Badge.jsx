const VARIANTES = {
  blue: 'bg-primary/10 text-primary',
  green: 'bg-success/10 text-success',
  amber: 'bg-accent/25 text-amber-700',
  gray: 'bg-slate-100 text-slate-600',
  purple: 'bg-purple-100 text-purple-700', // nivel Modular multigrado
  teal: 'bg-teal-100 text-teal-700', // nivel Especial (Educación Especial)
}

export default function Badge({ variant = 'gray', className = '', children }) {
  return (
    <span
      className={`inline-flex items-center rounded-full px-2.5 py-0.5 text-xs font-medium ${VARIANTES[variant]} ${className}`}
    >
      {children}
    </span>
  )
}

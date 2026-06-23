import { ENFOQUES } from '../constants/enfoques.js'

export default function EnfoqueBadge({ enfoque, mostrarDescripcion = false, size = 'md' }) {
  const meta = ENFOQUES[enfoque]
  if (!meta) return null

  const sizeClass = size === 'sm' ? 'text-[10px] px-1.5 py-0.5' : 'text-xs px-2 py-1'

  return (
    <span
      className={`inline-flex items-center gap-1 rounded-full border font-medium ${meta.color} ${sizeClass}`}
      title={mostrarDescripcion ? meta.descripcion : undefined}
    >
      <span>{meta.emoji}</span>
      <span>{meta.nombre}</span>
    </span>
  )
}

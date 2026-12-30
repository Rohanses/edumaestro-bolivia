import { icono3d } from '../../lib/iconos3d.js'

/**
 * Un emoji pintado como su dibujo 3D de arcilla (lib/iconos3d.js). Si no hay
 * dibujo, queda el emoji tal cual, del mismo tamaño.
 */
export default function Icono3D({ emoji, tam = 32, className = '' }) {
  const src = icono3d(emoji)
  if (!src) {
    return (
      <span aria-hidden="true" className={className} style={{ fontSize: Math.round(tam * 0.72), lineHeight: 1 }}>
        {emoji}
      </span>
    )
  }
  return (
    <img
      src={src}
      alt=""
      aria-hidden="true"
      width={tam}
      height={tam}
      decoding="async"
      loading="lazy"
      draggable="false"
      className={`shrink-0 select-none object-contain ${className}`}
      style={{ width: tam, height: tam }}
    />
  )
}

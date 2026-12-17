/**
 * El logo de CHISPA (letras de colores sobre la noche). La imagen trae su
 * propio fondo oscuro: en las cabeceras violetas de CHISPA se funde.
 */
export default function MarcaChispa({ alto = 40, className = '' }) {
  return (
    <img
      src="/marca-chispa/logo.webp"
      alt="CHISPAS"
      width={Math.round(alto * (480 / 225))}
      height={alto}
      style={{ height: alto, width: 'auto' }}
      className={`rounded-xl ${className}`}
    />
  )
}

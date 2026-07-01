// Logo PDCFast Bolivia: cuadrado azul de marca con un rayo (velocidad) en los
// colores de la bandera boliviana. El mismo diseño se usa para los íconos PWA
// (ver scripts/generar-iconos.mjs — regenerarlos si cambia este diseño).
export const COLORES_BOLIVIA = { rojo: '#DA291C', amarillo: '#FFD100', verde: '#007A33' }

// Rayo (heroicon "bolt" escalado ×2 al lienzo de 48). Bandas: y 4.5→43.5 en tercios.
const RAYO = 'M7.5 27 28.5 4.5 24 21h16.5L19.5 43.5 24 27H7.5Z'

export default function Logo({ size = 40, conNombre = false, className = '' }) {
  return (
    <div className={`flex items-center gap-2.5 ${className}`}>
      <svg
        width={size}
        height={size}
        viewBox="0 0 48 48"
        aria-hidden="true"
        className="shrink-0"
      >
        <defs>
          <linearGradient id="logo-fondo" x1="0" y1="0" x2="1" y2="1">
            <stop offset="0" stopColor="#0a4fd6" />
            <stop offset="1" stopColor="#002a73" />
          </linearGradient>
          <clipPath id="logo-rayo">
            <path d={RAYO} />
          </clipPath>
        </defs>
        <rect width="48" height="48" rx="12" fill="url(#logo-fondo)" />
        <g clipPath="url(#logo-rayo)">
          <rect x="4" y="4.5" width="40" height="13" fill={COLORES_BOLIVIA.rojo} />
          <rect x="4" y="17.5" width="40" height="13" fill={COLORES_BOLIVIA.amarillo} />
          <rect x="4" y="30.5" width="40" height="13" fill={COLORES_BOLIVIA.verde} />
        </g>
        <path
          d={RAYO}
          fill="none"
          stroke="rgba(255,255,255,0.9)"
          strokeWidth="1.5"
          strokeLinejoin="round"
        />
      </svg>
      {conNombre && (
        <span className="text-lg font-semibold text-slate-900 leading-none">
          PDCFast <span className="text-primary">Bolivia</span>
        </span>
      )}
    </div>
  )
}

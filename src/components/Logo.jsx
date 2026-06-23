// Logo EduMaestro: cuadrado azul #003DA5 con ícono de escuela blanco
export default function Logo({ size = 40, conNombre = false, className = '' }) {
  return (
    <div className={`flex items-center gap-2.5 ${className}`}>
      <div
        className="flex items-center justify-center rounded-xl bg-primary shrink-0"
        style={{ width: size, height: size }}
      >
        <svg
          width={size * 0.6}
          height={size * 0.6}
          viewBox="0 0 24 24"
          fill="white"
          aria-hidden="true"
        >
          {/* Escuela: techo + edificio + puerta */}
          <path d="M12 2 2 8h2v12h6v-5h4v5h6V8h2L12 2Zm0 3.2L17 8.2V11h-3V8h-4v3H7V8.2l5-3Z" />
        </svg>
      </div>
      {conNombre && (
        <span className="text-lg font-semibold text-slate-900 leading-none">
          EduMaestro <span className="text-primary">Bolivia</span>
        </span>
      )}
    </div>
  )
}

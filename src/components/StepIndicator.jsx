const PASOS = ['Datos básicos', 'Contenidos', 'Generar']

export default function StepIndicator({ paso }) {
  const progreso = (paso / PASOS.length) * 100

  return (
    <div className="mb-6">
      <div className="flex items-center justify-between mb-3">
        {PASOS.map((nombre, i) => {
          const n = i + 1
          const activo = n === paso
          const completado = n < paso
          return (
            <div key={nombre} className="flex items-center flex-1 last:flex-none">
              <div className="flex flex-col items-center gap-1">
                <div
                  className={`flex h-8 w-8 items-center justify-center rounded-full text-sm font-semibold transition-colors
                    ${completado ? 'bg-success text-white' : activo ? 'bg-primary text-white' : 'bg-slate-200 text-slate-500'}`}
                >
                  {completado ? (
                    <svg
                      className="h-4 w-4"
                      fill="none"
                      viewBox="0 0 24 24"
                      stroke="currentColor"
                      strokeWidth={3}
                    >
                      <path
                        strokeLinecap="round"
                        strokeLinejoin="round"
                        d="m4.5 12.75 6 6 9-13.5"
                      />
                    </svg>
                  ) : (
                    n
                  )}
                </div>
                <span
                  className={`text-[11px] font-medium ${activo ? 'text-primary' : 'text-slate-500'}`}
                >
                  {nombre}
                </span>
              </div>
              {n < PASOS.length && (
                <div
                  className={`mx-2 h-0.5 flex-1 rounded -mt-5 ${completado ? 'bg-success' : 'bg-slate-200'}`}
                />
              )}
            </div>
          )
        })}
      </div>
      <div className="h-1.5 w-full rounded-full bg-slate-200">
        <div
          className="h-1.5 rounded-full bg-primary transition-all duration-300"
          style={{ width: `${progreso}%` }}
        />
      </div>
    </div>
  )
}

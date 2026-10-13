import { useEffect, useState } from 'react'

/**
 * Una banda discreta cuando se cae la señal.
 *
 * POR QUÉ. La app no decía NUNCA que el problema era la conexión: cada consulta
 * fallaba por su cuenta con un error genérico, y el maestro en aula rural no
 * podía distinguir «no hay señal» de «la app está fallada» o «perdí mi PDC».
 * Ahora hay respaldo local del historial, así que lo que toca decirle no es un
 * error: es qué SÍ puede hacer mientras tanto.
 */
export default function AvisoSinConexion() {
  const [sinConexion, setSinConexion] = useState(!navigator.onLine)

  useEffect(() => {
    const conectado = () => setSinConexion(false)
    const caido = () => setSinConexion(true)
    window.addEventListener('online', conectado)
    window.addEventListener('offline', caido)
    return () => {
      window.removeEventListener('online', conectado)
      window.removeEventListener('offline', caido)
    }
  }, [])

  if (!sinConexion) return null

  return (
    <div
      role="status"
      className="sticky top-0 z-40 flex items-center justify-center gap-2 bg-amber-50 px-3 py-1.5 text-center text-xs font-medium text-amber-800 border-b border-amber-200"
    >
      <svg
        className="h-3.5 w-3.5 shrink-0"
        fill="none"
        viewBox="0 0 24 24"
        strokeWidth={2}
        stroke="currentColor"
        aria-hidden="true"
      >
        <path
          strokeLinecap="round"
          strokeLinejoin="round"
          d="M3 3l18 18M8.5 16.5a5 5 0 017 0M5 12.9a10 10 0 0114 0"
        />
      </svg>
      Sin conexión: puedes ver y descargar los PDC que ya tienes guardados. Para guardar cambios
      nuevos hay que recuperar la señal.
    </div>
  )
}

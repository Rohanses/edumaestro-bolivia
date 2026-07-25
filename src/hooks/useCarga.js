import { useEffect, useRef, useState } from 'react'

/**
 * Carga de datos asíncronos SIN setState síncrono dentro del efecto (evita los
 * renders en cascada que señala react-hooks/set-state-in-effect).
 *
 * La idea: el resultado guarda la CLAVE a la que pertenece. `loading` no es un
 * estado que haya que encender/apagar: se DERIVA de comparar la clave actual
 * con la del último resultado. Así el efecto solo hace la parte async.
 *
 *   const { data, error, loading } = useCarga(clave, cargador)
 *
 * - `clave`: string que identifica la consulta (contexto, filtros…). Con
 *   `null` el hook queda inactivo (data null, loading false).
 * - `cargador`: () => Promise. Puede ser una arrow inline: se lee siempre la
 *   versión más reciente vía ref, por eso no forma parte de las dependencias.
 * - Para recargar la misma consulta (tras una mutación), incluir un contador
 *   en la clave y aumentarlo: `\`usuarios:${filtro}|${version}\``.
 */
export function useCarga(clave, cargador) {
  // Siempre la última versión del cargador, sin obligar a memoizarlo en el
  // llamador ni incluirlo en deps (la clave identifica la consulta).
  const cargadorRef = useRef(cargador)
  useEffect(() => {
    cargadorRef.current = cargador
  })

  const [resultado, setResultado] = useState({ clave: null, data: null, error: null })
  const vigente = resultado.clave === clave

  useEffect(() => {
    if (clave == null) return
    let activo = true
    cargadorRef.current()
      .then((data) => {
        if (activo) setResultado({ clave, data, error: null })
      })
      .catch((error) => {
        console.error(`[useCarga] ${clave}:`, error)
        if (activo) setResultado({ clave, data: null, error })
      })
    return () => {
      activo = false
    }
  }, [clave])

  return {
    data: vigente ? resultado.data : null,
    error: vigente ? resultado.error : null,
    loading: clave != null && !vigente,
  }
}

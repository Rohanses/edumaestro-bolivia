import { useEffect, useRef } from 'react'

/**
 * Sube al principio de la página cuando cambia el paso del asistente.
 *
 * POR QUÉ. «Armar mi plan» está al pie del paso 1: el paso 2 se dibujaba con la
 * página todavía abajo y el maestro caía al pie del editor, lejos de las materias
 * y los temas que tenía que elegir (lo vio el usuario en el celular, 2026-09-13).
 * Al abrir la página no se mueve: un borrador restaurado se queda donde está.
 */
export function useArribaAlCambiarPaso(paso) {
  const anterior = useRef(paso)
  useEffect(() => {
    if (anterior.current === paso) return
    anterior.current = paso
    window.scrollTo({ top: 0 })
  }, [paso])
}

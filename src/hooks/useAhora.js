import { useEffect, useState } from 'react'

/**
 * La hora que avanza sola, cada minuto. Sin esto, «Ahora» y «Después» en Hoy
 * se quedaban como estaban al abrir la página: con el celular abierto toda la
 * mañana, a las 10:00 seguía diciendo «Ahora» la clase de las 08:00.
 * Vive en el componente que la muestra, no en el Cuaderno entero, para no
 * redibujar toda la página cada minuto.
 */
export default function useAhora(cadaMs = 60_000) {
  const [ahora, setAhora] = useState(() => new Date())
  useEffect(() => {
    const id = setInterval(() => setAhora(new Date()), cadaMs)
    // Al volver a la app después de un rato, que no espere al siguiente minuto.
    const alVolver = () => document.visibilityState === 'visible' && setAhora(new Date())
    document.addEventListener('visibilitychange', alVolver)
    return () => {
      clearInterval(id)
      document.removeEventListener('visibilitychange', alVolver)
    }
  }, [cadaMs])
  return ahora
}

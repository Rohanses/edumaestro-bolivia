// El avance de los juegos de un hijo, para el Inicio del Espacio familia
// (pantalla del niño y de los papás) y para «Así van tus hijos».
import { useEffect, useState } from 'react'
import { cargarProgreso } from './progreso.js'

/**
 * El avance de los juegos de un hijo (monedas, superados y fechas en que jugó).
 * `null` mientras carga; Inicial no tiene juegos.
 */
export function useProgresoJuegos(hijo) {
  const [prog, setProg] = useState(null)
  const conJuegos = Boolean(hijo) && hijo.nivel !== 'Inicial'
  const id = hijo?.id
  useEffect(() => {
    if (!conJuegos) return undefined
    let vivo = true
    cargarProgreso(id)
      .then((p) => vivo && setProg(p ?? {}))
      .catch(() => vivo && setProg({}))
    return () => {
      vivo = false
    }
  }, [id, conJuegos])
  return conJuegos ? prog : null
}

/** Los días que jugó, como registros «lo hicimos» para la semana. */
export function diasDeJuego(prog) {
  const fechas = new Set(
    Object.values(prog ?? {}).flatMap((pr) =>
      (pr?.historial ?? []).map((h) => h?.fecha).filter(Boolean),
    ),
  )
  return [...fechas].map((f) => ({ creado: `${f}T12:00:00`, resultado: 'si', juego: true }))
}

/** De 1.° a 3.° de Primaria (y en Inicial) todavía no leen bien: todo más grande. */
export const esChico = (hijo) =>
  hijo?.nivel === 'Inicial' || (hijo?.nivel === 'Primaria' && Number(hijo.grado) <= 3)

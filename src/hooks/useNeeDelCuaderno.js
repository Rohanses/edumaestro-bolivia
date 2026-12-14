import { hoyEnBolivia } from '../lib/fechaBolivia.js'
import { useCarga } from './useCarga.js'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import { PREFIJO_CUADERNO, desempaquetarCuaderno } from '../lib/cuadernoPaquete.js'
import { leerRespaldoCuaderno } from '../lib/cuadernoRespaldoQueries.js'
import { cursosDeTodasLasUnidades, necesidadesParaPdc } from '../lib/neeCuaderno.js'

/**
 * Las necesidades educativas que el maestro anotó en su cuaderno para el curso
 * de ESTE PDC (ver lib/neeCuaderno.js). Sin nombres.
 *
 * Se lee lo guardado en el equipo y, si no hay nada, lo guardado en la cuenta:
 * hay quien arma el cuaderno en la computadora y el PDC en el celular. Sin
 * cuaderno, o sin red, no hay nada que ofrecer y el PDC sigue como siempre.
 *
 * Trae también a los que tienen permiso en las fechas del PDC (`ausencia:
 * true`). Las fechas son las que el maestro puso en el PDC; sin ellas, las
 * próximas cinco semanas desde hoy: el PDC se arma para el mes que viene.
 */
export function ventanaDelPdc({ fechaInicio, fechaFin, hoy = new Date() } = {}) {
  if (fechaInicio && fechaFin && fechaFin >= fechaInicio)
    return { desde: fechaInicio, hasta: fechaFin }
  // En hora de Bolivia: después de las 20:00 la fecha UTC ya es la de mañana.
  return { desde: hoyEnBolivia(hoy), hasta: hoyEnBolivia(hoy.getTime() + 35 * 86400000) }
}

/** El cuaderno guardado del maestro: el del equipo o, si no hay, el de la cuenta. */
export function useCuadernoGuardado(userId) {
  const { data } = useCarga(userId ? `cuaderno-nee:${userId}` : null, async () => {
    try {
      const local = JSON.parse(localStorage.getItem(PREFIJO_CUADERNO + userId) ?? 'null')
      if (local?.data?.groups?.length) return local
    } catch {
      // un guardado dañado no impide mirar la cuenta
    }
    try {
      const fila = await leerRespaldoCuaderno()
      return desempaquetarCuaderno(fila?.payload) ?? null
    } catch {
      return null
    }
  })
  return data ?? null
}

/** Las necesidades del cuaderno para el curso de este PDC (sin nombres). */
export function necesidadesDelCuaderno(
  estado,
  { nivel, grado, paralelo, fechaInicio, fechaFin } = {},
) {
  if (!estado) return []
  return necesidadesParaPdc({
    cursos: cursosDeTodasLasUnidades(estado),
    claveDe: claveEstudiante,
    pdc: { nivel, grado, paralelo },
    ventana: ventanaDelPdc({ fechaInicio, fechaFin }),
  })
}

export function useNeeDelCuaderno(userId, datos = {}) {
  return necesidadesDelCuaderno(useCuadernoGuardado(userId), datos)
}

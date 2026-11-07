/**
 * Mini retos del Espacio familia (dueño, 19-10-2026): 5 por aprendizaje
 * fundamental de Primaria (Anexo 1), de 2 minutos y sin materiales, para hacer
 * con mamá o papá. Escritos a mano, sin IA (`miniRetosDatos.js`).
 */
import { MINI_RETOS } from './miniRetosDatos.js'

export { MINI_RETOS }

/** Uno al azar del aprendizaje, distinto del que se acaba de ver si hay otro. */
export function retoAlAzar(id, evitar = null, azar = Math.random) {
  const lista = MINI_RETOS[id] ?? []
  if (!lista.length) return null
  const otros = lista.length > 1 ? lista.filter((r) => r !== evitar) : lista
  return otros[Math.floor(azar() * otros.length)]
}

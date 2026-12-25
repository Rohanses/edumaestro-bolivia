/**
 * Mini retos del Espacio familia (dueño, 19-10-2026): 5 por aprendizaje
 * fundamental de Primaria (Anexo 1), de 2 minutos y sin materiales, para hacer
 * con mamá o papá. Escritos a mano, sin IA (porGrado/retosN.js, uno por grado).
 *
 * La lista se llena con los grados que ya se bajaron (porGrado.js). Si todavía
 * no llegaron los de un aprendizaje, no sale reto: es una sorpresa, no un paso
 * del camino, así que el niño no pierde nada.
 */
export const MINI_RETOS = {}

/** Lo llama cada grado al cargarse. Dos veces el mismo, no duplica. */
export function registrarRetos(retos) {
  Object.assign(MINI_RETOS, retos)
}

/** Uno al azar del aprendizaje, distinto del que se acaba de ver si hay otro. */
export function retoAlAzar(id, evitar = null, azar = Math.random) {
  const lista = MINI_RETOS[id] ?? []
  if (!lista.length) return null
  const otros = lista.length > 1 ? lista.filter((r) => r !== evitar) : lista
  return otros[Math.floor(azar() * otros.length)]
}

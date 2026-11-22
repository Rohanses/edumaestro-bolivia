/**
 * Qué va primero en Inicio: el PDC o el Cuaderno.
 *
 * POR QUÉ (dueño, 21-11-2026: «con demasiadas opciones se atrofian»). Inicio
 * tenía 28 botones; ahora son dos tarjetas, y la app elige cuál va arriba para
 * que el maestro no tenga que decidir. Si hoy le queda una clase con la lista
 * sin pasar, lo urgente es el Cuaderno; si no, planificar.
 */
const PENDIENTES = ['en-curso', 'siguiente', 'sin-hora']

/** La clase de hoy a la que todavía le falta la lista, o null. */
export function claseQueToca(hoy) {
  const items = hoy?.items ?? []
  const falta = (x) => !(x.curso?.total && x.curso.lista >= x.curso.total)
  return (
    items.find((x) => x.estado === 'en-curso' && falta(x)) ??
    items.find((x) => PENDIENTES.includes(x.estado) && falta(x)) ??
    null
  )
}

export const cuadernoPrimero = (hoy) => Boolean(claseQueToca(hoy))

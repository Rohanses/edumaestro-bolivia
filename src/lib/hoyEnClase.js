import { aISO } from './calendarioEscolar.js'
import { aMinutos, bloquesDeCurso, nombreDia } from './horarioCuaderno.js'

/**
 * El día del maestro: qué cursos le tocan HOY, a qué hora y qué clase del PDC.
 *
 * POR QUÉ. El usuario lo pidió así (24-09-2026): «hoy es jueves, pasas con tal
 * curso», y a la mano lo de ese día —pasar lista, imprimir la guía, la lista
 * para evaluar y la página del cuadernillo— sin recorrer los cuatro pasos del
 * cuaderno cada mañana. El resto sigue abajo, igual que antes.
 *
 * HOY ES LA FECHA LOCAL. Con `toISOString()` la fecha es la de Greenwich: en
 * Bolivia (UTC−4), después de las 20:00 la app creía que ya era mañana.
 */

const MESES = [
  'enero',
  'febrero',
  'marzo',
  'abril',
  'mayo',
  'junio',
  'julio',
  'agosto',
  'septiembre',
  'octubre',
  'noviembre',
  'diciembre',
]

/** «Jueves 25 de septiembre». */
export const fechaLarga = (d) => `${nombreDia(d.getDay())} ${d.getDate()} de ${MESES[d.getMonth()]}`

/** «08:00–09:20», o '' si el maestro no escribió la hora. */
export const horarioDe = (bloque) =>
  bloque?.inicio ? `${bloque.inicio}${bloque.fin ? `–${bloque.fin}` : ''}` : ''

/** Dónde está el bloque a esta hora: 'en-curso' | 'siguiente' | 'terminada' | 'sin-hora'. */
export function estadoDelBloque(bloque, minutos) {
  const inicio = aMinutos(bloque?.inicio)
  const fin = aMinutos(bloque?.fin)
  if (inicio === null) return 'sin-hora'
  if (minutos < inicio) return 'siguiente'
  if (fin !== null && minutos > fin) return 'terminada'
  return 'en-curso'
}

/**
 * Cuánto falta, en palabras del maestro: «quedan 15 min», «empieza en 20 min».
 * Más de una hora antes no ayuda contar minutos: la hora ya está escrita al
 * lado. La idea viene de ClassIsland (la clase de ahora y la siguiente, a la
 * vista en el aula); lo propio aquí es que lo dice en una frase y sólo cuando
 * sirve.
 */
export function cuantoFalta(bloque, minutos) {
  const inicio = aMinutos(bloque?.inicio)
  const fin = aMinutos(bloque?.fin)
  const estado = estadoDelBloque(bloque, minutos)
  if (estado === 'en-curso') {
    if (fin === null) return ''
    const quedan = fin - minutos
    return quedan <= 0 ? 'termina ya' : `quedan ${quedan} min`
  }
  if (estado === 'siguiente') {
    const faltan = inicio - minutos
    return faltan <= 60 ? `empieza en ${faltan} min` : ''
  }
  return ''
}

/**
 * Qué se muestra arriba y qué se dobla. Una clase que ya pasó y tiene la lista
 * pasada ya no hace falta a la vista: va a una línea «Ya pasaron» que se abre
 * con un toque. Si ya pasó pero la lista NO se pasó, sigue a la vista (al
 * final): es lo que el maestro todavía tiene que hacer.
 */
export function separarPasadas(items = [], { minutos, listaCompleta = () => false } = {}) {
  const visibles = []
  const pasadas = []
  for (const item of items) {
    const estado = estadoDelBloque(item.bloque, minutos)
    const conEstado = { ...item, estado }
    if (estado === 'terminada' && listaCompleta(item)) pasadas.push(conEstado)
    else visibles.push(conEstado)
  }
  // Arriba la de ahora y la que sigue; las pasadas sin lista van al final, para
  // que lo primero que se ve sea dónde tiene que estar el maestro.
  const orden = { 'en-curso': 0, siguiente: 1, 'sin-hora': 1, terminada: 2 }
  visibles.sort((a, b) => orden[a.estado] - orden[b.estado])
  return { visibles, pasadas }
}

/**
 * Los cursos de hoy, en el orden del horario.
 *
 * @param mesesDe  curso → meses con sus clases (las de `mesesDelCurso`)
 * @param fechasDe curso → todas sus fechas de clase del año (el calendario)
 * @returns [{ curso, clase, mes, bloque, estado, sinClaseHoy }]
 *   · clase: la del PDC de hoy (null si hoy no hay PDC conectado)
 *   · estado: 'en-curso' | 'siguiente' | 'terminada' | 'sin-hora'
 *   · sinClaseHoy: el horario dice que sí pero el calendario no (feriado,
 *     descanso): se muestra para que el maestro no lo busque
 */
export function clasesDeHoy({
  grupos = [],
  diasPorCurso = {},
  horasPorCurso = {},
  mesesDe,
  fechasDe,
  ahora = new Date(),
}) {
  const hoy = aISO(ahora)
  const dia = ahora.getDay()
  const minutos = ahora.getHours() * 60 + ahora.getMinutes()
  const items = []
  for (const curso of grupos) {
    const bloque =
      bloquesDeCurso({
        dias: diasPorCurso[curso.id] ?? [],
        horas: horasPorCurso[curso.id] ?? {},
        turno: curso.shift,
      }).find((b) => b.dia === dia) ?? null
    const tocaHoy = (fechasDe?.(curso) ?? []).includes(hoy)
    if (!bloque && !tocaHoy) continue
    let clase = null
    let mes = null
    for (const m of mesesDe?.(curso) ?? []) {
      const c = m.clases.find((x) => x.fecha === hoy)
      if (c) {
        clase = c
        mes = m
        break
      }
    }
    const inicio = aMinutos(bloque?.inicio)
    items.push({ curso, clase, mes, bloque, inicio, estado: estadoDelBloque(bloque, minutos), sinClaseHoy: !tocaHoy })
  }
  return items.sort((a, b) => (a.inicio ?? 1e9) - (b.inicio ?? 1e9))
}

/** El curso que conviene abrir primero: el que está en clase, o el siguiente. */
export const cursoDelMomento = (items = []) =>
  items.find((x) => x.estado === 'en-curso' && !x.sinClaseHoy) ??
  items.find((x) => x.estado === 'siguiente' && !x.sinClaseHoy) ??
  items.find((x) => !x.sinClaseHoy) ??
  null

/** La próxima clase después de hoy, para el día en que no hay ninguna. */
export function proximaClase({ grupos = [], fechasDe, ahora = new Date() }) {
  const hoy = aISO(ahora)
  let mejor = null
  for (const curso of grupos) {
    const fecha = (fechasDe?.(curso) ?? []).filter((f) => f > hoy).sort()[0]
    if (fecha && (!mejor || fecha < mejor.fecha)) mejor = { curso, fecha }
  }
  return mejor
}

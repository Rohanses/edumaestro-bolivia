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
    const fin = aMinutos(bloque?.fin)
    const estado =
      inicio === null
        ? 'sin-hora'
        : minutos < inicio
          ? 'siguiente'
          : fin !== null && minutos > fin
            ? 'terminada'
            : 'en-curso'
    items.push({ curso, clase, mes, bloque, inicio, estado, sinClaseHoy: !tocaHoy })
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

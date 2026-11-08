import { MAX_OPCIONES, MAX_PREGUNTAS, MIN_OPCIONES } from './hojaRespuestas.js'
import { criteriosDelPdc } from './cuadernoPDC.js'

/**
 * De qué trata una prueba según el PDC del maestro, y las preguntas sugeridas
 * que se ponen en su clave.
 *
 * POR QUÉ. La nota de una prueba ya iba sola al SABER del PDC (lib/pruebasBurbujas.js),
 * pero el editor de la clave no sabía qué estaba evaluando: el maestro escribía
 * las preguntas desde cero teniendo el plan en otra pantalla. El usuario pidió
 * (12-10-2026) preguntas «de acuerdo al plan que está trabajando el maestro»,
 * dentro del cuaderno y siempre editables.
 *
 * Una prueba evalúa lo avanzado HASTA su fecha en ese PDC: la de la semana 4
 * cubre las cuatro semanas, no sólo la última.
 */

const dentro = (tramo, fecha) =>
  tramo.fechas ? tramo.fechas.includes(fecha) : fecha >= tramo.desde && fecha <= tramo.hasta

/**
 * El PDC, la semana, los contenidos avanzados y los criterios de SABER que
 * corresponden a la fecha de una prueba.
 * @param planes  los planes del curso por trimestre: { [periodoId]: planDelTrimestre(...) }
 * @returns { num, semana, contenidos: [{ semana, titulo, descripcion }], criterios: [texto] } | null
 */
export function temaDeLaPrueba(planes, fecha) {
  for (const plan of Object.values(planes ?? {})) {
    const tramo = plan?.avance?.find((t) => dentro(t, fecha))
    if (!tramo?.tienePdc) continue
    const { num, semana } = tramo
    const vistos = new Set()
    const contenidos = []
    for (const t of plan.avance) {
      if (t.num !== num || t.semana > semana || !t.contenido || vistos.has(t.contenido)) continue
      vistos.add(t.contenido)
      contenidos.push({ semana: t.semana, titulo: t.contenido, descripcion: t.descripcion ?? '' })
    }
    const criterios = criteriosDelPdc(plan, num, 'saber').map((c) => c.texto)
    return { num, semana, contenidos, criterios }
  }
  return null
}

const limpio = (x) => String(x ?? '').trim()

/** Una pregunta sugerida que se puede imprimir y corregir, o null. */
function preguntaValida(q) {
  const texto = limpio(q?.texto)
  const opciones = (Array.isArray(q?.opciones) ? q.opciones : []).map(limpio)
  if (!texto || opciones.length < MIN_OPCIONES || opciones.length > MAX_OPCIONES) return null
  if (opciones.some((o) => !o) || new Set(opciones).size !== opciones.length) return null
  if (!Number.isInteger(q.correcta) || q.correcta < 0 || q.correcta >= opciones.length) return null
  // El dibujo del banco (EF) viaja con la pregunta: se imprime a su lado.
  return { texto, opciones, correcta: q.correcta, ...(q.dibujo ? { dibujo: q.dibujo } : {}) }
}

/**
 * Pone las preguntas sugeridas en la prueba. Reemplaza las que había: el
 * maestro lo pidió con un botón y las ve todas antes de imprimir. Una pregunta
 * con la respuesta fuera de las alternativas, o con alternativas repetidas, no
 * entra: una clave mal hecha pone notas mal hechas.
 * @returns la prueba nueva, o null si ninguna sugerida sirve
 */
export function ponerSugeridas(prueba, sugeridas) {
  const preguntas = (sugeridas ?? []).map(preguntaValida).filter(Boolean).slice(0, MAX_PREGUNTAS)
  if (!preguntas.length) return null
  const opciones = Math.max(...preguntas.map((p) => p.opciones.length))
  return { ...prueba, opciones, preguntas }
}

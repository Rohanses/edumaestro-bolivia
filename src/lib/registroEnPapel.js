import { PESOS } from './cuadernoPDC.js'

/**
 * Pasar el registro de papel a la plataforma: las notas por casilla.
 *
 * POR QUÉ. El usuario llevaba su registro en hojas bond (25-09-2026): la
 * asistencia de las clases pasadas, las notas de cada casilla del registro y,
 * dentro de una casilla, varias notas de actividades que luego promedia. Sin
 * una forma de pasarlo, el cuaderno empezaba en blanco a mitad de trimestre y
 * el registro oficial salía incompleto.
 *
 * Cada casilla guarda lo que el maestro ESCRIBIÓ («35 40 38»), no el promedio:
 * así puede corregir una nota suelta sin rehacer la cuenta, y el promedio se
 * calcula siempre igual. La asistencia no vive aquí: va a `marcas`, el mismo
 * lugar donde queda lo que se pasa en clase.
 *
 * casillas = { [cursoId]: { [periodoId]: { [claveEstudiante]: { [campo]: texto } } } }
 * campo    = 'participacion' | 'ser:0' | 'saber:3' | 'hacer:1' | 'auto'
 */

/** Casillas mínimas por dimensión: las mismas que imprime el registro oficial. */
export const MINIMOS = { ser: 2, saber: 5, hacer: 5 }

/** Sobre cuánto se califica cada campo. */
export const TOPES = {
  participacion: PESOS.ser,
  ser: PESOS.ser,
  saber: PESOS.saber,
  hacer: PESOS.hacer,
  auto: PESOS.autoevaluacion,
}

const redondear = (x) => Math.round(x + 1e-9)
const promedio = (lista) => lista.reduce((s, x) => s + x, 0) / lista.length

/** Cuántas casillas de criterio lleva cada dimensión, con o sin criterios del PDC. */
export function cuantasCasillas(criterios) {
  return Object.fromEntries(
    Object.entries(MINIMOS).map(([dim, min]) => [
      dim,
      Math.max(min, criterios?.[dim]?.length ?? 0),
    ]),
  )
}

/** El tope de un campo: 'saber:3' → 45. */
export const topeDe = (campo) => TOPES[String(campo).split(':')[0]] ?? null

/**
 * Las notas que hay en una casilla. Acepta una o varias, separadas por espacio,
 * punto y coma o barra, y la coma decimal («7,5»).
 */
export function leerNotas(texto) {
  const partes = String(texto ?? '')
    .trim()
    .split(/[\s;/|+]+/)
    .filter(Boolean)
  const notas = []
  const malas = []
  for (const p of partes) {
    const n = Number(p.replace(',', '.'))
    if (Number.isFinite(n)) notas.push(n)
    else malas.push(p)
  }
  return { notas, malas }
}

/** Qué está mal en una casilla, dicho para el maestro; '' si está bien. */
export function problemaDeCasilla(texto, campo) {
  const { notas, malas } = leerNotas(texto)
  const tope = topeDe(campo)
  if (malas.length) return `«${malas[0]}» no es una nota`
  const fuera = notas.find((n) => n < 0 || (tope !== null && n > tope))
  if (fuera !== undefined) return `${fuera} pasa de ${tope}`
  return ''
}

/** Lo que vale una casilla: el promedio de sus notas, o null si está vacía o mal escrita. */
export function valorDeCasilla(texto, campo) {
  if (problemaDeCasilla(texto, campo)) return null
  const { notas } = leerNotas(texto)
  return notas.length ? redondear(promedio(notas)) : null
}

/** Escribir (o borrar) una casilla sin tocar las demás. */
export function ponerCasilla(casillas, { cursoId, periodoId, clave, campo, texto }) {
  if (!cursoId || !periodoId || !clave || !campo) return casillas
  const curso = casillas?.[cursoId] ?? {}
  const periodo = curso[periodoId] ?? {}
  const suyas = { ...(periodo[clave] ?? {}) }
  // Sólo se recorta el inicio: el espacio del final es el que el maestro acaba
  // de escribir para poner la segunda nota («35 40»).
  const limpio = String(texto ?? '').replace(/^\s+/, '')
  if (limpio.trim()) suyas[campo] = limpio
  else delete suyas[campo]
  return {
    ...casillas,
    [cursoId]: { ...curso, [periodoId]: { ...periodo, [clave]: suyas } },
  }
}

/**
 * Junta lo que sale de las clases (notas de las guías, meses confirmados) con
 * lo que se pasó del papel, en la forma que imprime el registro oficial.
 *
 * Si una casilla tiene las dos cosas, el valor de las clases entra como una
 * nota más de esa casilla: las dos son notas del mismo criterio.
 *
 * @param auto       lo de `casillasDelRegistro` (o null)
 * @param manual     las casillas escritas de ESTE estudiante en ESTE periodo
 * @param asistencia la nota de asistencia sobre 10 (o null)
 */
export function combinarCasillas({ auto, manual, asistencia = null }) {
  const salida = {
    ser: {},
    saber: {},
    hacer: {},
    promedio: {},
    participacion: null,
    auto: null,
    nota: null,
  }
  for (const dim of ['ser', 'saber', 'hacer']) {
    const indices = new Set([
      ...Object.keys(auto?.[dim] ?? {}),
      ...Object.keys(manual ?? {})
        .filter((c) => c.startsWith(`${dim}:`))
        .map((c) => c.split(':')[1]),
    ])
    for (const k of indices) {
      const fracciones = []
      if (auto?.[dim]?.[k] !== null && auto?.[dim]?.[k] !== undefined)
        fracciones.push(auto[dim][k] / PESOS[dim])
      const campo = `${dim}:${k}`
      if (!problemaDeCasilla(manual?.[campo], campo)) {
        for (const n of leerNotas(manual?.[campo]).notas) fracciones.push(n / PESOS[dim])
      }
      if (fracciones.length) salida[dim][k] = redondear(promedio(fracciones) * PESOS[dim])
    }
  }
  salida.participacion = valorDeCasilla(manual?.participacion, 'participacion')
  salida.auto = valorDeCasilla(manual?.auto, 'auto')

  for (const dim of ['saber', 'hacer']) {
    const valores = Object.values(salida[dim])
    salida.promedio[dim] = valores.length ? redondear(promedio(valores)) : null
  }
  // El SER: asistencia, Participación (si el maestro la puso) y los criterios de
  // Ser de las clases. Antes exigía la Participación y, aunque el maestro hubiera
  // marcado el Ser de las 12 clases del trimestre, la nota trimestral salía en
  // blanco hasta escribirla a mano estudiante por estudiante (revisión del
  // 30-09-2026). La asistencia SOLA sigue sin bastar: a mitad de trimestre
  // ponía 10 en Ser a todo el curso.
  if (salida.participacion !== null || Object.keys(salida.ser).length) {
    const ser = [asistencia, salida.participacion, ...Object.values(salida.ser)].filter(
      (v) => v !== null && v !== undefined,
    )
    salida.promedio.ser = redondear(promedio(ser))
  } else salida.promedio.ser = null

  const { ser, saber, hacer } = salida.promedio
  if ([ser, saber, hacer, salida.auto].every((v) => v !== null))
    salida.nota = ser + saber + hacer + salida.auto
  return salida
}

/** ¿Hay algo escrito del papel en este curso y periodo? */
export const hayCasillas = (casillas, cursoId, periodoId) =>
  Object.values(casillas?.[cursoId]?.[periodoId] ?? {}).some((c) => Object.keys(c ?? {}).length)

/**
 * La ficha de autoevaluación (la de «Materiales del PDC») tiene 6 frases, 3 de
 * Ser y 3 de Decidir, con «Siempre / A veces / Aún no». Se cuenta 2 por cada
 * «Siempre» y 1 por cada «A veces» (de 0 a 12) y se lleva a los 5 puntos de la
 * autoevaluación (RM 0001/2026, Art. 29).
 */
export const PUNTOS_FICHA = 12
export const autoevaluacionDesdeFicha = (puntos) => {
  const p = Math.max(0, Math.min(PUNTOS_FICHA, Number(puntos) || 0))
  return Math.round((p * 5) / PUNTOS_FICHA + 1e-9)
}

/** La tabla para el maestro: qué nota sobre 5 da cada suma de la ficha. */
export function tablaFicha() {
  const tramos = []
  for (let p = 0; p <= PUNTOS_FICHA; p++) {
    const nota = autoevaluacionDesdeFicha(p)
    const ultimo = tramos.at(-1)
    if (ultimo?.nota === nota) ultimo.hasta = p
    else tramos.push({ nota, desde: p, hasta: p })
  }
  return tramos.reverse()
}

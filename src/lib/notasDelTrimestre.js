import { esMarca } from './asistenciaCuaderno.js'
import { PESOS, puntajeAsistencia, valoracionCualitativa } from './cuadernoPDC.js'
import { casillasDelRegistro } from './notasDeClase.js'
import { combinarCasillas } from './registroEnPapel.js'

/**
 * Las notas del trimestre de un curso, para VERLAS en el cuaderno sin
 * descargar nada: la de cada PDC (mes), la trimestral y la autoevaluación.
 *
 * POR QUÉ. El usuario lo pidió (30-09-2026): las evaluaciones son por PDC,
 * una por mes, y la autoevaluación es trimestral; y todo eso hay que poder
 * mirarlo desde el cuaderno. Hasta ahora la nota trimestral sólo existía dentro
 * del PDF o del Excel descargado.
 *
 *   · La nota TRIMESTRAL es la del registro oficial: sólo con los PDC
 *     confirmados (cierre del PDC) más lo del papel, y la misma cuenta que el
 *     PDF y el Excel (`combinarCasillas`).
 *   · La nota de cada PDC es para seguir el proceso: se ve aunque el PDC no esté
 *     confirmado, marcada como provisional. Va sobre 100 con Ser, Saber y Hacer
 *     (95 puntos): la autoevaluación es del trimestre, no del PDC.
 *   · Menos de 51 en un PDC → reforzamiento en el siguiente (RM 0001/2026,
 *     Art. 50: recuperación y reforzamiento, no puntos extra).
 */
export const APROBACION = 51
const redondear = (x) => Math.round(x + 1e-9)

/** La nota de UN PDC sobre 100 (Ser + Saber + Hacer escalado); null si falta algo. */
export function notaDelPdc(promedio) {
  const { ser, saber, hacer } = promedio ?? {}
  if ([ser, saber, hacer].some((v) => v === null || v === undefined)) return null
  return redondear(((ser + saber + hacer) * 100) / (PESOS.ser + PESOS.saber + PESOS.hacer))
}

/**
 * @param clases     las de `clasesDelPeriodo` del curso en el periodo (con trabajos)
 * @param fechas     las fechas de clase del curso en el periodo (asistencia)
 * @param manual     casillas[curso][periodo] (lo del papel, con la autoevaluación)
 * @param confirmado (clase) → ¿su PDC está confirmado?
 */
export function notasDelTrimestre({
  curso,
  clases = [],
  fechas = [],
  notasCurso,
  marcasCurso,
  manual = {},
  confirmado = () => true,
  claveDe,
}) {
  const nums = [...new Set(clases.map((c) => c.num).filter(Boolean))].sort()
  const pdcs = nums.map((num) => ({
    num,
    confirmado: clases.filter((c) => c.num === num).every((c) => confirmado(c)),
  }))

  const filas = (curso?.students ?? []).map((s, i) => {
    const clave = claveDe(s, curso)
    const marcas = fechas.map((f) => marcasCurso?.[f]?.[clave]).filter(esMarca)
    const asistencia = marcas.length
      ? puntajeAsistencia({
          clases: marcas.length,
          faltas: marcas.filter((m) => m === 'F').length,
          retrasos: marcas.filter((m) => m === 'R').length,
        })
      : null

    const porPdc = nums.map((num) => {
      const c = casillasDelRegistro({
        notasCurso,
        clave,
        clases: clases.filter((x) => x.num === num),
      })
      const nota = notaDelPdc(c.promedio)
      return { num, ...c.promedio, nota, refuerzo: nota !== null && nota < APROBACION }
    })

    const oficial = combinarCasillas({
      auto: clases.length ? casillasDelRegistro({ notasCurso, clave, clases, confirmado }) : null,
      manual: manual?.[clave],
      asistencia,
    })
    const faltan = [
      oficial.promedio.ser === null && 'Ser',
      oficial.promedio.saber === null && 'Saber',
      oficial.promedio.hacer === null && 'Hacer',
      oficial.auto === null && 'autoevaluación',
    ].filter(Boolean)

    return {
      numero: i + 1,
      nombre: s.name,
      clave,
      asistencia,
      porPdc,
      ser: oficial.promedio.ser,
      saber: oficial.promedio.saber,
      hacer: oficial.promedio.hacer,
      auto: oficial.auto,
      nota: oficial.nota,
      valoracion: valoracionCualitativa(oficial.nota),
      faltan,
    }
  })

  const conNota = filas.filter((f) => f.nota !== null)
  return {
    pdcs,
    filas,
    resumen: {
      estudiantes: filas.length,
      conNota: conNota.length,
      promedio: conNota.length
        ? redondear(conNota.reduce((t, f) => t + f.nota, 0) / conNota.length)
        : null,
      debajo: conNota.filter((f) => f.nota < APROBACION).length,
      sinAutoevaluacion: filas.filter((f) => f.auto === null).length,
      refuerzoPorPdc: Object.fromEntries(
        nums.map((num) => [
          num,
          filas.filter((f) => f.porPdc.find((p) => p.num === num)?.refuerzo).map((f) => f.nombre),
        ]),
      ),
    },
  }
}

/** Las filas de cada filtro de «Notas del trimestre»: el mismo criterio que los números de `resumen`. */
export function filtrarFilas(filas, filtro) {
  if (filtro === 'debajo')
    return filas.filter((f) => f.nota !== null && f.nota !== undefined && f.nota < APROBACION)
  if (filtro === 'faltan') return filas.filter((f) => f.auto === null || f.auto === undefined)
  return filas
}

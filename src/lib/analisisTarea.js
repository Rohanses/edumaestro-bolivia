import { MIN_PASOS_TAREA, VERBOS_NO_OBSERVABLES } from '../constants/analisisTarea.js'
import { NIVEL_INDEPENDIENTE, SIN_OPORTUNIDAD } from '../constants/evaluacionEspecial.js'
import { criterioVacio, esNivelApoyoValido, etiquetaApoyo } from './evaluacionEspecial.js'

/**
 * Reglas del ANÁLISIS DE TAREA POR PASOS (Modalidad Directa).
 *
 * La idea que sostiene todo el módulo: una rutina se domina cuando se dominan
 * TODOS sus pasos. Por eso el apoyo de la rutina completa es el del paso que
 * más ayuda necesita —no el promedio—: si un solo paso lleva ayuda física
 * total, el estudiante no realiza la rutina solo, por más que los otros ocho
 * le salgan sin ayuda. Promediar apoyos produciría el A.O.S.A. sin sustento
 * que la R.M. 0186/2024 prohíbe.
 *
 * Todo lo que no contradice la norma avisa sin bloquear: la maestra está
 * redactando, no rindiendo un examen.
 */

/** Paso vacío de una rutina. */
export const pasoVacio = () => ({ paso: '', nivelApoyo: SIN_OPORTUNIDAD, observacion: '' })

/** Rutina vacía, con los primeros pasos ya listos para escribir. */
export const tareaVacia = (tarea = '') => ({
  tarea,
  pasos: Array.from({ length: MIN_PASOS_TAREA }, pasoVacio),
})

/** Rutina a partir de una sugerencia de `RUTINAS_SUGERIDAS` (un clic). */
export const tareaDesdeRutina = (rutina) => ({
  tarea: rutina.tarea,
  pasos: (rutina.pasos ?? []).map((paso) => ({ ...pasoVacio(), paso })),
})

/** Pasos realmente escritos: los vacíos no cuentan para nada. */
export const pasosConContenido = (tarea) =>
  (tarea?.pasos ?? []).filter((p) => String(p?.paso ?? '').trim())

/**
 * Apoyo de la rutina completa: el del paso que más ayuda necesita.
 * Devuelve `SIN_OPORTUNIDAD` mientras no se haya observado ningún paso.
 */
export function nivelApoyoDeTarea(tarea) {
  const niveles = pasosConContenido(tarea)
    .map((p) => p.nivelApoyo)
    .filter(esNivelApoyoValido)
  if (niveles.length === 0) return SIN_OPORTUNIDAD
  return Math.max(...niveles)
}

/**
 * Avance de la cadena: cuántos pasos hace sin ayuda, cuántos se observaron y
 * cuántos tiene la rutina. Los tres números juntos, porque «5 independientes»
 * significa cosas distintas si se observaron 5 pasos o 9.
 */
export function avanceDeTarea(tarea) {
  const pasos = pasosConContenido(tarea)
  const observados = pasos.filter((p) => esNivelApoyoValido(p.nivelApoyo))
  return {
    total: pasos.length,
    observados: observados.length,
    independientes: observados.filter((p) => p.nivelApoyo === NIVEL_INDEPENDIENTE).length,
  }
}

/**
 * Paso donde enseñar: el primero que necesita el apoyo más intenso de la
 * cadena. Es lo que convierte el registro en plan — sin esto el análisis sólo
 * describe. Devuelve null si todavía no hay nada observado o si ya es
 * independiente en todo.
 */
export function pasoCritico(tarea) {
  const nivel = nivelApoyoDeTarea(tarea)
  if (!esNivelApoyoValido(nivel) || nivel === NIVEL_INDEPENDIENTE) return null
  const pasos = pasosConContenido(tarea)
  const indice = pasos.findIndex((p) => p.nivelApoyo === nivel)
  return { numero: indice + 1, paso: pasos[indice].paso, nivelApoyo: nivel }
}

/** Primera palabra del paso, en minúscula y sin tildes. */
const primeraPalabra = (texto) =>
  String(texto ?? '')
    .trim()
    .split(/\s+/)[0]
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-zñ]/g, '')

/** ¿El paso describe algo que se ve hacer? */
export const esPasoObservable = (paso) => !VERBOS_NO_OBSERVABLES.includes(primeraPalabra(paso))

/**
 * Observaciones del bloque, en el formato del resto de la app:
 * { tipo: 'error' | 'aviso', mensaje, indice } — `indice` es la rutina, para
 * mostrar cada observación junto a la suya.
 */
export function validarAnalisisTarea(analisis = []) {
  const obs = []

  analisis.forEach((t, indice) => {
    const nombre = String(t?.tarea ?? '').trim()
    const pasos = pasosConContenido(t)
    if (!nombre && pasos.length === 0) return

    const como = nombre ? `«${nombre}»` : `la rutina ${indice + 1}`

    if (pasos.length === 0) {
      obs.push({
        tipo: 'error',
        indice,
        mensaje: `${como} no tiene pasos. Un análisis de tarea sin pasos no dice dónde está la dificultad: escríbelos o quita la rutina.`,
      })
      return
    }

    if (!nombre) {
      obs.push({
        tipo: 'aviso',
        indice,
        mensaje: `La rutina ${indice + 1} tiene pasos pero no nombre. Ponle el de la rutina real: «Lavado de manos», «Ponerse la chompa».`,
      })
    }

    if (pasos.length < MIN_PASOS_TAREA) {
      obs.push({
        tipo: 'aviso',
        indice,
        mensaje: `${como} tiene ${pasos.length} ${pasos.length === 1 ? 'paso' : 'pasos'}. Con menos de ${MIN_PASOS_TAREA} no se ve en qué punto aparece la dificultad ni se puede retirar la ayuda por partes.`,
      })
    }

    pasos.forEach((p, i) => {
      if (esPasoObservable(p.paso)) return
      obs.push({
        tipo: 'aviso',
        indice,
        mensaje: `Paso ${i + 1} de ${como}: «${primeraPalabra(p.paso)}» no se observa. Escribe la acción que se ve hacer.`,
      })
    })

    const { total, observados, independientes } = avanceDeTarea(t)
    if (observados > 0 && observados < total) {
      obs.push({
        tipo: 'aviso',
        indice,
        mensaje: `${como}: ${total - observados} de ${total} pasos sin observar todavía. Regístralos en la rutina real antes de decidir el indicador.`,
      })
    }

    // Un análisis donde todos los pasos llevan la misma ayuda no está
    // analizando: la cadena entera se registró de un vistazo.
    const niveles = new Set(
      pasos.filter((p) => esNivelApoyoValido(p.nivelApoyo)).map((p) => p.nivelApoyo),
    )
    if (total >= MIN_PASOS_TAREA && observados === total && niveles.size === 1 && independientes === 0) {
      obs.push({
        tipo: 'aviso',
        indice,
        mensaje: `Todos los pasos de ${como} llevan el mismo apoyo (${etiquetaApoyo([...niveles][0]).toLowerCase()}). Revisa paso por paso: el análisis sirve para ubicar dónde está la dificultad.`,
      })
    }
  })

  return obs
}

/**
 * Criterio de evaluación cualitativa derivado de la rutina, para no volver a
 * teclear lo mismo en el otro bloque. Deja el indicador VACÍO a propósito: lo
 * registra quien observó, con la escala y la generalización a la vista.
 */
export function criterioDesdeTarea(tarea) {
  const nombre = String(tarea?.tarea ?? '').trim()
  const { total, observados } = avanceDeTarea(tarea)
  return {
    ...criterioVacio(),
    criterio: nombre ? `Completa la secuencia de ${nombre.toLowerCase()}` : '',
    dimension: 'Hacer',
    nivelApoyo: nivelApoyoDeTarea(tarea),
    // Sólo se completó la cadena si se observó cada paso: con pasos sin
    // observar no hay rutina lograda, hay rutina a medio registrar.
    logrado: total > 0 && observados === total,
    instrumento: 'Análisis de tarea por pasos',
  }
}

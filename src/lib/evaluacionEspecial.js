import {
  CODIGOS_INDICADOR,
  ESCALA_APOYOS,
  MIN_CONTEXTOS_GENERALIZACION,
  MIN_PERSONAS_GENERALIZACION,
  NIVEL_INDEPENDIENTE,
  SIN_OPORTUNIDAD,
} from '../constants/evaluacionEspecial.js'

/**
 * Reglas de la evaluación cualitativa de Educación Especial, Modalidad Directa.
 *
 * Existen porque los tres códigos oficiales (N.A.O. / A.O.C.A. / A.O.S.A.) no
 * son etiquetas que el maestro elija a criterio: dependen del apoyo registrado
 * y de la generalización comprobada. La regla que más se incumple es que
 * A.O.S.A. NO puede salir de una ejecución aislada — el reglamento exige
 * dominio en distintos momentos, con distintas personas y en distintas
 * situaciones.
 *
 * Nada de esto reemplaza el juicio del maestro: `indicadorSugerido` propone y
 * `motivoDelIndicador` explica, pero el registro final lo decide la persona que
 * observó. Lo que sí hace es impedir que un A.O.S.A. quede sin sustento.
 */

/** ¿El nivel es un valor válido de la escala (0..6)? `N/O` no lo es. */
export function esNivelApoyoValido(nivel) {
  return ESCALA_APOYOS.some((e) => e.nivel === nivel)
}

/** Etiqueta legible de un nivel de apoyo, incluido «no hubo oportunidad». */
export function etiquetaApoyo(nivel) {
  if (nivel === SIN_OPORTUNIDAD) return 'No hubo oportunidad de observar'
  return ESCALA_APOYOS.find((e) => e.nivel === nivel)?.etiqueta ?? ''
}

/**
 * ¿La habilidad está generalizada? Debe haberse demostrado en al menos dos
 * ambientes Y con al menos dos personas distintas.
 */
export function estaGeneralizada({ contextos = 0, personas = 0 } = {}) {
  return (
    Number(contextos) >= MIN_CONTEXTOS_GENERALIZACION &&
    Number(personas) >= MIN_PERSONAS_GENERALIZACION
  )
}

/**
 * Indicador cualitativo que corresponde a lo observado.
 *
 *   · logrado = false            → N.A.O.
 *   · con apoyo (nivel 1..6)     → A.O.C.A.
 *   · independiente SIN generalizar → A.O.C.A., no A.O.S.A.: una ejecución
 *     aislada no acredita dominio, por más que haya sido sin ayuda.
 *   · independiente y generalizado  → A.O.S.A.
 *
 * Devuelve null cuando no hubo oportunidad de observar: forzar un código sobre
 * una observación inexistente es peor que dejarlo pendiente.
 */
export function indicadorSugerido({
  logrado = false,
  nivelApoyo = SIN_OPORTUNIDAD,
  contextos = 0,
  personas = 0,
} = {}) {
  if (nivelApoyo === SIN_OPORTUNIDAD) return null
  if (!logrado) return 'N.A.O.'
  if (!esNivelApoyoValido(nivelApoyo)) return null
  if (nivelApoyo > NIVEL_INDEPENDIENTE) return 'A.O.C.A.'
  return estaGeneralizada({ contextos, personas }) ? 'A.O.S.A.' : 'A.O.C.A.'
}

/** Explicación en una línea de por qué corresponde ese indicador. */
export function motivoDelIndicador({
  logrado = false,
  nivelApoyo = SIN_OPORTUNIDAD,
  contextos = 0,
  personas = 0,
} = {}) {
  if (nivelApoyo === SIN_OPORTUNIDAD) return 'Sin oportunidad de observar: queda pendiente.'
  if (!logrado) return 'No alcanzó el objetivo: revisa apoyos, materiales, tiempo o metodología.'
  if (esNivelApoyoValido(nivelApoyo) && nivelApoyo > NIVEL_INDEPENDIENTE) {
    return `Lo logra con apoyo: ${etiquetaApoyo(nivelApoyo).toLowerCase()}. Registra su retirada gradual.`
  }
  if (!estaGeneralizada({ contextos, personas })) {
    return `Lo hizo sin apoyo, pero falta generalizar: se necesitan ${MIN_CONTEXTOS_GENERALIZACION} ambientes y ${MIN_PERSONAS_GENERALIZACION} personas (van ${contextos} y ${personas}).`
  }
  return 'Sin apoyo y generalizado en distintos ambientes y personas.'
}

/**
 * Observaciones de calidad del bloque de evaluación, en el mismo formato que
 * usa el resto de la app: { tipo: 'error' | 'aviso', mensaje }.
 *
 * Sólo es 'error' lo que contradice la norma; lo demás avisa sin bloquear, para
 * no trabar a la maestra por un plan que todavía está redactando.
 */
export function validarEvaluacionEspecial({ lineaBase = [], criterios = [] } = {}) {
  const obs = []

  const conLinea = lineaBase.filter((l) => String(l?.registro ?? '').trim())
  if (conLinea.length === 0) {
    obs.push({
      tipo: 'aviso',
      mensaje:
        'Sin línea de base no hay contra qué comparar el avance. Obsérvala en rutinas reales los primeros días, antes de planificar.',
    })
  }

  criterios.forEach((c, i) => {
    const n = i + 1
    if (!String(c?.criterio ?? '').trim()) return

    // El caso que la norma prohíbe expresamente.
    if (
      c.indicador === 'A.O.S.A.' &&
      !estaGeneralizada({ contextos: c.contextos, personas: c.personas })
    ) {
      obs.push({
        tipo: 'error',
        mensaje: `Criterio ${n}: no se puede registrar A.O.S.A. sin generalización. El reglamento exige demostrarlo en ${MIN_CONTEXTOS_GENERALIZACION} ambientes y con ${MIN_PERSONAS_GENERALIZACION} personas.`,
      })
    }

    // A.O.C.A. sin decir cuál apoyo es un código que no informa nada.
    if (c.indicador === 'A.O.C.A.' && c.nivelApoyo === NIVEL_INDEPENDIENTE) {
      obs.push({
        tipo: 'aviso',
        mensaje: `Criterio ${n}: marcaste A.O.C.A. pero el apoyo dice «independiente». Describe cuál apoyo necesita.`,
      })
    }

    if (c.indicador && !CODIGOS_INDICADOR.includes(c.indicador)) {
      obs.push({
        tipo: 'error',
        mensaje: `Criterio ${n}: «${c.indicador}» no es un indicador válido de Modalidad Directa. Usa N.A.O., A.O.C.A. o A.O.S.A.`,
      })
    }
  })

  return obs
}

/** Fila vacía de línea de base, con la pregunta de observación ya puesta. */
export const lineaBaseVacia = (habilidades) =>
  habilidades.map((h) => ({ id: h.id, habilidad: h.habilidad, pregunta: h.pregunta, registro: '' }))

/** Criterio de evaluación vacío. */
export const criterioVacio = () => ({
  criterio: '',
  dimension: 'Hacer',
  contextos: 0,
  personas: 0,
  nivelApoyo: SIN_OPORTUNIDAD,
  logrado: false,
  indicador: '',
  instrumento: '',
})

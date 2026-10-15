/**
 * Generación de instrumentos de evaluación a partir del PDC (funciones puras,
 * testeables). La evaluación se DERIVA de los criterios SER/SABER/HACER del PDC,
 * por lo que queda coherente con la planificación por construcción.
 */

export const NIVELES_RUBRICA = ['En desarrollo', 'Logrado', 'Destacado']
export const VALORACION_COTEJO = ['Sí', 'En proceso', 'No']

export const DIMENSIONES = [
  { key: 'ser', etiqueta: 'SER' },
  { key: 'saber', etiqueta: 'SABER' },
  { key: 'hacer', etiqueta: 'HACER' },
]

export const FORMATOS = {
  rubrica: { etiqueta: 'Rúbrica', escala: NIVELES_RUBRICA },
  cotejo: { etiqueta: 'Lista de cotejo', escala: VALORACION_COTEJO },
}

// ── Ponderación oficial 2026 (RM 0001/2026, Art. 29) ────────────────
// El maestro valora Ser/Saber/Hacer (95) y la autoevaluación aporta 5. Total 100.
export const PONDERACION_2026 = [
  { key: 'ser', etiqueta: 'Ser', puntos: 10 },
  { key: 'saber', etiqueta: 'Saber', puntos: 45 },
  { key: 'hacer', etiqueta: 'Hacer', puntos: 40 },
  { key: 'autoevaluacion', etiqueta: 'Autoevaluación', puntos: 5 },
]
export const PUNTOS_TOTALES = PONDERACION_2026.reduce((a, d) => a + d.puntos, 0)
export const puntosDe = (key) => PONDERACION_2026.find((d) => d.key === key)?.puntos ?? null

// ── Autoevaluación del estudiante ───────────────────────────────────
// Paralela al trimestre, vale 5 pts. La RM 0001/2026 (Art. 29 II) la pone en su
// propia columna, aparte de las dimensiones Ser · Saber · Hacer: en la gestión
// 2026 Regular NO trabaja el Decidir. El Reglamento anterior la orientaba al «Ser
// y Decidir»; la norma más nueva manda, así que las frases se agrupan por lo que
// el estudiante mira de sí mismo —convivencia y participación—, sin rotular una
// dimensión que ya no existe.
export const ESCALA_AUTOEVAL = ['Siempre', 'A veces', 'Aún no']
export const ASPECTOS_AUTOEVAL = ['Convivencia', 'Participación']
export const AUTOEVALUACION_INDICADORES = {
  convivencia: [
    'Practico el respeto, la responsabilidad y la solidaridad.',
    'Cuido los materiales y a mis compañeros como bienes de la comunidad.',
    'Demuestro mis valores y espiritualidad en la convivencia.',
  ],
  participacion: [
    'Participo y aporto en las actividades de mi comunidad.',
    'Pienso de forma crítica y propongo mejoras a mi realidad.',
    'Tomo decisiones con responsabilidad y sentido comunitario.',
  ],
}

/**
 * Las de Educación Física, en lo que el estudiante vive en la cancha. Las
 * generales («Pienso de forma crítica y propongo mejoras a mi realidad») no le
 * dicen nada a un niño de 4° después de un partido (revisión del 30-09-2026).
 * Siguen siendo 3 de convivencia y 3 de participación: la cuenta de la ficha (12 → 5) no cambia.
 */
export const AUTOEVALUACION_EF = {
  convivencia: [
    'Respeto las reglas y a mis compañeros, gane o pierda.',
    'Ayudo a mis compañeros y trabajo en equipo.',
    'Cuido mi cuerpo: caliento, tomo agua y aviso si algo me duele.',
  ],
  participacion: [
    'Participo en todas las actividades, aunque me cuesten.',
    'Cuido y ordeno el material deportivo sin que me lo pidan.',
    'Hago actividad física también fuera de la escuela.',
  ],
}
const ES_EF = /educaci[oó]n f[ií]sica|deport/i

/** Filas del instrumento de autoevaluación (convivencia + participación) con la escala; propias del área si las hay. */
export function indicadoresAutoevaluacion(area = '') {
  const fuente = ES_EF.test(String(area ?? '')) ? AUTOEVALUACION_EF : AUTOEVALUACION_INDICADORES
  return [
    ...fuente.convivencia.map((texto) => ({ dimension: ASPECTOS_AUTOEVAL[0], texto })),
    ...fuente.participacion.map((texto) => ({ dimension: ASPECTOS_AUTOEVAL[1], texto })),
  ]
}

// ── Evaluación diagnóstica de inicio (formato 2026) ─────────────────
export const INSTRUMENTOS_DIAGNOSTICOS = [
  'Observación',
  'Cuestionario',
  'Entrevista',
  'Prueba escrita',
]
const DIAGNOSTICO_TEXTOS = {
  justificacion:
    'Identifica los saberes y conocimientos previos del grupo para ajustar la planificación a su punto de partida real, y prever las adaptaciones necesarias según las características y necesidades de las y los estudiantes.',
  objetivo:
    'Analizar la situación de cada estudiante respecto a los saberes y conocimientos que posee antes de iniciar el proceso de enseñanza y aprendizaje, para conocer los puntos de partida y adecuar los procesos.',
}

/**
 * Arma el plan de evaluación diagnóstica de inicio a partir del PDC: por cada
 * área del plan genera una fila (capacidad a diagnosticar = sus temas u objetivo)
 * con el campo/área de saberes y un instrumento sugerido.
 */
export function planDiagnostico(pdc) {
  const areas = areasDePDC(pdc)
  const filas = areas.map((a, i) => {
    const temas = (a.temas ?? []).map((t) => t.titulo).filter(Boolean)
    const capacidad = temas.length > 0 ? temas.join('; ') : a.objetivoAprendizaje || a.area
    return {
      capacidad,
      area: a.area,
      instrumento: INSTRUMENTOS_DIAGNOSTICOS[i % INSTRUMENTOS_DIAGNOSTICOS.length],
    }
  })
  return { ...DIAGNOSTICO_TEXTOS, filas }
}

const criteriosVacios = () => ({ ser: [], saber: [], hacer: [] })

/**
 * Normaliza un PDC (fila guardada o datos del editor) a [{ area, criterios }].
 * Soporta multi-área (pdc_areas / areas) y el formato plano (area + criterios).
 */
export function areasDePDC(pdc) {
  if (!pdc) return []
  const fuente =
    (Array.isArray(pdc.pdc_areas) && pdc.pdc_areas.length > 0 && pdc.pdc_areas) ||
    (Array.isArray(pdc.areas) && pdc.areas.length > 0 && pdc.areas) ||
    null
  if (fuente) {
    // Spread para preservar campos extra (temas, objetivoAprendizaje) que usa el
    // diagnóstico; area y criterios quedan garantizados con defaults.
    return fuente.map((a) => ({
      ...a,
      area: a.area ?? '',
      criterios: a.criterios ?? criteriosVacios(),
    }))
  }
  return [
    {
      area: pdc.area ?? '',
      objetivoAprendizaje: pdc.objetivoAprendizaje,
      criterios: pdc.criterios ?? criteriosVacios(),
    },
  ]
}

/** Aplana los criterios de un área en filas [{ dimension, texto }] (los indicadores). */
export function indicadoresDeArea(area) {
  const c = area?.criterios ?? {}
  return DIMENSIONES.flatMap((d) =>
    (Array.isArray(c[d.key]) ? c[d.key] : []).map((texto) => ({ dimension: d.etiqueta, texto })),
  )
}

/** ¿El PDC tiene al menos un criterio para generar evaluación? */
export function tieneCriterios(areas) {
  return (areas ?? []).some((a) => indicadoresDeArea(a).length > 0)
}

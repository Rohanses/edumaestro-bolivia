/**
 * La Estrategia Nacional guardada en la cuenta del maestro (dueño, 19-10-2026,
 * opción A del reporte de diciembre).
 *
 * POR QUÉ. Las marcas de la Ruta de refuerzo vivían sólo en el celular: el
 * respaldo del Cuaderno es un interruptor apagado (lleva nombres y RUDE) y casi
 * nadie lo enciende. Quien cambiaba de celular perdía el diagnóstico, y el
 * reporte del 1 al 4 de diciembre salía vacío.
 *
 * QUÉ SUBE. Sólo las marcas y lo que el maestro escribe de la experiencia. Cada
 * estudiante va por el resumen SHA-256 de su clave (`codigoDeEstudiante`, el
 * mismo del QR), nunca con su nombre ni su RUDE. En otro equipo, al cargar la
 * misma lista, el resumen vuelve a dar la misma clave y cada marca encuentra a
 * su estudiante; un estudiante que no está en la lista se queda en la nube sin
 * tocar el Cuaderno.
 *
 *   datos = { periodos: { [periodoId]: { [hash]: { [`${momento}:${indId}`]: 'N'|'P'|'L' } } },
 *             experiencia: { [periodoId]: { funciono, dificultades, practica, sigue } } }
 */

/** Las preguntas de la parte cualitativa que pide el Ministerio para diciembre. */
export const PREGUNTAS_EXPERIENCIA = [
  {
    id: 'funciono',
    titulo: '¿Qué funcionó mejor?',
    ayudas: [
      'Las estaciones en grupos pequeños',
      'El material concreto',
      'El trabajo con las familias',
    ],
  },
  {
    id: 'dificultades',
    titulo: '¿Qué dificultades hubo?',
    ayudas: ['Poco tiempo en el horario', 'Inasistencia', 'Faltó material'],
  },
  {
    id: 'practica',
    titulo: 'Una buena práctica para compartir',
    ayudas: [],
  },
  {
    id: 'sigue',
    titulo: '¿Qué sigue con los que aún necesitan apoyo?',
    ayudas: ['Retomarlo en el diagnóstico del próximo año', 'Seguir con actividades en casa'],
  },
]

// La experiencia vive dentro de `refuerzo` bajo una llave que ningún curso
// puede tener, para viajar con el Cuaderno (respaldo, otro equipo, editar la
// lista) sin otro estado más que cablear.
const EXP = '_experiencia'

export const MAX_EXPERIENCIA = 1200

export function experienciaDe(refuerzo, cursoId, periodoId) {
  return refuerzo?.[EXP]?.[cursoId]?.[periodoId] ?? {}
}

export function ponerExperiencia(refuerzo, { cursoId, periodoId, id, texto }) {
  const todas = refuerzo?.[EXP] ?? {}
  const delCurso = todas[cursoId] ?? {}
  const delPeriodo = { ...(delCurso[periodoId] ?? {}) }
  const limpio = String(texto ?? '').slice(0, MAX_EXPERIENCIA)
  if (limpio.trim()) delPeriodo[id] = limpio
  else delete delPeriodo[id]
  return {
    ...(refuerzo ?? {}),
    [EXP]: { ...todas, [cursoId]: { ...delCurso, [periodoId]: delPeriodo } },
  }
}

const sinVacios = (o) =>
  Object.fromEntries(Object.entries(o ?? {}).filter(([, v]) => v && Object.keys(v).length))

/**
 * Lo que sube de un curso. `hashDe`: clave del estudiante → su resumen.
 * Una clave sin resumen (el estudiante ya no está en la lista) no sube: no hay
 * con qué reconocerlo después sin mandar su nombre.
 */
export function aNube(refuerzo, cursoId, hashDe) {
  const periodos = {}
  for (const [periodoId, delPeriodo] of Object.entries(refuerzo?.[cursoId] ?? {})) {
    const fila = {}
    for (const [clave, marcas] of Object.entries(delPeriodo ?? {})) {
      const h = hashDe.get(clave)
      if (h && marcas && Object.keys(marcas).length) fila[h] = marcas
    }
    if (Object.keys(fila).length) periodos[periodoId] = fila
  }
  const experiencia = sinVacios(refuerzo?.[EXP]?.[cursoId])
  if (!Object.keys(periodos).length && !Object.keys(experiencia).length) return null
  return { periodos, experiencia }
}

/**
 * Junta lo de la nube con lo del equipo. `claveDe`: resumen → clave. Lo del
 * equipo gana marca por marca (es lo último que tocó el maestro aquí); la nube
 * sólo llena lo que falta.
 */
export function fusionar(refuerzo, cursoId, datos, claveDe) {
  if (!datos) return refuerzo
  let cambio = false
  const delCurso = { ...(refuerzo?.[cursoId] ?? {}) }
  for (const [periodoId, fila] of Object.entries(datos.periodos ?? {})) {
    const delPeriodo = { ...(delCurso[periodoId] ?? {}) }
    for (const [h, marcas] of Object.entries(fila ?? {})) {
      const clave = claveDe.get(h)
      if (!clave) continue
      const aqui = delPeriodo[clave] ?? {}
      const juntas = { ...marcas, ...aqui }
      if (Object.keys(juntas).length !== Object.keys(aqui).length) {
        delPeriodo[clave] = juntas
        cambio = true
      }
    }
    delCurso[periodoId] = delPeriodo
  }
  const todas = refuerzo?.[EXP] ?? {}
  const expCurso = { ...(todas[cursoId] ?? {}) }
  for (const [periodoId, respuestas] of Object.entries(datos.experiencia ?? {})) {
    const aqui = expCurso[periodoId] ?? {}
    const juntas = { ...respuestas, ...aqui }
    if (Object.keys(juntas).length !== Object.keys(aqui).length) {
      expCurso[periodoId] = juntas
      cambio = true
    }
  }
  if (!cambio) return refuerzo
  return { ...(refuerzo ?? {}), [cursoId]: delCurso, [EXP]: { ...todas, [cursoId]: expCurso } }
}

/** Lo que el director o el maestro reconocen del curso sin abrir el Cuaderno. */
export function metaDelCurso(curso, area = '') {
  return {
    nivel: curso?.level ?? '',
    grado: curso?.grade ?? '',
    paralelo: curso?.parallel ?? '',
    area,
    estudiantes: curso?.students?.length ?? 0,
  }
}

/**
 * Frase del informe para un indicador: lo que cambió dicho con cantidades de
 * estudiantes. El dueño pidió quitar las barras de porcentaje (19-10-2026).
 */
export function fraseDelCambio(inicio, cierre, niveles) {
  const [bajo] = niveles
  const alto = niveles.at(-1)
  const marcadosInicio = niveles.reduce((t, n) => t + inicio[n], 0)
  const marcadosCierre = niveles.reduce((t, n) => t + cierre[n], 0)
  if (!marcadosCierre) return 'Todavía sin marcas de cierre.'
  if (!marcadosInicio) return `Al cierre lo logran ${cierre[alto]}.`
  return `De ${inicio[bajo]} que no lo lograban, quedan ${cierre[bajo]}. Lo logran ${cierre[alto]} (antes ${inicio[alto]}).`
}

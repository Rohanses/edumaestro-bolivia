/**
 * Trabajos y presentaciones que el maestro calificó a mano: una exposición, una
 * maqueta, un trabajo práctico entregado.
 *
 * POR QUÉ. El usuario lo pidió (30-09-2026): le gusta lo automático, pero lo
 * que anotó en papel también tiene que entrar al cuaderno, de forma sencilla.
 * Las clases traían sus casillas (las de la guía o el catálogo) y no había
 * dónde poner «Exposición de la maqueta, 16 sobre 20».
 *
 * Un trabajo es una casilla más de la clase de su fecha (`productoDeTrabajo` en
 * clasesDelMes.js): se califica con la misma pantalla de «Evaluar la clase» y
 * cuenta en el criterio del PDC que evaluaba esa clase, como cualquier nota.
 *
 * trabajos = { [cursoId]: [{ id, titulo, fecha, dimension, medicion, sobre }] }
 *   · medicion: 'entrega' (Sí / En proceso / No) o 'puntaje' (sobre `sobre`)
 *   · prueba (opcional): la clave de una prueba con hoja de burbujas
 */

export const MEDICIONES_TRABAJO = [
  { valor: 'puntaje', etiqueta: 'Con puntaje', ayuda: 'Ej. 16 sobre 20' },
  { valor: 'entrega', etiqueta: 'Entregó o no', ayuda: 'Sí · En proceso · No' },
]

export const DIMENSIONES_TRABAJO = [
  { valor: 'hacer', etiqueta: 'Hacer', ayuda: 'Lo que produjo: maqueta, práctica, exposición' },
  { valor: 'saber', etiqueta: 'Saber', ayuda: 'Lo que sabe: prueba, cuestionario, informe' },
  { valor: 'ser', etiqueta: 'Ser', ayuda: 'Actitud: responsabilidad, trabajo en equipo' },
]

const nuevoId = () => `${Date.now().toString(36)}${Math.random().toString(36).slice(2, 6)}`

/** Agrega un trabajo al curso. Devuelve { trabajos, id } o null si falta algo. */
export function agregarTrabajo(trabajos, cursoId, datos) {
  const titulo = String(datos?.titulo ?? '').trim()
  if (!cursoId || !titulo || !datos?.fecha || !datos?.dimension) return null
  const id = nuevoId()
  const trabajo = {
    id,
    titulo,
    fecha: datos.fecha,
    dimension: datos.dimension,
    medicion: datos.medicion === 'entrega' ? 'entrega' : 'puntaje',
    sobre: datos.medicion === 'entrega' ? undefined : Math.max(1, Number(datos.sobre) || 10),
    // Una prueba con hoja de respuestas trae su clave (lib/pruebasBurbujas.js).
    ...(datos.prueba ? { prueba: datos.prueba } : {}),
  }
  return { trabajos: { ...trabajos, [cursoId]: [...(trabajos?.[cursoId] ?? []), trabajo] }, id }
}

/** Quita un trabajo y sus notas (sin su casilla, las notas no tendrían dónde ir). */
export function quitarTrabajo({ trabajos, notas }, cursoId, id) {
  const lista = (trabajos?.[cursoId] ?? []).filter((t) => t.id !== id)
  const delCurso = notas?.[cursoId]
  const pid = `trabajo:${id}`
  const notasLimpias = delCurso
    ? Object.fromEntries(
        Object.entries(delCurso).map(([fecha, porClave]) => [
          fecha,
          Object.fromEntries(
            Object.entries(porClave ?? {}).map(([clave, porProducto]) => {
              const { [pid]: _fuera, ...resto } = porProducto ?? {}
              return [clave, resto]
            }),
          ),
        ]),
      )
    : delCurso
  return {
    trabajos: { ...trabajos, [cursoId]: lista },
    notas: delCurso ? { ...notas, [cursoId]: notasLimpias } : notas,
  }
}

/** Cuántos estudiantes tienen nota en el trabajo. */
export const calificados = (notas, cursoId, t) =>
  Object.values(notas?.[cursoId]?.[t.fecha] ?? {}).filter(
    (x) => x?.[`trabajo:${t.id}`] !== undefined && x?.[`trabajo:${t.id}`] !== '',
  ).length

/**
 * Un recordatorio para un estudiante en una tarea: «Trae el lunes», «Avisé a la
 * familia» (pedido del dueño, 05-11-2026). Es una nota del maestro: va en el
 * cuaderno y en su copia de la cuenta, no en la nota ni en lo que se imprime.
 * Con texto vacío se quita.
 *
 * trabajo.recordatorios = { [claveEstudiante]: 'texto' }
 */
export function ponerRecordatorio(trabajos, cursoId, trabajoId, clave, texto) {
  const limpio = String(texto ?? '')
    .trim()
    .slice(0, 80)
  const lista = (trabajos?.[cursoId] ?? []).map((t) => {
    if (t.id !== trabajoId) return t
    const { [clave]: _fuera, ...resto } = t.recordatorios ?? {}
    return { ...t, recordatorios: limpio ? { ...resto, [clave]: limpio } : resto }
  })
  return { ...trabajos, [cursoId]: lista }
}

/** Cuántos recordatorios tiene la tarea. */
export const recordatoriosDe = (t) => Object.values(t?.recordatorios ?? {}).filter(Boolean).length

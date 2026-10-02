import { criteriosDelPdc } from './cuadernoPDC.js'

/**
 * La evaluación de logros de aprendizaje del TRIMESTRE (pedido del usuario,
 * 02-10-2026).
 *
 * LO QUE DICE LA NORMA. El Reglamento de Evaluación del Desarrollo Curricular
 * distingue la evaluación permanente y continua (Art. 60: la de cada PDC, por
 * sus criterios) de la evaluación de logros de aprendizajes (Art. 61): «se
 * realizará al finalizar el trimestre» y sirve para «diseñar estrategias
 * inmediatas de nivelación». La autoevaluación va «de forma paralela a la
 * evaluación trimestral» (Art. 29.V). Pasa en los TRES trimestres: en el 1.° y
 * el 2.° es donde más sirve, porque lo que falta se nivela en el siguiente.
 *
 * NO SUMA A LA NOTA (decisión del usuario, 02-10-2026). La nota del trimestre
 * sigue siendo Ser 10 + Saber 45 + Hacer 40 + Autoevaluación 5 con los PDC
 * (RM 0001/2026, Art. 29). Esta evaluación dice quién necesita nivelación y en
 * qué (Art. 61; RM 0001/2026, Art. 50).
 *
 * QUÉ SE EVALÚA. Lo que engloba el trimestre: de cada uno de los tres PDC, un
 * criterio de Hacer y uno de Saber. Con proyecto de demostración en el
 * trimestre, la parte práctica ES la demostración (no se le quitan más clases).
 *
 * logros = { [cursoId]: { [periodoId]: { [clave]: { [itemId]: 'L'|'P'|'N' } } } }
 */

export const RESULTADOS_LOGRO = [
  { valor: 'L', etiqueta: 'Logrado' },
  { valor: 'P', etiqueta: 'En proceso' },
  { valor: 'N', etiqueta: 'No logrado' },
]

/**
 * Los puntos a evaluar: por cada PDC del trimestre, su primer criterio de
 * Hacer y de Saber (los demás ya se evaluaron clase a clase en ese PDC).
 *
 * @param plan el de `planDelTrimestre` (criterios con su número de PDC)
 */
export function itemsDeLogros(plan) {
  const items = []
  for (const num of [1, 2, 3]) {
    for (const dimension of ['hacer', 'saber']) {
      // También los que el PDC repite de otro: si no, ese PDC quedaba sin punto.
      const c = criteriosDelPdc(plan, num, dimension)[0]
      if (c) items.push({ id: `p${num}-${dimension}`, pdc: num, dimension, texto: c.texto })
    }
  }
  return items
}

/**
 * Cómo se toma cada punto: el Hacer, en una estación práctica (o en la
 * demostración); el Saber, con una pregunta corta, oral o escrita.
 */
export const esDeEducacionFisica = (area) =>
  /educaci[oó]n f[ií]sica|deport/i.test(String(area ?? ''))

export function comoSeEvalua(item, { conDemostracion = false, area = '' } = {}) {
  if (item.dimension === 'hacer')
    return conDemostracion
      ? 'Se observa en la demostración y en sus ensayos.'
      : esDeEducacionFisica(area)
        ? 'Estación práctica: lo demuestra en un circuito, de a uno o en grupos pequeños.'
        : 'Tarea práctica: lo resuelve o lo produce en clase, y el maestro observa cómo lo hace.'
  return 'Pregunta corta: lo explica con sus palabras, de forma oral o escrita, o señalando en un dibujo.'
}

/** La fecha sugerida: la última clase del trimestre que no sea la demostración. */
export function fechaSugerida(fechas = [], { demostracion } = {}) {
  const libres = [...fechas].sort().filter((f) => f !== demostracion)
  return libres.at(-1) ?? ''
}

/** Anotar (o borrar, con '') el resultado de un punto para un estudiante. */
export function ponerLogro(logros, { cursoId, periodoId, clave, itemId, valor }) {
  const delCurso = logros?.[cursoId] ?? {}
  const delPeriodo = delCurso[periodoId] ?? {}
  const suyo = { ...(delPeriodo[clave] ?? {}) }
  if (valor) suyo[itemId] = valor
  else delete suyo[itemId]
  return {
    ...logros,
    [cursoId]: { ...delCurso, [periodoId]: { ...delPeriodo, [clave]: suyo } },
  }
}

/**
 * Quiénes necesitan nivelación y en qué: todo punto «No logrado», y los «En
 * proceso» cuando son la mitad o más de lo evaluado.
 *
 * @returns [{ estudiante, clave, puntos: [item…] }] en el orden de la lista
 */
export function listaDeNivelacion({ curso, items = [], delPeriodo = {}, claveDe }) {
  return (curso?.students ?? []).flatMap((s) => {
    const clave = claveDe(s, curso)
    const r = delPeriodo?.[clave] ?? {}
    const evaluados = items.filter((i) => r[i.id])
    if (!evaluados.length) return []
    const enProceso = evaluados.filter((i) => r[i.id] === 'P')
    const puntos = evaluados.filter(
      (i) => r[i.id] === 'N' || (r[i.id] === 'P' && enProceso.length * 2 >= evaluados.length),
    )
    return puntos.length ? [{ estudiante: s, clave, puntos }] : []
  })
}

/** Cuántos están evaluados del todo, a medias o sin evaluar. */
export function avanceDeLogros({ curso, items = [], delPeriodo = {}, claveDe }) {
  let completos = 0
  let parciales = 0
  for (const s of curso?.students ?? []) {
    const r = delPeriodo?.[claveDe(s, curso)] ?? {}
    const n = items.filter((i) => r[i.id]).length
    if (n === items.length && n) completos++
    else if (n) parciales++
  }
  return { completos, parciales, total: curso?.students?.length ?? 0 }
}

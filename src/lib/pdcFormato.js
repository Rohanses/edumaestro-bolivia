import { recursosDeSemana, formatearRecurso } from './coherenciaPDC.js'
import { cargaHorariaSemanal } from './cargaHoraria.js'

/**
 * Aplana un área del editor ({ area, objetivo, semanas:[{contenido, secuencia, periodos}] })
 * al formato que esperan el documento, la vista previa y el validador de coherencia
 * ({ area, objetivoAprendizaje, semanas:[{contenido, momentos, recursos, periodos}], criterios }).
 *
 * Los recursos de cada semana se DERIVAN de los momentos de la secuencia
 * (coherencia recurso↔momento): son los materiales que el maestro va a usar en
 * la clase. NO se listan los textos del Ministerio (texto de aprendizaje,
 * prontuario, cuaderno de trabajo): antes se anteponían a todas las semanas de
 * todos los PDC y convertían la columna en una bibliografía.
 */
/**
 * Aplana UNA semana del editor ({ contenido, secuencia, periodos }) al texto que
 * usan el documento y la vista previa ({ contenido, momentos, recursos, periodos }).
 * Se reutiliza tanto en el PDC "por área" como en el modo globalizado de Inicial.
 */
/**
 * Los cuatro momentos del proceso formativo, en el orden del MESCP y con la
 * forma REAL que entrega el catálogo: propiedades sueltas de la secuencia, cada
 * una con `.texto` — no un arreglo `momentos`. Leerlo a mano en cada consumidor
 * fue lo que dejó el apartado vacío en todos los PDC multigrado hasta el
 * 2026-08-16, así que la forma del dato se conoce en UN solo lugar.
 */
export const MOMENTOS_SECUENCIA = [
  ['practica', 'Práctica'],
  ['teoria', 'Teoría'],
  ['produccion', 'Producción'],
  ['valoracion', 'Valoración'],
]

/** [{ momento, texto }] de una secuencia, sin los momentos que vengan vacíos. */
export function momentosDeSecuencia(sec) {
  return MOMENTOS_SECUENCIA.map(([clave, momento]) => ({
    momento,
    texto: String(sec?.[clave]?.texto ?? '').trim(),
  })).filter((m) => m.texto)
}

export function semanaAFormato(s) {
  const sec = s?.secuencia
  if (!sec) return { contenido: '', momentos: '', recursos: '', periodos: '' }
  const recursos = recursosDeSemana(sec).map(formatearRecurso).join('\n')
  const momentos = momentosDeSecuencia(sec)
    .map((m) => m.texto)
    .join('\n\n')
  return {
    contenido: s.contenido?.titulo
      ? `${s.contenido.titulo}${s.contenido.descripcion ? `\n${s.contenido.descripcion}` : ''}`
      : '',
    momentos,
    recursos,
    periodos: String(s.periodos ?? sec.duracion_periodos ?? ''),
  }
}

/**
 * Cuántos criterios de evaluación lleva el PDC por dimensión, según la carga
 * horaria del área (ver `docs/analisis-pedagogico.md` §4.4).
 *
 * Un área de 2 h/semana no da para tantos criterios como una de 5, y un solo
 * criterio por dimensión no alcanza para calificar un trimestre: la RM 0001/2026
 * reparte 45 puntos en Saber y 40 en Hacer, y esos puntos salen de los criterios
 * que el PDC declara. DECIDIR no lleva criterio en el PDC (Art. 31.4): se valora
 * en la autoevaluación.
 */
export const cupoCriterios = (periodosSemana) =>
  Number(periodosSemana) >= 4
    ? { SER: 2, SABER: 3, HACER: 3 }
    : { SER: 2, SABER: 2, HACER: 2 }

const clave = (texto) =>
  String(texto)
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9ñ ]/g, '')
    .trim()

/**
 * Los criterios de evaluación de un área, tomados de TODAS sus semanas.
 *
 * Antes se leían sólo los de la primera semana, así que el PDC salía con un
 * criterio por dimensión mientras los de las otras tres semanas —tres o cuatro
 * distintos por dimensión, ya en el plan— se descartaban. Se repiten textos
 * entre semanas, por eso la deduplicación: dos veces el mismo criterio no
 * evalúa más.
 */
export function criteriosDeArea(areaObj, periodosSemana) {
  const cupo = cupoCriterios(periodosSemana)
  const elegidos = { SER: [], SABER: [], HACER: [] }
  const vistos = { SER: new Set(), SABER: new Set(), HACER: new Set() }

  for (const semana of areaObj?.semanas ?? []) {
    for (const c of semana?.secuencia?.criterios ?? []) {
      const dim = c?.dimension
      const texto = String(c?.texto ?? '').trim()
      if (!texto || !elegidos[dim] || elegidos[dim].length >= cupo[dim]) continue
      const k = clave(texto)
      if (vistos[dim].has(k)) continue
      vistos[dim].add(k)
      elegidos[dim].push(texto)
    }
  }
  return { ser: elegidos.SER, saber: elegidos.SABER, hacer: elegidos.HACER }
}

/**
 * @param opciones `{ nivel, grado, periodosSemana }` para resolver la carga
 * horaria del área, que es la que fija cuántos criterios entran.
 */
export function areaAFormato(areaObj, { nivel, grado, periodosSemana } = {}) {
  const semanas = (areaObj.semanas ?? []).map(semanaAFormato)
  const periodos =
    areaObj.periodos ?? cargaHorariaSemanal({ nivel, area: areaObj.area, grado }) ?? periodosSemana
  return {
    area: areaObj.area,
    objetivoAprendizaje: areaObj.objetivo?.texto ?? '',
    objetivoHolistico: areaObj.objetivoHolistico?.trim() ?? '',
    semanas,
    criterios: criteriosDeArea(areaObj, periodos),
  }
}

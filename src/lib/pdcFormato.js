import { recursosDeSemana, formatearRecurso } from './coherenciaPDC.js'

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

export function areaAFormato(areaObj) {
  const semanas = (areaObj.semanas ?? []).map(semanaAFormato)
  const criteriosSec = areaObj.semanas?.[0]?.secuencia?.criterios ?? []
  const criterios = {
    ser: criteriosSec.filter((c) => c.dimension === 'SER').map((c) => c.texto),
    saber: criteriosSec.filter((c) => c.dimension === 'SABER').map((c) => c.texto),
    hacer: criteriosSec.filter((c) => c.dimension === 'HACER').map((c) => c.texto),
  }
  return {
    area: areaObj.area,
    objetivoAprendizaje: areaObj.objetivo?.texto ?? '',
    objetivoHolistico: areaObj.objetivoHolistico?.trim() ?? '',
    semanas,
    criterios,
  }
}

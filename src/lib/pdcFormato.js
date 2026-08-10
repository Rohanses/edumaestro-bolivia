import { recursosDeSemana, formatearRecurso } from './coherenciaPDC.js'

/**
 * Aplana un área del editor ({ area, objetivo, semanas:[{contenido, secuencia, periodos}] })
 * al formato que esperan el documento, la vista previa y el validador de coherencia
 * ({ area, objetivoAprendizaje, semanas:[{contenido, momentos, recursos, periodos}], criterios }).
 *
 * Los recursos de cada semana se DERIVAN de los momentos de la secuencia
 * (coherencia recurso↔momento); los transversales van aparte, una sola vez.
 */
/**
 * Aplana UNA semana del editor ({ contenido, secuencia, periodos }) al texto que
 * usan el documento y la vista previa ({ contenido, momentos, recursos, periodos }).
 * Se reutiliza tanto en el PDC "por área" como en el modo globalizado de Inicial.
 */
export function semanaAFormato(s) {
  const sec = s?.secuencia
  if (!sec) return { contenido: '', momentos: '', recursos: '', periodos: '' }
  const recursosTexto = recursosDeSemana(sec).map(formatearRecurso).join('\n')
  const transversales = (sec.recursosTransversales ?? []).map(formatearRecurso).join('\n')
  const recursos = [transversales, recursosTexto].filter(Boolean).join('\n')
  const momentos = [
    sec.practica?.texto,
    sec.teoria?.texto,
    sec.produccion?.texto,
    sec.valoracion?.texto,
  ]
    .filter(Boolean)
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

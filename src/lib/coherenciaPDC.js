/**
 * Coherencia del PDC (funciones puras, sin dependencias de red — testeables).
 *
 * Objetivo: que los RECURSOS estén en relación con los MOMENTOS del proceso
 * formativo y que el documento sea coherente con la RM N°0001/2026.
 */

/**
 * Nombre del recurso tal como va en la columna Recursos: SOLO el título.
 *
 * Antes se imprimía "Balón — Ministerio de Educación (2024)". Esa cita hacía
 * que la columna se leyera como bibliografía y no como la lista de materiales
 * que el maestro va a usar en los momentos, que es lo que pide el formato.
 */
export function formatearRecurso(r) {
  return r ? `${r.titulo}` : ''
}

/**
 * Un recurso es "material de aula" si el maestro lo usa durante los momentos:
 * material concreto, juegos, recursos naturales, audios y videos. Se excluyen
 * los de tipo 'texto' (cartillas, cuadernos y libros del Ministerio): no son
 * material que se manipule en la clase y no van en esta columna.
 *
 * Los recursos sin `tipo` se conservan: vienen de seeds antiguos y filtrarlos
 * vaciaría la columna en los PDC que dependen de ellos.
 */
export function esMaterialDeAula(r) {
  return Boolean(r) && r.tipo !== 'texto'
}

/**
 * Recursos de una semana DERIVADOS de los momentos que los usan: unión sin
 * duplicados de los recursos de Práctica/Teoría/Producción/Valoración. Si los
 * momentos aún no tienen recursos asignados (seeds antiguos), cae al
 * `recursos_sugeridos` de la secuencia. Devuelve objetos recurso.
 */
export function recursosDeSemana(secuencia) {
  if (!secuencia) return []
  const momentos = [
    secuencia.practica,
    secuencia.teoria,
    secuencia.produccion,
    secuencia.valoracion,
  ]
  const porMomento = momentos.flatMap((m) => m?.recursos ?? [])
  const base = porMomento.length > 0 ? porMomento : (secuencia.recursos ?? [])
  const vistos = new Set()
  return base.filter((r) => {
    if (!esMaterialDeAula(r)) return false
    const clave = r.id ?? formatearRecurso(r)
    if (vistos.has(clave)) return false
    vistos.add(clave)
    return true
  })
}

const RE_VALORACION = /\(\s*valoraci[oó]n\s*\)|qu[eé]\s+aprend[ií]/i
const RE_PROHIBIDOS = /\b(cuadernos?|l[aá]pices?|l[aá]piz|bol[ií]grafos?|borradores?|borrador)\b/i

/**
 * Valida una área ya aplanada al formato del documento:
 *   { area, objetivoAprendizaje, semanas: [{contenido, momentos, recursos, periodos}], criterios }
 * Devuelve [{ tipo: 'error' | 'aviso', mensaje }]. `error` = puede ser observado
 * por la RM; `aviso` = recomendación de mejora.
 */
export function validarCoherenciaArea(area, { periodosSemana } = {}) {
  const obs = []
  if (!area) return obs
  const semanas = area.semanas ?? []
  const conContenido = semanas.filter((s) => (s.contenido || '').trim())

  if (!area.objetivoAprendizaje?.trim()) {
    obs.push({ tipo: 'error', mensaje: 'Falta el objetivo de aprendizaje.' })
  }

  // Valoración metacognitiva: obligatoria al menos una vez por PDC.
  const hayValoracion = semanas.some((s) => RE_VALORACION.test(s.momentos || ''))
  if (conContenido.length > 0 && !hayValoracion) {
    obs.push({
      tipo: 'error',
      mensaje:
        'Falta la Valoración metacognitiva del estudiante (¿Qué aprendí? ¿Cómo lo aprendí?…) en alguna semana.',
    })
  }

  // Criterios mínimos según carga horaria (RM N°0001/2026).
  const min =
    Number(periodosSemana) >= 4 ? { ser: 2, saber: 3, hacer: 3 } : { ser: 2, saber: 2, hacer: 2 }
  const c = area.criterios ?? {}
  const cuenta = (x) => (Array.isArray(x) ? x.length : 0)
  if (cuenta(c.ser) < min.ser)
    obs.push({ tipo: 'aviso', mensaje: `Criterios SER: ${cuenta(c.ser)} de ${min.ser} mínimos.` })
  if (cuenta(c.saber) < min.saber)
    obs.push({
      tipo: 'aviso',
      mensaje: `Criterios SABER: ${cuenta(c.saber)} de ${min.saber} mínimos.`,
    })
  if (cuenta(c.hacer) < min.hacer)
    obs.push({
      tipo: 'aviso',
      mensaje: `Criterios HACER: ${cuenta(c.hacer)} de ${min.hacer} mínimos.`,
    })

  // Coherencia recurso↔momento y recursos prohibidos, por semana.
  semanas.forEach((s, i) => {
    const tieneContenido = (s.contenido || '').trim()
    if (tieneContenido && !(s.recursos || '').trim()) {
      obs.push({ tipo: 'aviso', mensaje: `Semana ${i + 1}: no tiene recursos asignados.` })
    }
    if (RE_PROHIBIDOS.test(s.recursos || '')) {
      obs.push({
        tipo: 'error',
        mensaje: `Semana ${i + 1}: evita recursos genéricos (cuaderno, lápiz, bolígrafo, borrador).`,
      })
    }
  })

  return obs
}

/** Valida todas las áreas y devuelve un mapa { [indiceArea]: observaciones }. */
export function validarCoherenciaPDC(areas, opts) {
  return (areas ?? []).map((a) => validarCoherenciaArea(a, opts))
}

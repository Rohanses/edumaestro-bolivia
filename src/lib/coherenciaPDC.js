/**
 * Coherencia del PDC (funciones puras, sin dependencias de red — testeables).
 *
 * Objetivo: que los RECURSOS estén en relación con los MOMENTOS del proceso
 * formativo y que el documento sea coherente con la RM N°0001/2026.
 */

/** "Texto de Pitágoras — Autor (2020)" a partir de un recurso del catálogo. */
export function formatearRecurso(r) {
  if (!r) return ''
  const cita = r.autor ? ` — ${r.autor}${r.anio ? ` (${r.anio})` : ''}` : ''
  return `${r.titulo}${cita}`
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
    const clave = r?.id ?? formatearRecurso(r)
    if (!r || vistos.has(clave)) return false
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

/**
 * Reparto de las semanas del plan entre los temas elegidos, PROPORCIONAL a sus
 * períodos sugeridos (decisión del usuario). Cada tema recibe mínimo 1 semana.
 * Método de mayores residuos (Hamilton) sobre el sobrante tras el mínimo.
 *
 * @param temas  [{ periodos_sugeridos? }]
 * @param totalSemanas  por defecto 4
 * @returns número de semanas por tema (mismo orden), sumando totalSemanas
 */
export function repartirSemanas(temas, totalSemanas = 4) {
  const n = temas.length
  if (n === 0) return []
  if (n >= totalSemanas) return temas.map(() => 1) // 1 c/u (el caller recorta si n>total)

  const pesos = temas.map((t) => Math.max(1, Number(t?.periodos_sugeridos) || 1))
  const sumaPesos = pesos.reduce((a, b) => a + b, 0)
  const restante = totalSemanas - n // ya dimos 1 a cada uno
  const cuotas = pesos.map((p) => (restante * p) / sumaPesos)
  const extra = cuotas.map((c) => Math.floor(c))
  let asignado = extra.reduce((a, b) => a + b, 0)

  const porResiduo = cuotas
    .map((c, i) => ({ i, r: c - Math.floor(c) }))
    .sort((a, b) => b.r - a.r)
  let k = 0
  while (asignado < restante) {
    extra[porResiduo[k % n].i] += 1
    asignado += 1
    k += 1
  }
  return temas.map((_, i) => 1 + extra[i])
}

// Cómo se reparte una secuencia (Práctica·Teoría·Producción·Valoración) cuando
// su tema abarca varias semanas: cada semana desarrolla una ETAPA del proceso
// formativo, en orden cronológico (nunca se repite la secuencia completa).
const NOMBRE_MOMENTO = {
  practica: 'Práctica',
  teoria: 'Teoría',
  produccion: 'Producción',
  valoracion: 'Valoración',
}

function gruposDeEtapas(n) {
  if (n <= 1) return [['practica', 'teoria', 'produccion', 'valoracion']]
  if (n === 2) return [['practica', 'teoria'], ['produccion', 'valoracion']]
  if (n === 3) return [['practica'], ['teoria'], ['produccion', 'valoracion']]
  return [['practica'], ['teoria'], ['produccion'], ['valoracion']] // n >= 4
}

/**
 * Expande UNA secuencia en `n` etapas semanales consecutivas: la semana 1
 * desarrolla la Práctica, luego la Teoría, después la Producción y cierra con
 * la Valoración (agrupándolas si hay menos semanas). Cada etapa conserva los
 * criterios y recursos de la secuencia, pero solo lleva los momentos que le
 * tocan, y su título indica el avance ("Semana k de n · Momento(s)").
 */
export function expandirEnEtapas(secuencia, n) {
  if (!secuencia) return Array(Math.max(1, n)).fill(null)
  if (n <= 1) return [secuencia]
  const grupos = gruposDeEtapas(Math.min(n, 4))
  return grupos.map((claves, i) => {
    const etapa = {
      ...secuencia,
      practica: null,
      teoria: null,
      produccion: null,
      valoracion: null,
    }
    for (const clave of claves) etapa[clave] = secuencia[clave] ?? null
    const rotulo = claves.map((c) => NOMBRE_MOMENTO[c]).join(' y ')
    const base = (secuencia.titulo ?? '').replace(/\.\s*$/, '')
    etapa.titulo = base
      ? `${base} — Semana ${i + 1} de ${grupos.length}: ${rotulo}.`
      : `Semana ${i + 1} de ${grupos.length}: ${rotulo}.`
    etapa.etapa = { numero: i + 1, total: grupos.length, momentos: [...claves] }
    return etapa
  })
}

/**
 * Construye los 4 slots de semana a partir de los temas planificados. Cada tema
 * ocupa semanas CONSECUTIVAS con sus mejores secuencias DISTINTAS; si tiene
 * menos secuencias que semanas, la secuencia se desarrolla POR ETAPAS en orden
 * cronológico (Práctica → Teoría → Producción → Valoración) en lugar de
 * repetirse igual cada semana.
 *
 * @param planTemas [{ contenido, secuencias: [secCompleta...], periodos? }]
 * @param totalSemanas por defecto 4
 * @returns [{ contenido, secuencia, periodos }] de longitud totalSemanas
 */
export function construirSemanas(planTemas, totalSemanas = 4) {
  const counts = repartirSemanas(planTemas, totalSemanas)
  const slots = []
  planTemas.forEach((t, ti) => {
    const cnt = counts[ti] ?? 0
    if (cnt <= 0) return
    const distintas = (t.secuencias ?? []).filter(Boolean)

    let secuenciasSemana
    if (distintas.length === 0) {
      secuenciasSemana = Array(cnt).fill(null)
    } else if (distintas.length >= cnt) {
      secuenciasSemana = distintas.slice(0, cnt)
    } else {
      // Menos secuencias que semanas: cada secuencia toma un bloque consecutivo
      // de semanas y se desarrolla por etapas dentro de su bloque.
      secuenciasSemana = []
      const base = Math.floor(cnt / distintas.length)
      let resto = cnt % distintas.length
      for (const sec of distintas) {
        const semanasBloque = base + (resto > 0 ? 1 : 0)
        if (resto > 0) resto -= 1
        secuenciasSemana.push(...expandirEnEtapas(sec, semanasBloque))
      }
    }

    for (const sec of secuenciasSemana) {
      slots.push({
        contenido: t.contenido,
        secuencia: sec,
        periodos: sec?.duracion_periodos ?? t.periodos ?? null,
      })
    }
  })
  while (slots.length < totalSemanas)
    slots.push({ contenido: null, secuencia: null, periodos: null })
  return slots.slice(0, totalSemanas)
}

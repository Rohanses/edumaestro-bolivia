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

/**
 * Construye los 4 slots de semana a partir de los temas planificados. Cada tema
 * ocupa semanas CONSECUTIVAS y se llena con sus mejores secuencias DISTINTAS
 * (decisión del usuario); si tiene menos secuencias que semanas, repite la última.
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
    for (let w = 0; w < cnt; w++) {
      const sec = t.secuencias?.[w] ?? t.secuencias?.[t.secuencias.length - 1] ?? null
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

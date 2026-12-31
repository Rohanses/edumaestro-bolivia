/**
 * Meta común del curso por TEMAS CON MEDALLA (dueño, 31-12-2026, punto 5 de
 * «premiar aprender»: «entre todos, 50 temas con medalla», sin ranking).
 *
 * Una medalla sólo se gana aprobando la prueba de 10 preguntas de un tema, así
 * que la meta del curso cuenta lo aprendido y no el tiempo jugado. Los totales
 * los da `familia_meta_curso` (2026-12-31-familia-meta-curso-medallas.sql),
 * sin nombres y sólo con 3 niños o más. Antes de aplicar esa migración la
 * función no trae `medallas` y la tarjeta sigue en chispas, como hasta hoy.
 */

// Metas cortas al principio: un curso que recién empieza debe ver la primera
// cerca (10), y la de 50 es la que nombró el dueño.
const ESCALONES = [10, 25, 50, 100, 150, 200, 300, 400, 500]

/** La próxima meta del curso: siempre MÁS que lo que ya juntaron. */
export function proximaMeta(medallas) {
  const n = Math.max(0, Math.floor(Number(medallas) || 0))
  const esc = ESCALONES.find((m) => m > n)
  if (esc) return esc
  return (Math.floor(n / 250) + 1) * 250
}

/** ¿La función de la base ya cuenta medallas? (migración aplicada). */
export const tieneMedallas = (meta) =>
  !!meta && !meta.pocos && meta.ninos >= 3 && Number.isFinite(meta.medallas)

/**
 * Lo que dice la tarjeta. Habla del curso como equipo: cuánto falta para la
 * meta y cuántos ya aportaron, nunca quién va primero o último.
 */
export function textoMeta(meta, { enReto = false } = {}) {
  const medallas = Math.max(0, Math.floor(meta.medallas))
  const meta2 = proximaMeta(medallas)
  const faltan = meta2 - medallas
  const lineas = [
    `Faltan ${faltan} ${faltan === 1 ? 'tema' : 'temas'} para llegar a ${meta2} entre todos.`,
  ]
  const con = Math.max(0, Math.floor(meta.con_medalla ?? 0))
  if (con > 0) {
    lineas.push(
      `${con} de ${meta.ninos} ${con === 1 ? 'niño ya aportó' : 'niños ya aportaron'} al menos una medalla.`,
    )
  } else {
    lineas.push('La primera medalla del curso puede ser la tuya.')
  }
  const dias = Math.max(0, Math.floor(meta.dias_reto ?? 0))
  if (enReto && dias > 0) {
    lineas.push(
      `En el reto de vacaciones llevan ${dias} ${dias === 1 ? 'día hecho' : 'días hechos'} entre todos.`,
    )
  }
  return { medallas, meta: meta2, faltan, lineas, avance: Math.min(1, medallas / meta2) }
}

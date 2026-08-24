/**
 * Formatos de salida del PDC.
 *
 * El maestro elige con qué tabla quiere su documento. No es una preferencia
 * estética: distintas direcciones distritales piden distintas columnas, y hasta
 * ahora la app imponía una sola por nivel.
 *
 * Los tres comparten las columnas de trabajo (contenidos, momentos, recursos,
 * criterios) y se diferencian en la quinta:
 *
 *   A · Períodos          — cuántos períodos ocupa cada semana.
 *   B · Perfiles de salida — qué debe lograr el estudiante al terminar el año,
 *                            según los Planes y Programas 2023.
 *   C · Globalizado        — la tabla de 5 columnas de Inicial, donde la
 *                            primera agrupa los campos en vez de repetir el
 *                            objetivo. Queda para el final.
 *
 * `columnas` es la fuente de verdad de la miniatura: se dibuja desde aquí, así
 * que no puede desfasarse del documento como sí lo haría una imagen fija.
 */

// El de siempre EN CADA NIVEL: Inicial pasó a la tabla globalizada en agosto y
// Primaria/Secundaria nunca la usaron. Quien no elija nada recibe exactamente
// lo que venía recibiendo.
export const FORMATO_POR_DEFECTO = {
  Inicial: 'globalizado',
  Primaria: 'periodos',
  Secundaria: 'periodos',
}

export const formatoPorDefecto = (nivel) => FORMATO_POR_DEFECTO[nivel] ?? 'periodos'

export const FORMATOS_PDC = {
  periodos: {
    id: 'periodos',
    letra: 'A',
    nombre: 'Con períodos',
    resumen: 'El formato de siempre. La quinta columna dice cuántos períodos ocupa cada semana.',
    columnas: [
      { etiqueta: 'Objetivo de aprendizaje', ancho: 14, fusionada: true },
      { etiqueta: 'Contenidos', ancho: 16 },
      { etiqueta: 'Momentos del proceso formativo', ancho: 31 },
      { etiqueta: 'Recursos', ancho: 17 },
      { etiqueta: 'Períodos', ancho: 6, destacada: true },
      { etiqueta: 'Criterios de evaluación', ancho: 16 },
    ],
    niveles: ['Inicial', 'Primaria', 'Secundaria'],
  },

  perfiles: {
    id: 'perfiles',
    letra: 'B',
    nombre: 'Con perfiles de salida',
    resumen:
      'El mismo que A, pero en vez de los períodos muestra los perfiles de salida del año, tal como vienen en los Planes y Programas.',
    columnas: [
      { etiqueta: 'Objetivo de aprendizaje', ancho: 14, fusionada: true },
      { etiqueta: 'Contenidos', ancho: 16 },
      { etiqueta: 'Momentos del proceso formativo', ancho: 28 },
      { etiqueta: 'Recursos', ancho: 14 },
      { etiqueta: 'Perfiles de salida', ancho: 12, destacada: true },
      { etiqueta: 'Criterios de evaluación', ancho: 16 },
    ],
    // Sólo donde hay perfiles cargados. Primaria y Secundaria los tienen en los
    // Planes y Programas 2023, pero el extractor de contenidos los descarta
    // (los usa de borde entre columnas), así que faltan por extraer.
    niveles: ['Inicial'],
  },

  globalizado: {
    id: 'globalizado',
    letra: 'C',
    nombre: 'Globalizado (Inicial)',
    resumen:
      'Cinco columnas: la primera agrupa los campos y sus áreas en vez de repetir el objetivo. Una fila por semana.',
    columnas: [
      { etiqueta: 'Campos y sus áreas de saberes', ancho: 22, fusionada: true },
      { etiqueta: 'Perfiles de salida', ancho: 18 },
      { etiqueta: 'Momentos del proceso formativo', ancho: 33 },
      { etiqueta: 'Recursos', ancho: 16 },
      { etiqueta: 'Criterios de evaluación', ancho: 11 },
    ],
    niveles: ['Inicial'],
  },
}

/** Los formatos que puede elegir un nivel, en orden A · B · C. */
export function formatosDeNivel(nivel) {
  return Object.values(FORMATOS_PDC).filter((f) => f.niveles.includes(nivel))
}

/** El formato guardado, o el de siempre si no aplica a este nivel. */
export function formatoValido(id, nivel) {
  const f = FORMATOS_PDC[id]
  return f && f.niveles.includes(nivel) ? f.id : formatoPorDefecto(nivel)
}

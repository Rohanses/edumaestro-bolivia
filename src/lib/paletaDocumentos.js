/**
 * Blanco y negro o a color (pedido del usuario, 09-11-2026: «mantén eso pero que
 * puedan elegir también a colores»). Lo elige cada maestro en Perfil → Mi unidad
 * educativa y vale para todos sus documentos.
 *
 * - Blanco y negro (lo de siempre): grises, para fotocopiar.
 * - A color: los mismos lugares toman el color principal del colegio (el que ya
 *   está en la identidad) en tonos claros, para que la letra negra se siga
 *   leyendo; el adorno del título lleva el segundo color.
 *
 * Sin dependencias: lo usan los PDF (jsPDF) y los Word (docx).
 */

export const GRISES = {
  tinta: [30, 30, 30],
  texto: [20, 20, 20],
  suave: [95, 95, 95],
  cabecera: [236, 236, 236],
  fondo: [246, 246, 246],
  linea: [140, 140, 140],
  acento: [55, 55, 55],
  adorno: [30, 30, 30],
}

const rgbDe = (hex) => {
  const m = /^#?([0-9a-f]{6})$/i.exec(String(hex ?? ''))
  if (!m) return null
  const n = parseInt(m[1], 16)
  return [(n >> 16) & 255, (n >> 8) & 255, n & 255]
}

/** El color mezclado con blanco: f = 1 es el color, f = 0 es blanco. */
export const tinte = (c, f) => c.map((v) => Math.round(v * f + 255 * (1 - f)))

const luminancia = ([r, g, b]) => (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255

/** Oscurece un color claro (amarillo, celeste) hasta que se lea sobre blanco. */
function legible(c) {
  let x = c
  for (let i = 0; i < 8 && luminancia(x) > 0.42; i += 1) x = x.map((v) => Math.round(v * 0.82))
  return x
}

export const quiereColor = (identidad) => identidad?.documentos === 'color'

/** La paleta de los documentos para esta identidad. Sin identidad: grises. */
export function paletaDe(identidad) {
  if (!quiereColor(identidad)) return GRISES
  const c1 = legible(rgbDe(identidad.color1) ?? [30, 58, 138])
  const c2 = legible(rgbDe(identidad.color2) ?? c1)
  return {
    tinta: c1,
    texto: GRISES.texto,
    suave: GRISES.suave,
    cabecera: tinte(c1, 0.16),
    fondo: tinte(c1, 0.07),
    linea: tinte(c1, 0.5),
    acento: c1,
    adorno: c2,
  }
}

/** Para el Word: hexadecimal sin «#». */
export const hex = (c) => c.map((v) => v.toString(16).padStart(2, '0')).join('').toUpperCase()

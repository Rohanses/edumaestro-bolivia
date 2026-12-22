/**
 * Figuras y cuerpos geométricos en 3D (dueño, 19-12-2026: «quiero en 3D»).
 *
 * Son imágenes renderizadas (public/familia/3d/geo/pol-N.webp y cuerpo-*.webp): una
 * pieza de plástico con grosor y sombra, y una bolita verde en cada vértice para que
 * el niño cuente las esquinas sin confundirse. Los cuerpos llevan además sus aristas
 * marcadas. Si se pide una figura que no tiene imagen, el generador sigue con su SVG.
 */
const LADOS_3D = [3, 4, 5, 6, 7, 8, 9, 10, 12]
const NOMBRE_POL = {
  3: 'triángulo',
  4: 'cuadrado',
  5: 'pentágono',
  6: 'hexágono',
  7: 'heptágono',
  8: 'octágono',
  9: 'eneágono',
  10: 'decágono',
  12: 'dodecágono',
}
const ALTO = { 3: 226, 4: 223, 5: 232, 6: 258, 7: 241, 8: 248, 9: 243, 10: 250, 12: 248 }
export const CUERPOS_3D = {
  cubo: ['cubo', 247],
  prisma: ['prisma', 192],
  piramide: ['pirámide', 292],
  cilindro: ['cilindro', 289],
  cono: ['cono', 363],
  esfera: ['esfera', 272],
}

const img = (src, alto, alt) =>
  `<div class="visual figura-3d"><img src="${src}" width="300" height="${alto}" alt="${alt}"></div>`

/** Polígono regular de `n` lados en 3D, o null si no hay imagen para ese n. */
export function poligono3d(n) {
  if (!LADOS_3D.includes(n)) return null
  return img(`/familia/3d/geo/pol-${n}.webp`, ALTO[n], `Figura de ${n} lados (${NOMBRE_POL[n]})`)
}

/** Cuerpo geométrico en 3D (cubo, prisma, pirámide, cilindro, cono, esfera) o null. */
export function cuerpo3d(k) {
  const c = CUERPOS_3D[k]
  return c ? img(`/familia/3d/geo/cuerpo-${k}.webp`, c[1], `Cuerpo geométrico: ${c[0]}`) : null
}

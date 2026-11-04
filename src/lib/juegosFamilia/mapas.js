/**
 * El mapa de aventura del Espacio familia (dueño, 04-11-2026: «cuando entren al
 * juego toda la pantalla sea el paisaje y que las paradas sean los niveles…
 * por materia distinto paisaje»). Maqueta aprobada:
 * https://claude.ai/artifact/3P7m8ywyD2a13d8v79MqFq
 *
 * Cada materia tiene su paisaje de Bolivia, dibujado en vertical (864 × 1536)
 * con un sendero que sube de abajo hacia arriba. Cada zona del paisaje es uno
 * de los 6 aprendizajes del Anexo 1, en su orden, y cada zona tiene 4 paradas:
 * los 4 escalones (Le cuesta → Va avanzando → Ya lo hace → Superado en casa).
 * Es sólo el dibujo: los aprendizajes y las reglas para subir son los de
 * siempre (escalera.js).
 *
 * `camino` son puntos del sendero en % de la imagen, de abajo hacia arriba,
 * marcados a mano sobre el dibujo. Las paradas se reparten parejo a lo largo
 * de ese trazo, así que si un día cambia el número de aprendizajes el mapa
 * sigue funcionando.
 */
export const MAPA_ANCHO = 864
export const MAPA_ALTO = 1536

export const MAPAS = {
  mat: {
    img: 'mapa-andes',
    nombre: 'De los valles a la cumbre',
    zonas: ['El valle', 'La feria', 'El bosque', 'El lago', 'El cañón', 'La cumbre'],
    camino: [
      [48, 96],
      [50, 90],
      [52, 86],
      [50, 82],
      [40, 80],
      [35, 77],
      [40, 74],
      [50, 72],
      [55, 70],
      [52, 67],
      [48, 64],
      [55, 61],
      [63, 59],
      [65, 57],
      [58, 55],
      [45, 53],
      [38, 52],
      [42, 49],
      [52, 47],
      [57, 45],
      [50, 43],
      [40, 42],
      [37, 40],
      [42, 37],
      [55, 36],
      [60, 35],
      [52, 32],
      [44, 29],
      [42, 27],
      [50, 25],
      [53, 23],
      [45, 21],
      [40, 19],
      [42, 17],
      [50, 15],
      [57, 13],
      [55, 11],
      [48, 10],
      [46, 8],
      [50, 6],
    ],
  },
  cyl: {
    img: 'mapa-amazonia',
    nombre: 'Del río al árbol de los libros',
    zonas: ['La playa', 'El pueblo', 'La selva', 'El curiche', 'La pampa', 'El árbol'],
    camino: [
      [50, 86],
      [48, 82],
      [46, 78],
      [52, 76],
      [60, 73],
      [58, 70],
      [50, 68],
      [42, 66],
      [43, 63],
      [47, 60],
      [42, 57],
      [38, 53],
      [40, 50],
      [40, 47],
      [45, 45],
      [58, 43],
      [65, 41],
      [62, 39],
      [55, 37],
      [45, 36],
      [42, 34],
      [48, 33],
      [60, 31],
      [68, 29],
      [65, 27],
      [55, 26],
      [45, 25],
      [38, 24],
      [42, 22],
      [52, 21],
      [60, 19],
      [58, 17],
      [52, 16],
      [48, 14],
      [50, 12],
    ],
  },
  // Secundaria (04-11-2026): las cinco capacidades de la Estrategia, del salar
  // de Uyuni a la Puerta del Sol, con el Illimani al fondo.
  sec: {
    img: 'mapa-altiplano',
    nombre: 'Del salar a la Puerta del Sol',
    zonas: ['El salar', 'La laguna', 'El pueblo', 'El cerro', 'La Puerta del Sol'],
    camino: [
      [50, 97],
      [49, 92],
      [57, 89],
      [65, 85],
      [62, 81],
      [50, 78],
      [46, 74],
      [56, 71],
      [63, 67],
      [58, 63],
      [46, 60],
      [40, 58],
      [48, 55],
      [57, 53],
      [60, 51],
      [52, 49],
      [40, 47],
      [35, 45],
      [40, 43],
      [50, 41],
      [55, 38],
      [50, 36],
      [52, 33],
      [60, 31],
      [68, 29],
      [68, 27],
      [60, 25],
      [48, 24],
      [40, 23],
      [38, 21],
      [45, 20],
      [51, 19],
    ],
  },
}

export const mapaDe = (area) => MAPAS[area] ?? MAPAS.mat

/**
 * `n` puntos repartidos parejo a lo largo del sendero, en % de la imagen. Se
 * mide en píxeles (no en %) porque la imagen es más alta que ancha: si no, los
 * tramos horizontales quedarían más apretados que los verticales.
 */
export function paradasDelMapa(camino, n) {
  const px = camino.map(([x, y]) => [(x * MAPA_ANCHO) / 100, (y * MAPA_ALTO) / 100])
  const acum = [0]
  for (let i = 1; i < px.length; i++)
    acum.push(acum[i - 1] + Math.hypot(px[i][0] - px[i - 1][0], px[i][1] - px[i - 1][1]))
  const total = acum.at(-1)
  const margen = total * 0.02
  const enLargo = (d) => {
    let i = 1
    while (i < acum.length - 1 && acum[i] < d) i++
    const f = (d - acum[i - 1]) / (acum[i] - acum[i - 1] || 1)
    return {
      x: ((px[i - 1][0] + (px[i][0] - px[i - 1][0]) * f) / MAPA_ANCHO) * 100,
      y: ((px[i - 1][1] + (px[i][1] - px[i - 1][1]) * f) / MAPA_ALTO) * 100,
      tramo: i,
    }
  }
  return Array.from({ length: n }, (_, k) =>
    enLargo(n === 1 ? margen : margen + ((total - 2 * margen) * k) / (n - 1)),
  )
}

/** El trazo recorrido hasta la parada `k`, para pintarlo con huellas doradas. */
export function rutaHasta(camino, paradas, k) {
  const p = paradas[Math.max(0, Math.min(k, paradas.length - 1))]
  if (!p) return ''
  return [...camino.slice(0, p.tramo), [p.x, p.y]]
    .map(([x, y]) => `${((x * MAPA_ANCHO) / 100).toFixed(1)},${((y * MAPA_ALTO) / 100).toFixed(1)}`)
    .join(' ')
}

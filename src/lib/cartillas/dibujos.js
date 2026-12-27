import { dibujarFigura } from '../dinamicasPrimariaFiguras.js'

/**
 * Los dibujos de la cartilla de Educación Física: escenas de contorno para
 * colorear (05-10-2026). Trazados con vectores, como los de las dinámicas: pesan
 * bytes, salen nítidos en cualquier impresora y no dependen de imágenes.
 *
 * Todo se rellena de BLANCO y se perfila en negro: así una pieza tapa a la que
 * está detrás —el brazo de adelante tapa al torso— y el niño ve formas cerradas
 * que puede pintar, como en un libro de colorear.
 */

const NEGRO = [20, 24, 32]
const BLANCO = [255, 255, 255]

function trazo(doc, ancho = 0.55) {
  doc.setDrawColor(...NEGRO)
  doc.setFillColor(...BLANCO)
  doc.setLineWidth(ancho)
}

/** Un polígono cerrado por sus puntos absolutos. */
export function poligono(doc, puntos, estilo = 'FD') {
  const rel = puntos.slice(1).map((p, i) => [p[0] - puntos[i][0], p[1] - puntos[i][1]])
  doc.lines(rel, puntos[0][0], puntos[0][1], [1, 1], estilo, true)
}

/** Una curva de Bézier suelta de (x0,y0) a (x3,y3). */
function curva(doc, x0, y0, x1, y1, x2, y2, x3, y3) {
  doc.lines([[x1 - x0, y1 - y0, x2 - x0, y2 - y0, x3 - x0, y3 - y0]], x0, y0, [1, 1], 'S')
}

/** Una «cápsula»: un brazo o una pierna, de (x1,y1) a (x2,y2) con radio r. */
function capsula(doc, x1, y1, x2, y2, r) {
  const largo = Math.hypot(x2 - x1, y2 - y1) || 0.001
  const dx = (x2 - x1) / largo
  const dy = (y2 - y1) / largo
  const base = Math.atan2(dy, dx)
  const pts = []
  for (let i = 0; i <= 8; i += 1) {
    const a = base - Math.PI / 2 + (i * Math.PI) / 8
    pts.push([x2 + r * Math.cos(a), y2 + r * Math.sin(a)])
  }
  for (let i = 0; i <= 8; i += 1) {
    const a = base + Math.PI / 2 + (i * Math.PI) / 8
    pts.push([x1 + r * Math.cos(a), y1 + r * Math.sin(a)])
  }
  poligono(doc, pts)
}

// ── Personas ────────────────────────────────────────────────────────────────
//
// Cada pose son las articulaciones en un cuerpo de alto 1, con los pies en
// y = 1 y x = 0 al centro. «a» es el brazo/pierna de atrás y «d» el de adelante.

const POSES = {
  correr: {
    torso: [
      [0.03, 0.27],
      [0, 0.55],
    ],
    brazoA: [
      [-0.11, 0.37],
      [-0.16, 0.47],
    ],
    brazoD: [
      [0.13, 0.37],
      [0.21, 0.28],
    ],
    piernaA: [
      [-0.09, 0.74],
      [-0.24, 0.85],
    ],
    piernaD: [
      [0.15, 0.69],
      [0.1, 0.93],
    ],
  },
  patear: {
    torso: [
      [-0.02, 0.27],
      [0, 0.55],
    ],
    brazoA: [
      [-0.15, 0.36],
      [-0.28, 0.4],
    ],
    brazoD: [
      [0.14, 0.35],
      [0.26, 0.29],
    ],
    piernaA: [
      [-0.03, 0.77],
      [-0.04, 0.99],
    ],
    piernaD: [
      [0.13, 0.71],
      [0.31, 0.78],
    ],
  },
  voleo: {
    torso: [
      [0, 0.27],
      [0, 0.55],
    ],
    brazoA: [
      [-0.11, 0.15],
      [-0.08, 0.02],
    ],
    brazoD: [
      [0.11, 0.15],
      [0.08, 0.02],
    ],
    piernaA: [
      [-0.08, 0.77],
      [-0.1, 0.99],
    ],
    piernaD: [
      [0.08, 0.77],
      [0.1, 0.99],
    ],
  },
  lanzar: {
    torso: [
      [-0.02, 0.27],
      [0, 0.55],
    ],
    brazoA: [
      [-0.13, 0.19],
      [-0.17, 0.05],
    ],
    brazoD: [
      [0.13, 0.36],
      [0.22, 0.31],
    ],
    piernaA: [
      [-0.1, 0.76],
      [-0.17, 0.98],
    ],
    piernaD: [
      [0.1, 0.75],
      [0.15, 0.98],
    ],
  },
  equilibrio: {
    torso: [
      [0, 0.27],
      [0, 0.55],
    ],
    brazoA: [
      [-0.16, 0.28],
      [-0.31, 0.25],
    ],
    brazoD: [
      [0.16, 0.28],
      [0.31, 0.25],
    ],
    piernaA: [
      [0, 0.77],
      [0, 0.99],
    ],
    piernaD: [
      [0.14, 0.63],
      [0.08, 0.78],
    ],
  },
  saltarCuerda: {
    torso: [
      [0, 0.25],
      [0, 0.53],
    ],
    brazoA: [
      [-0.12, 0.37],
      [-0.18, 0.49],
    ],
    brazoD: [
      [0.12, 0.37],
      [0.18, 0.49],
    ],
    piernaA: [
      [-0.05, 0.73],
      [-0.06, 0.92],
    ],
    piernaD: [
      [0.05, 0.73],
      [0.06, 0.92],
    ],
  },
  festejar: {
    torso: [
      [0, 0.27],
      [0, 0.55],
    ],
    brazoA: [
      [-0.13, 0.16],
      [-0.21, 0.03],
    ],
    brazoD: [
      [0.13, 0.16],
      [0.21, 0.03],
    ],
    piernaA: [
      [-0.07, 0.77],
      [-0.1, 0.99],
    ],
    piernaD: [
      [0.07, 0.77],
      [0.1, 0.99],
    ],
  },
}

/** Dónde quedan las manos y el pie de adelante de una pose (para ponerle el balón). */
export function puntosDePose(pose, cx, piso, alto) {
  const P = POSES[pose] ?? POSES.festejar
  const a = ([x, y]) => [cx + x * alto, piso - (1 - y) * alto]
  return {
    manoA: a(P.brazoA[1]),
    manoD: a(P.brazoD[1]),
    pieD: a(P.piernaD[1]),
    cabeza: a([P.torso[0][0], 0.12]),
  }
}

/** Un niño o niña de contorno, de `alto` mm, parado sobre `piso` y centrado en `cx`. */
export function persona(doc, pose, cx, piso, alto, { espejo = false } = {}) {
  const P = POSES[pose] ?? POSES.festejar
  const s = espejo ? -1 : 1
  const a = ([x, y]) => [cx + s * x * alto, piso - (1 - y) * alto]
  const hombroA = a([P.torso[0][0] - 0.07, 0.3])
  const hombroD = a([P.torso[0][0] + 0.07, 0.3])
  const cadera = a([P.torso[1][0], P.torso[1][1] - 0.04])
  const caderaA = a([P.torso[1][0] - 0.05, P.torso[1][1]])
  const caderaD = a([P.torso[1][0] + 0.05, P.torso[1][1]])
  const rB = alto * 0.038
  const rP = alto * 0.047
  trazo(doc)
  const extremidad = (desde, [codo, mano], r, zapato) => {
    const c = a(codo)
    const m = a(mano)
    capsula(doc, ...desde, ...c, r)
    capsula(doc, ...c, ...m, r * 0.92)
    if (zapato) doc.ellipse(m[0] + s * r * 0.6, m[1] + r * 0.2, r * 1.5, r * 0.9, 'FD')
    else doc.circle(m[0], m[1], r * 1.15, 'FD')
  }
  // De atrás hacia adelante: lo de adelante tapa lo de atrás.
  extremidad(hombroA, P.brazoA, rB, false)
  extremidad(caderaA, P.piernaA, rP, true)
  // El torso con su short: una cápsula ancha y una franja a la cintura.
  const cuello = a([P.torso[0][0], 0.3])
  capsula(doc, ...cuello, ...cadera, alto * 0.11)
  // El short: una franja a la altura de la cintura.
  const [sx, sy] = a([P.torso[1][0], P.torso[1][1] - 0.07])
  doc.line(sx - alto * 0.105, sy, sx + alto * 0.105, sy)
  extremidad(caderaD, P.piernaD, rP, true)
  extremidad(hombroD, P.brazoD, rB, false)
  // La cabeza, con pelo, ojos y sonrisa: sin cara no es un niño, es un muñeco.
  const [hx, hy] = a([P.torso[0][0], 0.12])
  const rc = alto * 0.1
  doc.circle(hx, hy, rc, 'FD')
  doc.setFillColor(...NEGRO)
  doc.circle(hx - rc * 0.35, hy - rc * 0.05, rc * 0.09, 'F')
  doc.circle(hx + rc * 0.35, hy - rc * 0.05, rc * 0.09, 'F')
  doc.setFillColor(...BLANCO)
  curva(
    doc,
    hx - rc * 0.38,
    hy + rc * 0.3,
    hx - rc * 0.15,
    hy + rc * 0.58,
    hx + rc * 0.15,
    hy + rc * 0.58,
    hx + rc * 0.38,
    hy + rc * 0.3,
  )
  // El pelo: un casquete sobre la frente.
  curva(
    doc,
    hx - rc * 0.98,
    hy - rc * 0.15,
    hx - rc * 0.7,
    hy - rc * 1.45,
    hx + rc * 0.7,
    hy - rc * 1.45,
    hx + rc * 0.98,
    hy - rc * 0.15,
  )
  curva(
    doc,
    hx - rc * 0.98,
    hy - rc * 0.15,
    hx - rc * 0.4,
    hy - rc * 0.55,
    hx + rc * 0.4,
    hy - rc * 0.55,
    hx + rc * 0.98,
    hy - rc * 0.15,
  )
  // El número de la camiseta: un círculo para que pongan el suyo.
  const [tx, ty] = a([(P.torso[0][0] + P.torso[1][0]) / 2, 0.4])
  doc.circle(tx, ty, alto * 0.035, 'S')
}

// ── Objetos ─────────────────────────────────────────────────────────────────

/** Una silueta hecha de círculos, sin las líneas de adentro: [[cx, cy, r]]. */
function circulosUnidos(doc, circulos) {
  trazo(doc, 0.6)
  for (const [cx, cy, r] of circulos) doc.circle(cx, cy, r, 'FD')
  doc.setFillColor(...BLANCO)
  for (const [cx, cy, r] of circulos) doc.circle(cx, cy, Math.max(0.1, r - 0.45), 'F')
}

export function nube(doc, cx, cy, t) {
  const r = t / 2
  circulosUnidos(doc, [
    [cx - r * 0.5, cy + r * 0.1, r * 0.4],
    [cx, cy - r * 0.12, r * 0.52],
    [cx + r * 0.5, cy + r * 0.1, r * 0.4],
    [cx - r * 0.15, cy + r * 0.22, r * 0.36],
    [cx + r * 0.2, cy + r * 0.22, r * 0.36],
  ])
}

export function balonFutbol(doc, cx, cy, r) {
  trazo(doc)
  doc.circle(cx, cy, r, 'FD')
  const pent = (x, y, rr, giro = 0) =>
    Array.from({ length: 5 }, (_, i) => {
      const ang = -Math.PI / 2 + giro + (i * 2 * Math.PI) / 5
      return [x + rr * Math.cos(ang), y + rr * Math.sin(ang)]
    })
  const centro = pent(cx, cy, r * 0.33)
  poligono(doc, centro)
  // De cada punta sale una costura hacia el borde: es lo que lo hace «de fútbol».
  centro.forEach(([x, y]) => {
    const ang = Math.atan2(y - cy, x - cx)
    doc.line(x, y, cx + r * 0.78 * Math.cos(ang), cy + r * 0.78 * Math.sin(ang))
  })
  for (let i = 0; i < 5; i += 1) {
    const ang = -Math.PI / 2 + Math.PI / 5 + (i * 2 * Math.PI) / 5
    const px = cx + r * 0.88 * Math.cos(ang)
    const py = cy + r * 0.88 * Math.sin(ang)
    doc.circle(px, py, r * 0.13, 'FD')
  }
}

export function balonVoley(doc, cx, cy, r) {
  trazo(doc)
  doc.circle(cx, cy, r, 'FD')
  curva(
    doc,
    cx - r * 0.95,
    cy - r * 0.3,
    cx - r * 0.3,
    cy - r * 0.1,
    cx + r * 0.2,
    cy - r * 0.6,
    cx + r * 0.35,
    cy - r * 0.93,
  )
  curva(
    doc,
    cx - r * 0.2,
    cy + r * 0.98,
    cx - r * 0.1,
    cy + r * 0.3,
    cx + r * 0.5,
    cy - r * 0.1,
    cx + r * 0.98,
    cy + r * 0.05,
  )
  curva(
    doc,
    cx - r * 0.85,
    cy + r * 0.5,
    cx - r * 0.4,
    cy + r * 0.2,
    cx - r * 0.2,
    cy - r * 0.2,
    cx - r * 0.15,
    cy - r * 0.3,
  )
}

export function balonBasquet(doc, cx, cy, r) {
  trazo(doc)
  doc.circle(cx, cy, r, 'FD')
  doc.line(cx - r, cy, cx + r, cy)
  doc.line(cx, cy - r, cx, cy + r)
  curva(
    doc,
    cx - r * 0.7,
    cy - r * 0.7,
    cx - r * 0.25,
    cy - r * 0.3,
    cx - r * 0.25,
    cy + r * 0.3,
    cx - r * 0.7,
    cy + r * 0.7,
  )
  curva(
    doc,
    cx + r * 0.7,
    cy - r * 0.7,
    cx + r * 0.25,
    cy - r * 0.3,
    cx + r * 0.25,
    cy + r * 0.3,
    cx + r * 0.7,
    cy + r * 0.7,
  )
}

/** Balón de líneas suaves (balonmano, juegos): dos costuras curvas. */
export function balon(doc, cx, cy, r) {
  trazo(doc)
  doc.circle(cx, cy, r, 'FD')
  curva(
    doc,
    cx - r * 0.95,
    cy - r * 0.2,
    cx - r * 0.3,
    cy + r * 0.3,
    cx + r * 0.3,
    cy + r * 0.3,
    cx + r * 0.95,
    cy - r * 0.2,
  )
  curva(
    doc,
    cx - r * 0.2,
    cy - r * 0.97,
    cx + r * 0.25,
    cy - r * 0.4,
    cx + r * 0.25,
    cy + r * 0.4,
    cx - r * 0.2,
    cy + r * 0.97,
  )
}

/** Un arco de fútbol/balonmano con su red, visto de frente. */
export function arco(doc, x, y, w, h) {
  trazo(doc, 0.7)
  doc.rect(x, y, w, h, 'FD')
  doc.setLineWidth(0.25)
  for (let i = 1; i < 6; i += 1) doc.line(x + (i * w) / 6, y, x + (i * w) / 6, y + h)
  for (let i = 1; i < 4; i += 1) doc.line(x, y + (i * h) / 4, x + w, y + (i * h) / 4)
  doc.setLineWidth(1.4)
  doc.line(x, y + h, x, y)
  doc.line(x, y, x + w, y)
  doc.line(x + w, y, x + w, y + h)
}

/** Tablero y aro de básquet. */
export function canasta(doc, x, y, w) {
  trazo(doc, 0.6)
  doc.rect(x + w * 0.42, y + w * 1.6, w * 0.16, w * 1.6, 'FD') // poste
  doc.rect(x, y, w, w * 0.68, 'FD') // tablero
  doc.rect(x + w * 0.32, y + w * 0.26, w * 0.36, w * 0.3, 'S')
  doc.ellipse(x + w / 2, y + w * 0.74, w * 0.28, w * 0.07, 'FD')
  doc.setLineWidth(0.3)
  for (let i = 0; i <= 4; i += 1) {
    const xa = x + w * 0.22 + (i * w * 0.56) / 4
    const xb = x + w * 0.32 + (i * w * 0.36) / 4
    doc.line(xa, y + w * 0.76, xb, y + w * 1.1)
  }
  doc.line(x + w * 0.28, y + w * 0.9, x + w * 0.72, y + w * 0.9)
  doc.line(x + w * 0.32, y + w * 1.1, x + w * 0.68, y + w * 1.1)
  doc.rect(x + w * 0.42, y + w * 0.68, w * 0.16, w * 0.92, 'FD')
}

export function valla(doc, x, piso, w) {
  trazo(doc, 0.6)
  const h = w * 0.7
  doc.rect(x, piso - h, w * 0.08, h, 'FD')
  doc.rect(x + w * 0.92, piso - h, w * 0.08, h, 'FD')
  doc.rect(x - w * 0.04, piso - h - w * 0.02, w * 1.08, w * 0.14, 'FD')
  doc.rect(x - w * 0.08, piso - w * 0.04, w * 0.24, w * 0.04, 'FD')
  doc.rect(x + w * 0.84, piso - w * 0.04, w * 0.24, w * 0.04, 'FD')
}

export function cono(doc, cx, piso, alto) {
  trazo(doc, 0.55)
  const w = alto * 0.7
  poligono(doc, [
    [cx - w / 2, piso],
    [cx + w / 2, piso],
    [cx + w * 0.08, piso - alto],
    [cx - w * 0.08, piso - alto],
  ])
  doc.line(cx - w * 0.36, piso - alto * 0.3, cx + w * 0.36, piso - alto * 0.3)
  doc.line(cx - w * 0.24, piso - alto * 0.62, cx + w * 0.24, piso - alto * 0.62)
  doc.rect(cx - w * 0.65, piso - alto * 0.06, w * 1.3, alto * 0.06, 'FD')
}

export function trofeo(doc, cx, base, alto) {
  trazo(doc, 0.6)
  const w = alto * 0.62
  // Asas primero: la copa las tapa por dentro.
  doc.circle(cx - w * 0.5, base - alto * 0.78, w * 0.2, 'FD')
  doc.circle(cx + w * 0.5, base - alto * 0.78, w * 0.2, 'FD')
  poligono(doc, [
    [cx - w * 0.55, base - alto],
    [cx + w * 0.55, base - alto],
    [cx + w * 0.42, base - alto * 0.6],
    [cx + w * 0.1, base - alto * 0.42],
    [cx - w * 0.1, base - alto * 0.42],
    [cx - w * 0.42, base - alto * 0.6],
  ])
  doc.rect(cx - w * 0.08, base - alto * 0.42, w * 0.16, alto * 0.18, 'FD')
  doc.rect(cx - w * 0.32, base - alto * 0.24, w * 0.64, alto * 0.1, 'FD')
  doc.rect(cx - w * 0.44, base - alto * 0.14, w * 0.88, alto * 0.14, 'FD')
  dibujarFigura(doc, 'estrella', cx, base - alto * 0.78, w * 0.32, { color: NEGRO })
}

export function medalla(doc, cx, cy, r) {
  trazo(doc, 0.55)
  poligono(doc, [
    [cx - r * 0.9, cy - r * 2.4],
    [cx - r * 0.35, cy - r * 2.4],
    [cx + r * 0.2, cy - r * 0.8],
    [cx - r * 0.3, cy - r * 0.7],
  ])
  poligono(doc, [
    [cx + r * 0.9, cy - r * 2.4],
    [cx + r * 0.35, cy - r * 2.4],
    [cx - r * 0.2, cy - r * 0.8],
    [cx + r * 0.3, cy - r * 0.7],
  ])
  doc.circle(cx, cy, r, 'FD')
  doc.circle(cx, cy, r * 0.72, 'S')
  dibujarFigura(doc, 'estrella', cx, cy, r * 0.9, { color: NEGRO })
}

/** Paleta de tenis de mesa, inclinada. */
export function paleta(doc, cx, cy, r) {
  trazo(doc, 0.6)
  capsula(doc, cx + r * 0.6, cy + r * 0.7, cx + r * 1.5, cy + r * 1.6, r * 0.22)
  doc.circle(cx, cy, r, 'FD')
  doc.circle(cx, cy, r * 0.82, 'S')
}

export function mesaTenis(doc, x, piso, w) {
  trazo(doc, 0.6)
  const h = w * 0.3
  const y = piso - w * 0.35
  doc.rect(x + w * 0.06, y + h * 0.3, w * 0.03, piso - y - h * 0.3, 'FD')
  doc.rect(x + w * 0.91, y + h * 0.3, w * 0.03, piso - y - h * 0.3, 'FD')
  poligono(doc, [
    [x + w * 0.12, y - h * 0.4],
    [x + w * 0.88, y - h * 0.4],
    [x + w, y + h * 0.3],
    [x, y + h * 0.3],
  ])
  doc.line(x + w / 2, y - h * 0.4, x + w / 2, y + h * 0.3)
  // La red, de canto.
  doc.rect(x + w * 0.47, y - h * 0.75, w * 0.06, h * 0.7, 'FD')
  doc.setLineWidth(0.2)
  for (let i = 1; i < 4; i += 1)
    doc.line(
      x + w * 0.47,
      y - h * 0.75 + (i * h * 0.7) / 4,
      x + w * 0.53,
      y - h * 0.75 + (i * h * 0.7) / 4,
    )
}

/** Pieza de ajedrez de contorno: torre, peón o rey. */
export function piezaAjedrez(doc, tipo, cx, base, alto) {
  trazo(doc, 0.6)
  const w = alto * 0.55
  doc.rect(cx - w / 2, base - alto * 0.12, w, alto * 0.12, 'FD')
  doc.rect(cx - w * 0.38, base - alto * 0.2, w * 0.76, alto * 0.08, 'FD')
  if (tipo === 'torre') {
    poligono(doc, [
      [cx - w * 0.28, base - alto * 0.2],
      [cx + w * 0.28, base - alto * 0.2],
      [cx + w * 0.22, base - alto * 0.72],
      [cx - w * 0.22, base - alto * 0.72],
    ])
    poligono(doc, [
      [cx - w * 0.36, base - alto * 0.72],
      [cx + w * 0.36, base - alto * 0.72],
      [cx + w * 0.36, base - alto],
      [cx + w * 0.2, base - alto],
      [cx + w * 0.2, base - alto * 0.9],
      [cx + w * 0.08, base - alto * 0.9],
      [cx + w * 0.08, base - alto],
      [cx - w * 0.08, base - alto],
      [cx - w * 0.08, base - alto * 0.9],
      [cx - w * 0.2, base - alto * 0.9],
      [cx - w * 0.2, base - alto],
      [cx - w * 0.36, base - alto],
    ])
    return
  }
  poligono(doc, [
    [cx - w * 0.3, base - alto * 0.2],
    [cx + w * 0.3, base - alto * 0.2],
    [cx + w * 0.12, base - alto * (tipo === 'rey' ? 0.72 : 0.55)],
    [cx - w * 0.12, base - alto * (tipo === 'rey' ? 0.72 : 0.55)],
  ])
  if (tipo === 'rey') {
    doc.ellipse(cx, base - alto * 0.76, w * 0.3, alto * 0.06, 'FD')
    doc.rect(cx - w * 0.06, base - alto, w * 0.12, alto * 0.22, 'FD')
    doc.rect(cx - w * 0.18, base - alto * 0.93, w * 0.36, alto * 0.07, 'FD')
  } else {
    doc.ellipse(cx, base - alto * 0.56, w * 0.26, alto * 0.05, 'FD')
    doc.circle(cx, base - alto * 0.72, w * 0.24, 'FD')
  }
}

export function vasoDeAgua(doc, cx, base, alto) {
  trazo(doc, 0.6)
  const w = alto * 0.7
  poligono(doc, [
    [cx - w / 2, base - alto],
    [cx + w / 2, base - alto],
    [cx + w * 0.38, base],
    [cx - w * 0.38, base],
  ])
  doc.line(cx - w * 0.46, base - alto * 0.7, cx + w * 0.46, base - alto * 0.7)
  dibujarFigura(doc, 'gota', cx, base - alto * 0.38, alto * 0.32, { color: NEGRO })
}

export function manzana(doc, cx, cy, r) {
  circulosUnidos(doc, [
    [cx - r * 0.38, cy, r * 0.75],
    [cx + r * 0.38, cy, r * 0.75],
    [cx, cy + r * 0.2, r * 0.7],
  ])
  doc.line(cx, cy - r * 0.55, cx + r * 0.1, cy - r * 1.05)
  doc.ellipse(cx + r * 0.38, cy - r * 0.95, r * 0.28, r * 0.13, 'FD')
}

export function jabon(doc, cx, cy, w) {
  trazo(doc, 0.6)
  doc.roundedRect(cx - w / 2, cy - w * 0.28, w, w * 0.56, w * 0.18, w * 0.18, 'FD')
  ;[
    [0.35, -0.55, 0.12],
    [0.05, -0.7, 0.09],
    [-0.3, -0.6, 0.1],
  ].forEach(([dx, dy, rr]) => doc.circle(cx + dx * w, cy + dy * w, rr * w, 'FD'))
}

export function trompo(doc, cx, cy, alto) {
  trazo(doc, 0.6)
  const w = alto * 0.75
  poligono(doc, [
    [cx - w / 2, cy - alto * 0.2],
    [cx + w / 2, cy - alto * 0.2],
    [cx, cy + alto * 0.5],
  ])
  doc.ellipse(cx, cy - alto * 0.2, w / 2, alto * 0.12, 'FD')
  doc.rect(cx - w * 0.08, cy - alto * 0.5, w * 0.16, alto * 0.22, 'FD')
  doc.line(cx - w * 0.4, cy - alto * 0.05, cx + w * 0.4, cy - alto * 0.05)
  doc.line(cx - w * 0.3, cy + alto * 0.1, cx + w * 0.3, cy + alto * 0.1)
}

export function colchoneta(doc, x, piso, w) {
  trazo(doc, 0.6)
  doc.roundedRect(x, piso - w * 0.1, w, w * 0.1, 2, 2, 'FD')
  doc.setLineWidth(0.3)
  for (let i = 1; i < 4; i += 1) doc.line(x + (i * w) / 4, piso - w * 0.1, x + (i * w) / 4, piso)
}

/** Banderines colgados en una pita, para la feria. */
export function banderines(doc, x, y, w, n = 7) {
  trazo(doc, 0.5)
  curva(doc, x, y, x + w * 0.3, y + 6, x + w * 0.7, y + 6, x + w, y)
  const paso = w / n
  for (let i = 0; i < n; i += 1) {
    const x0 = x + i * paso + paso * 0.1
    const t = (i + 0.5) / n
    const yy = y + 4.5 * 4 * t * (1 - t)
    poligono(doc, [
      [x0, yy],
      [x0 + paso * 0.8, yy],
      [x0 + paso * 0.4, yy + paso * 0.9],
    ])
  }
}

/** Unas tijeras chiquitas, para «recorta por la línea punteada». */
export function tijeras(doc, x, y, t = 5) {
  doc.setDrawColor(...NEGRO)
  doc.setFillColor(...BLANCO)
  doc.setLineWidth(0.4)
  doc.circle(x, y - t * 0.35, t * 0.28, 'FD')
  doc.circle(x, y + t * 0.35, t * 0.28, 'FD')
  doc.line(x + t * 0.2, y - t * 0.2, x + t * 1.3, y + t * 0.25)
  doc.line(x + t * 0.2, y + t * 0.2, x + t * 1.3, y - t * 0.25)
}

// ── Escenas ─────────────────────────────────────────────────────────────────

/** Las escenas sin persona: ahí no hay camiseta a la que ponerle número. */
export const SIN_PERSONA = new Set(['ajedrez', 'tenisMesa'])

function piso(doc, x, y, w) {
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.5)
  doc.line(x, y, x + w, y)
  doc.setLineWidth(0.25)
  for (let i = 0; i < 9; i += 1) {
    const xx = x + 6 + i * (w / 9)
    doc.line(xx, y + 2.5, xx + 3, y + 2.5)
  }
}

/**
 * La escena para colorear de un deporte, dentro de la caja (x, y, w, h).
 * Siempre: piso, la persona en su gesto, el material del deporte y un sol o
 * una nube para que haya cielo que pintar.
 */
export function escena(doc, nombre, x, y, w, h) {
  const suelo = y + h - 6
  const alto = Math.min(h - 14, w * 0.42)
  const cx = x + w * 0.36
  const cielo = () => {
    dibujarFigura(doc, 'sol', x + w * 0.1, y + h * 0.18, h * 0.24, { color: NEGRO })
    nube(doc, x + w * 0.62, y + h * 0.16, h * 0.26)
  }
  switch (nombre) {
    case 'futbol': {
      cielo()
      arco(doc, x + w * 0.66, suelo - alto * 0.62, w * 0.3, alto * 0.62)
      persona(doc, 'patear', cx, suelo, alto)
      const { pieD } = puntosDePose('patear', cx, suelo, alto)
      balonFutbol(doc, pieD[0] + alto * 0.1, suelo - alto * 0.08, alto * 0.08)
      break
    }
    case 'voleibol': {
      dibujarFigura(doc, 'sol', x + w * 0.1, y + h * 0.18, h * 0.24, { color: NEGRO })
      // La red a la derecha, con sus postes.
      trazo(doc, 0.6)
      doc.rect(x + w * 0.62, suelo - alto * 1.05, w * 0.012, alto * 1.05, 'FD')
      doc.rect(x + w * 0.95, suelo - alto * 1.05, w * 0.012, alto * 1.05, 'FD')
      doc.rect(x + w * 0.63, suelo - alto * 1.02, w * 0.32, alto * 0.22, 'FD')
      doc.setLineWidth(0.25)
      for (let i = 1; i < 10; i += 1)
        doc.line(
          x + w * 0.63 + (i * w * 0.32) / 10,
          suelo - alto * 1.02,
          x + w * 0.63 + (i * w * 0.32) / 10,
          suelo - alto * 0.8,
        )
      for (let i = 1; i < 3; i += 1)
        doc.line(
          x + w * 0.63,
          suelo - alto * 1.02 + (i * alto * 0.22) / 3,
          x + w * 0.95,
          suelo - alto * 1.02 + (i * alto * 0.22) / 3,
        )
      persona(doc, 'voleo', cx, suelo, alto)
      balonVoley(doc, cx, suelo - alto * 1.08, alto * 0.09)
      break
    }
    case 'baloncesto': {
      dibujarFigura(doc, 'sol', x + w * 0.1, y + h * 0.18, h * 0.24, { color: NEGRO })
      const ancho = Math.min(alto * 0.38, (suelo - y - 2) / 3.2)
      canasta(doc, x + w * 0.72, suelo - ancho * 3.2, ancho)
      persona(doc, 'voleo', cx, suelo, alto)
      balonBasquet(doc, cx + alto * 0.02, suelo - alto * 1.08, alto * 0.09)
      break
    }
    case 'atletismo': {
      cielo()
      persona(doc, 'correr', cx, suelo - alto * 0.03, alto)
      valla(doc, x + w * 0.62, suelo, alto * 0.42)
      // La meta: una cinta entre dos postes.
      trazo(doc, 0.5)
      doc.rect(x + w * 0.9, suelo - alto * 0.75, 2, alto * 0.75, 'FD')
      doc.setLineDashPattern([2, 1.5], 0)
      doc.line(x + w * 0.82, suelo - alto * 0.55, x + w * 0.9, suelo - alto * 0.55)
      doc.setLineDashPattern([], 0)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(9)
      doc.setTextColor(...NEGRO)
      doc.text('META', x + w * 0.9 + 1, suelo - alto * 0.8, { align: 'center' })
      break
    }
    case 'ajedrez': {
      // Un pedazo de tablero en perspectiva sencilla y tres piezas encima.
      const lado = Math.min(w * 0.13, h * 0.2)
      const x0 = x + w / 2 - lado * 3
      const y0 = suelo - lado * 2
      doc.setDrawColor(...NEGRO)
      doc.setLineWidth(0.4)
      for (let f = 0; f < 2; f += 1)
        for (let c = 0; c < 6; c += 1) {
          if ((f + c) % 2) doc.setFillColor(200, 200, 200)
          else doc.setFillColor(...BLANCO)
          doc.rect(x0 + c * lado, y0 + f * lado, lado, lado, 'FD')
        }
      piezaAjedrez(doc, 'torre', x0 + lado * 1.5, y0 + lado * 0.9, h * 0.5)
      piezaAjedrez(doc, 'rey', x0 + lado * 3, y0 + lado * 0.9, h * 0.62)
      piezaAjedrez(doc, 'peon', x0 + lado * 4.5, y0 + lado * 0.9, h * 0.38)
      dibujarFigura(doc, 'estrella', x + w * 0.1, y + h * 0.2, h * 0.18, { color: NEGRO })
      dibujarFigura(doc, 'estrella', x + w * 0.9, y + h * 0.25, h * 0.14, { color: NEGRO })
      return
    }
    case 'tenisMesa': {
      cielo()
      mesaTenis(doc, x + w * 0.15, suelo, w * 0.7)
      paleta(doc, x + w * 0.1, suelo - h * 0.55, h * 0.12)
      paleta(doc, x + w * 0.82, suelo - h * 0.6, h * 0.12)
      doc.circle(x + w * 0.5, suelo - h * 0.62, h * 0.035, 'FD')
      break
    }
    case 'gimnasia': {
      dibujarFigura(doc, 'estrella', x + w * 0.12, y + h * 0.2, h * 0.18, { color: NEGRO })
      dibujarFigura(doc, 'estrella', x + w * 0.85, y + h * 0.25, h * 0.16, { color: NEGRO })
      colchoneta(doc, x + w * 0.15, suelo, w * 0.7)
      persona(doc, 'equilibrio', x + w / 2, suelo - w * 0.07, alto * 0.95)
      break
    }
    case 'capacidades': {
      cielo()
      persona(doc, 'saltarCuerda', cx, suelo - alto * 0.06, alto)
      // La cuerda: un arco que pasa sobre la cabeza.
      const { manoA, manoD } = puntosDePose('saltarCuerda', cx, suelo - alto * 0.06, alto)
      doc.setDrawColor(...NEGRO)
      doc.setLineWidth(0.8)
      curva(
        doc,
        manoA[0],
        manoA[1],
        manoA[0] - alto * 0.3,
        suelo - alto * 1.25,
        manoD[0] + alto * 0.3,
        suelo - alto * 1.25,
        manoD[0],
        manoD[1],
      )
      cono(doc, x + w * 0.72, suelo, alto * 0.28)
      cono(doc, x + w * 0.88, suelo, alto * 0.28)
      break
    }
    case 'juegos': {
      cielo()
      persona(doc, 'festejar', cx, suelo, alto)
      trompo(doc, x + w * 0.66, suelo - alto * 0.28, alto * 0.42)
      balon(doc, x + w * 0.86, suelo - alto * 0.12, alto * 0.12)
      break
    }
    case 'salud': {
      dibujarFigura(doc, 'sol', x + w * 0.1, y + h * 0.18, h * 0.24, { color: NEGRO })
      persona(doc, 'festejar', cx, suelo, alto)
      vasoDeAgua(doc, x + w * 0.62, suelo, alto * 0.42)
      manzana(doc, x + w * 0.77, suelo - alto * 0.18, alto * 0.16)
      jabon(doc, x + w * 0.9, suelo - alto * 0.1, alto * 0.24)
      break
    }
    case 'balonmano': {
      cielo()
      arco(doc, x + w * 0.66, suelo - alto * 0.55, w * 0.3, alto * 0.55)
      persona(doc, 'lanzar', cx, suelo, alto)
      const { manoA } = puntosDePose('lanzar', cx, suelo, alto)
      balon(doc, manoA[0], manoA[1] - alto * 0.06, alto * 0.08)
      break
    }
    case 'matematica': {
      // En el aula: la pizarra con figuras y una suma, sin cielo.
      const bw = w * 0.42
      const bh = alto * 0.68
      const bx = x + w * 0.54
      const by = suelo - alto * 0.98
      trazo(doc, 0.6)
      doc.line(bx + bw * 0.15, by + bh, bx + bw * 0.1, suelo)
      doc.line(bx + bw * 0.85, by + bh, bx + bw * 0.9, suelo)
      doc.rect(bx, by, bw, bh, 'FD')
      dibujarFigura(doc, 'triangulo', bx + bw * 0.2, by + bh * 0.32, bh * 0.3, { color: NEGRO })
      dibujarFigura(doc, 'cuadrado', bx + bw * 0.5, by + bh * 0.32, bh * 0.26, { color: NEGRO })
      dibujarFigura(doc, 'circulo', bx + bw * 0.8, by + bh * 0.32, bh * 0.28, { color: NEGRO })
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(Math.min(28, Math.max(10, bh * 0.45)))
      doc.setTextColor(...NEGRO)
      doc.text('2 + 3 = 5', bx + bw / 2, by + bh * 0.82, { align: 'center' })
      persona(doc, 'festejar', cx, suelo, alto)
      break
    }
    case 'comunicacion': {
      // En el aula: la pizarra con letras y un libro abierto, sin cielo.
      const bw = w * 0.42
      const bh = alto * 0.68
      const bx = x + w * 0.54
      const by = suelo - alto * 0.98
      trazo(doc, 0.6)
      doc.line(bx + bw * 0.15, by + bh, bx + bw * 0.1, suelo)
      doc.line(bx + bw * 0.85, by + bh, bx + bw * 0.9, suelo)
      doc.rect(bx, by, bw, bh, 'FD')
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(Math.min(28, Math.max(10, bh * 0.45)))
      doc.setTextColor(...NEGRO)
      doc.text('Aa Bb', bx + bw / 2, by + bh * 0.42, { align: 'center' })
      doc.text('Leo', bx + bw / 2, by + bh * 0.82, { align: 'center' })
      persona(doc, 'festejar', cx, suelo, alto)
      break
    }
    case 'ciencias-naturales': {
      // En el aula: la pizarra con el sol y una planta que crece, sin cielo.
      const bw = w * 0.42
      const bh = alto * 0.68
      const bx = x + w * 0.54
      const by = suelo - alto * 0.98
      trazo(doc, 0.6)
      doc.line(bx + bw * 0.15, by + bh, bx + bw * 0.1, suelo)
      doc.line(bx + bw * 0.85, by + bh, bx + bw * 0.9, suelo)
      doc.rect(bx, by, bw, bh, 'FD')
      const sx = bx + bw * 0.28
      const sy = by + bh * 0.3
      const r = bh * 0.12
      doc.circle(sx, sy, r, 'S')
      for (let k = 0; k < 8; k++) {
        const a = (k * Math.PI) / 4
        doc.line(
          sx + Math.cos(a) * r * 1.3,
          sy + Math.sin(a) * r * 1.3,
          sx + Math.cos(a) * r * 1.9,
          sy + Math.sin(a) * r * 1.9,
        )
      }
      const px = bx + bw * 0.7
      const base = by + bh * 0.62
      doc.line(px, base, px, by + bh * 0.22)
      doc.ellipse(px - bh * 0.09, by + bh * 0.36, bh * 0.09, bh * 0.045, 'S')
      doc.ellipse(px + bh * 0.09, by + bh * 0.28, bh * 0.09, bh * 0.045, 'S')
      doc.line(px - bh * 0.16, base, px + bh * 0.16, base)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(Math.min(24, Math.max(9, bh * 0.34)))
      doc.setTextColor(...NEGRO)
      doc.text('Observo', bx + bw / 2, by + bh * 0.86, { align: 'center' })
      persona(doc, 'festejar', cx, suelo, alto)
      break
    }
    case 'ciencias-sociales': {
      // En el aula: la pizarra con una línea de tiempo y un mapa sencillo.
      const bw = w * 0.42
      const bh = alto * 0.68
      const bx = x + w * 0.54
      const by = suelo - alto * 0.98
      trazo(doc, 0.6)
      doc.line(bx + bw * 0.15, by + bh, bx + bw * 0.1, suelo)
      doc.line(bx + bw * 0.85, by + bh, bx + bw * 0.9, suelo)
      doc.rect(bx, by, bw, bh, 'FD')
      // Mapa: un contorno irregular con un punto.
      const mx = bx + bw * 0.12
      const my = by + bh * 0.12
      const mw = bw * 0.36
      const mh = bh * 0.42
      doc.lines(
        [
          [mw * 0.4, -mh * 0.1],
          [mw * 0.6, mh * 0.3],
          [-mw * 0.1, mh * 0.5],
          [-mw * 0.5, mh * 0.3],
          [-mw * 0.4, -mh * 0.4],
        ],
        mx,
        my + mh * 0.2,
        [1, 1],
        'S',
        true,
      )
      doc.circle(mx + mw * 0.5, my + mh * 0.5, bh * 0.025, 'F')
      // Línea de tiempo con tres marcas.
      const ly = by + bh * 0.36
      const lx0 = bx + bw * 0.56
      const lx1 = bx + bw * 0.92
      doc.line(lx0, ly, lx1, ly)
      for (let k = 0; k < 3; k++) {
        const tx = lx0 + ((lx1 - lx0) * (k + 0.5)) / 3
        doc.line(tx, ly - bh * 0.06, tx, ly + bh * 0.06)
      }
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(Math.min(24, Math.max(9, bh * 0.34)))
      doc.setTextColor(...NEGRO)
      doc.text('Pienso', bx + bw / 2, by + bh * 0.86, { align: 'center' })
      persona(doc, 'festejar', cx, suelo, alto)
      break
    }
    case 'feria':
    default: {
      banderines(doc, x + 4, y + 4, w - 8)
      persona(doc, 'festejar', cx, suelo, alto * 0.92)
      trofeo(doc, x + w * 0.7, suelo, alto * 0.62)
      medalla(doc, x + w * 0.88, suelo - alto * 0.3, alto * 0.1)
      break
    }
  }
  piso(doc, x, suelo, w)
}

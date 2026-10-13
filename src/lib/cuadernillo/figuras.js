import {
  arco,
  balon,
  balonBasquet,
  balonFutbol,
  balonVoley,
  canasta,
  colchoneta,
  cono,
  jabon,
  manzana,
  mesaTenis,
  paleta,
  poligono,
  valla,
  vasoDeAgua,
} from '../cartillas/dibujos.js'
import { dibujarFigura } from '../dinamicasPrimariaFiguras.js'
import { POSES_EXTRA } from './clases/index.js'

/**
 * Los dibujos de «Mira cómo se hace» de cada clase: el gesto en tres pasos,
 * para que el estudiante lo mire y lo PINTE (pedido del dueño, 13-10-2026).
 *
 * Por eso son de libro de colorear: contorno negro grueso y todo relleno de
 * blanco, con zonas grandes y cerradas —polera, short, zapatos, pelo— que un
 * niño de 9 años pinta sin salirse. Nada de palitos: a un palito no hay qué
 * pintarle. Las flechas del movimiento van punteadas para que no se confundan
 * con el cuerpo.
 *
 * Cada pose se escribe con ÁNGULOS, no con coordenadas: así una pose nueva es
 * una línea y el cuerpo siempre queda proporcionado. Ángulos en grados medidos
 * desde «colgando hacia abajo»; positivo es hacia adelante (a la derecha del
 * dibujo). Ver `POSES`.
 */

const NEGRO = [20, 24, 32]
const BLANCO = [255, 255, 255]
const GRIS = [110, 118, 130]
const GRUESO = 0.75

// Largo de cada parte en un cuerpo de alto 1 (de pie, de la coronilla a la suela).
// Proporciones de dibujo animado de niño: cabeza grande, cuerpo corto y
// brazos y piernas gruesos, para que haya dónde pintar.
const L = { torso: 0.26, cuello: 0.15, cabeza: 0.135, brazo: 0.145, antebrazo: 0.135, muslo: 0.18, pierna: 0.18 }
const R = { torso: 0.105, brazo: 0.046, pierna: 0.058, manga: 0.064, short: 0.082 }

const rad = (g) => (g * Math.PI) / 180
// Dirección de un ángulo «desde abajo, positivo adelante», con y hacia abajo.
const dir = (g) => [Math.sin(rad(g)), Math.cos(rad(g))]
const mas = (p, d, l) => [p[0] + d[0] * l, p[1] + d[1] * l]

/**
 * Las poses. Cada una:
 *  t  inclinación del torso (0 derecho, + hacia adelante, − hacia atrás)
 *  bA/bD  brazo de atrás / de adelante: [hombro, codo]. El hombro: 0 colgando,
 *         90 al frente, 180 arriba, −40 atrás. El codo dobla el antebrazo
 *         (+ hacia adelante/arriba).
 *  pA/pD  pierna de atrás / de adelante: [cadera, rodilla]. La rodilla dobla
 *         la pierna hacia atrás (+).
 *  aire   cuánto despega del piso (0 a 0.3), para saltos.
 */
export const POSES = {
  parado: { t: 0, bA: [-8, 6], bD: [8, 6], pA: [-4, 0], pD: [4, 0] },
  saludar: { t: 0, bA: [-8, 6], bD: [130, 40], pA: [-4, 0], pD: [4, 0] },
  brazosArriba: { t: 0, bA: [200, 0], bD: [160, 0], pA: [-6, 0], pD: [6, 0] },
  festejar: { t: -4, bA: [215, -30], bD: [145, 30], pA: [-8, 0], pD: [10, 0] },
  caminar: { t: 2, bA: [25, 15], bD: [-25, 15], pA: [-18, 8], pD: [18, 4] },
  correr: { t: 12, bA: [-45, 80], bD: [60, 70], pA: [-35, 70], pD: [50, 60], aire: 0.03 },
  trotar: { t: 6, bA: [-30, 70], bD: [35, 70], pA: [-20, 45], pD: [28, 30] },
  saltar: { t: 0, bA: [200, 0], bD: [160, 0], pA: [-10, 40], pD: [20, 60], aire: 0.18 },
  saltarCuerda: { t: 0, bA: [-30, 60], bD: [30, 60], pA: [-3, 10], pD: [3, 10], aire: 0.06 },
  saltoLargo: { t: 25, bA: [120, 10], bD: [130, 10], pA: [-30, 50], pD: [70, 80], aire: 0.12 },
  agachado: { t: 30, bA: [70, 0], bD: [80, 0], pA: [70, 125], pD: [80, 125] },
  sentadilla: { t: 25, bA: [85, 0], bD: [90, 0], pA: [55, 100], pD: [60, 100] },
  rodillasFlex: { t: 15, bA: [25, 20], bD: [35, 20], pA: [20, 45], pD: [28, 45] },
  equilibrio: { t: 0, bA: [-85, 0], bD: [85, 0], pA: [0, 0], pD: [60, 110] },
  avion: { t: 75, bA: [-80, 0], bD: [80, 0], pA: [-75, 0], pD: [0, 0] },
  tocarPies: { t: 100, bA: [5, 0], bD: [10, 0], pA: [-3, 0], pD: [3, 0] },
  estirarArriba: { t: 0, bA: [188, 0], bD: [172, 0], pA: [-3, 0], pD: [3, 0] },
  estirarLado: { t: -18, bA: [-15, 10], bD: [195, 10], pA: [-8, 0], pD: [8, 0] },
  estocada: { t: 0, bA: [-10, 10], bD: [10, 10], pA: [-40, 50], pD: [50, 90] },
  respirar: { t: 0, bA: [20, 95], bD: [25, 95], pA: [-4, 0], pD: [4, 0] },
  beber: { t: -5, bA: [-8, 6], bD: [40, 120], pA: [-4, 0], pD: [4, 0], brazoEncima: true },
  pulso: { t: 0, bA: [40, 95], bD: [45, 90], pA: [-4, 0], pD: [4, 0] },
  // Voleibol
  saquePrepara: { t: 15, bA: [40, 25], bD: [-35, 10], pA: [-15, 15], pD: [25, 15] },
  saqueAtras: { t: 18, bA: [45, 25], bD: [-70, 5], pA: [-15, 20], pD: [25, 20] },
  saqueGolpe: { t: 8, bA: [-20, 10], bD: [55, 5], pA: [-25, 10], pD: [22, 5] },
  voleo: { t: -4, bA: [160, 75], bD: [165, 75], pA: [-10, 25], pD: [15, 25] },
  antebrazos: { t: 25, bA: [55, 0], bD: [60, 0], pA: [20, 70], pD: [40, 70] },
  remate: { t: -15, bA: [110, 20], bD: [175, 40], pA: [-20, 50], pD: [10, 60], aire: 0.15 },
  bloqueo: { t: 0, bA: [190, 0], bD: [168, 0], pA: [-5, 20], pD: [5, 20], aire: 0.12 },
  // Lanzar y atrapar
  lanzarArmar: { t: -10, bA: [80, 0], bD: [-150, 90], pA: [-25, 10], pD: [30, 5] },
  lanzarSoltar: { t: 15, bA: [-30, 20], bD: [120, 10], pA: [-30, 15], pD: [30, 10] },
  lanzarBajo: { t: 25, bA: [-30, 20], bD: [50, 5], pA: [-30, 30], pD: [45, 60] },
  pasePecho: { t: 8, bA: [88, 0], bD: [92, 0], pA: [-18, 10], pD: [22, 10] },
  recibir: { t: 6, bA: [70, 50], bD: [75, 50], pA: [-12, 20], pD: [15, 20] },
  pasePique: { t: 15, bA: [55, 5], bD: [60, 5], pA: [-18, 15], pD: [25, 15] },
  // Baloncesto
  botar: { t: 15, bA: [40, 50], bD: [25, 30], pA: [-10, 35], pD: [20, 35] },
  botarCorriendo: { t: 15, bA: [-30, 60], bD: [30, 25], pA: [-30, 60], pD: [40, 45] },
  tiroArmar: { t: 0, bA: [130, 120], bD: [140, 125], pA: [0, 40], pD: [10, 40] },
  tiroSoltar: { t: -4, bA: [150, 40], bD: [165, 10], pA: [-3, 0], pD: [5, 0], aire: 0.05 },
  bandeja: { t: -5, bA: [60, 40], bD: [170, 5], pA: [-10, 20], pD: [70, 100], aire: 0.14 },
  defensa: { t: 20, bA: [-80, 30], bD: [80, 30], pA: [30, 70], pD: [40, 70] },
  // Fútbol
  conducir: { t: 12, bA: [-30, 40], bD: [30, 40], pA: [-15, 30], pD: [30, 50] },
  patearArmar: { t: 0, bA: [-40, 20], bD: [50, 20], pA: [5, 0], pD: [-40, 90] },
  patear: { t: -8, bA: [-60, 10], bD: [60, 20], pA: [-2, 0], pD: [70, 15] },
  paseInterior: { t: 0, bA: [-30, 20], bD: [40, 20], pA: [-2, 0], pD: [35, 25] },
  controlar: { t: 5, bA: [-25, 20], bD: [30, 20], pA: [-3, 0], pD: [25, 70] },
  cabecear: { t: -12, bA: [-50, 30], bD: [60, 30], pA: [-10, 10], pD: [15, 15], aire: 0.04 },
  portero: { t: 20, bA: [100, 30], bD: [110, 30], pA: [20, 60], pD: [35, 60] },
  // Gimnasia y suelo
  rolloPrepara: { t: 110, bA: [40, 0], bD: [45, 0], pA: [70, 140], pD: [80, 140] },
  sentado: { t: -10, bA: [20, 0], bD: [30, 0], pA: [90, 0], pD: [92, 0], sentado: true },
  sentadoPiernasCruz: { t: 0, bA: [30, 60], bD: [35, 60], pA: [85, 150], pD: [90, 150], sentado: true },
  vela: { t: 180, bA: [-10, 0], bD: [-5, 0], pA: [0, 0], pD: [3, 0], invertido: true },
  gatear: { t: 90, bA: [0, 0], bD: [10, 0], pA: [90, 90], pD: [95, 90] },
  plancha: { t: 100, bA: [0, 0], bD: [5, 0], pA: [2, 0], pD: [4, 0] },
  ranita: { t: 35, bA: [60, 10], bD: [70, 10], pA: [80, 135], pD: [90, 135], aire: 0.03 },
  // Tenis de mesa
  golpeDerecha: { t: 15, bA: [40, 50], bD: [75, 35], pA: [-15, 25], pD: [25, 25] },
  golpeReves: { t: 15, bA: [30, 50], bD: [50, 110], pA: [-15, 25], pD: [25, 25] },
}

const pose = (nombre) => POSES[nombre] ?? POSES_EXTRA[nombre]
/** ¿Existe esta pose (propia o de alguna familia)? */
export const existePose = (nombre) => Boolean(pose(nombre))

/** Los puntos de una pose, en un cuerpo de alto 1 con la cadera en x = 0. */
export function esqueleto(nombre) {
  const P = pose(nombre) ?? POSES.parado
  const cadera = [0, 0]
  const dt = dir(180 - P.t) // el torso sube desde la cadera
  const cuello = mas(cadera, dt, L.torso)
  const cabeza = mas(cuello, dt, L.cuello)
  const hombro = mas(cuello, dt, -0.03)
  // Hombros y caderas separados, como en un dibujo de frente a tres cuartos:
  // así los brazos levantados quedan a los lados de la cabeza y no detrás.
  const lado = [-dt[1], dt[0]]
  const hombroA = mas(hombro, lado, -0.068)
  const hombroD = mas(hombro, lado, 0.068)
  const caderaA = mas(cadera, lado, -0.035)
  const caderaD = mas(cadera, lado, 0.035)
  const brazo = (desde, [h, c]) => {
    const codo = mas(desde, dir(h), L.brazo)
    return [desde, codo, mas(codo, dir(h + c), L.antebrazo)]
  }
  const pierna = (desde, [h, r]) => {
    const rodilla = mas(desde, dir(h), L.muslo)
    return [desde, rodilla, mas(rodilla, dir(h - r), L.pierna)]
  }
  const p = {
    cadera,
    cuello,
    hombro,
    cabeza,
    brazoA: brazo(hombroA, P.bA),
    brazoD: brazo(hombroD, P.bD),
    piernaA: pierna(caderaA, P.pA),
    piernaD: pierna(caderaD, P.pD),
  }
  // Al piso: la parte más baja del cuerpo apoya en y = 1 (o flota, si salta).
  const ys = [
    p.piernaA[2][1] + R.pierna * 1.1,
    p.piernaD[2][1] + R.pierna * 1.1,
    p.cabeza[1] + L.cabeza,
    p.brazoA[2][1] + R.brazo,
    p.brazoD[2][1] + R.brazo,
    p.cadera[1] + R.short,
  ]
  const abajo = Math.max(...ys)
  const dy = 1 - (P.aire ?? 0) - abajo
  const mover = (q) => [q[0], q[1] + dy]
  const out = {}
  for (const [k, v] of Object.entries(p))
    out[k] = Array.isArray(v[0]) ? v.map(mover) : mover(v)
  return out
}

function trazo(doc, ancho = GRUESO) {
  doc.setDrawColor(...NEGRO)
  doc.setFillColor(...BLANCO)
  doc.setLineWidth(ancho)
}

/** Cápsula cerrada de (x1,y1) a (x2,y2): un brazo, una pierna, una manga. */
function capsula(doc, a, b, r) {
  const largo = Math.hypot(b[0] - a[0], b[1] - a[1]) || 0.001
  const base = Math.atan2((b[1] - a[1]) / largo, (b[0] - a[0]) / largo)
  const pts = []
  for (let i = 0; i <= 10; i += 1) {
    const g = base - Math.PI / 2 + (i * Math.PI) / 10
    pts.push([b[0] + r * Math.cos(g), b[1] + r * Math.sin(g)])
  }
  for (let i = 0; i <= 10; i += 1) {
    const g = base + Math.PI / 2 + (i * Math.PI) / 10
    pts.push([a[0] + r * Math.cos(g), a[1] + r * Math.sin(g)])
  }
  poligono(doc, pts)
}

function curva(doc, p0, p1, p2, p3) {
  doc.lines([[p1[0] - p0[0], p1[1] - p0[1], p2[0] - p0[0], p2[1] - p0[1], p3[0] - p0[0], p3[1] - p0[1]]], p0[0], p0[1], [1, 1], 'S')
}

const punto = (a, b, t) => [a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t]

/**
 * Un niño o niña para pintar, de `alto` mm, con los pies en `piso` y la cadera
 * en `cx`. Devuelve sus puntos en mm (para ponerle el balón en la mano).
 */
export function nino(doc, pose, cx, piso, alto, { espejo = false, pelo = 'corto' } = {}) {
  const e = esqueleto(pose)
  const s = espejo ? -1 : 1
  const a = (q) => [cx + s * q[0] * alto, piso - (1 - q[1]) * alto]
  const r = (v) => v * alto
  const pts = {}
  for (const [k, v] of Object.entries(e)) pts[k] = Array.isArray(v[0]) ? v.map(a) : a(v)
  const { cadera, cuello, cabeza } = pts
  trazo(doc)

  // Una pieza hecha de varias cápsulas, sin las líneas de adentro: primero
  // todas con contorno y después el relleno blanco encima, un poco más chico.
  const union = (capsulas) => {
    trazo(doc)
    for (const [p0, p1, rr] of capsulas) capsula(doc, p0, p1, rr)
    doc.setFillColor(...BLANCO)
    const borde = GRUESO * 0.5
    for (const [p0, p1, rr] of capsulas) {
      const pts = []
      const largo = Math.hypot(p1[0] - p0[0], p1[1] - p0[1]) || 0.001
      const base = Math.atan2((p1[1] - p0[1]) / largo, (p1[0] - p0[0]) / largo)
      const q = Math.max(0.05, rr - borde)
      for (let k = 0; k <= 10; k += 1) {
        const g = base - Math.PI / 2 + (k * Math.PI) / 10
        pts.push([p1[0] + q * Math.cos(g), p1[1] + q * Math.sin(g)])
      }
      for (let k = 0; k <= 10; k += 1) {
        const g = base + Math.PI / 2 + (k * Math.PI) / 10
        pts.push([p0[0] + q * Math.cos(g), p0[1] + q * Math.sin(g)])
      }
      poligono(doc, pts, 'F')
    }
    trazo(doc)
  }
  // El antebrazo y la mano (la manga cubre el brazo hasta el codo).
  const antebrazo = ([, codo, mano]) => {
    trazo(doc)
    capsula(doc, codo, mano, r(R.brazo))
    doc.circle(mano[0], mano[1], r(R.brazo * 1.3), 'FD')
  }
  const manga = ([hombro, codo]) => [hombro, punto(hombro, codo, 0.92), r(R.manga)]
  const pierna = ([cadera, rodilla, pie]) => {
    union([
      [cadera, rodilla, r(R.pierna)],
      [rodilla, pie, r(R.pierna * 0.9)],
    ])
    // El zapato apunta adelante: una elipse corrida hacia la punta.
    const ang = Math.atan2(pie[1] - rodilla[1], pie[0] - rodilla[0]) - (s * Math.PI) / 2
    const zx = pie[0] + Math.cos(ang) * r(0.03)
    const zy = pie[1] + Math.sin(ang) * r(0.03) + r(0.012)
    doc.ellipse(zx, zy, r(0.066), r(0.036), 'FD')
    doc.setLineWidth(0.35)
    doc.line(zx - r(0.02) * s, zy - r(0.036), zx + r(0.012) * s, zy - r(0.012))
    doc.setLineWidth(GRUESO)
  }
  // De atrás hacia adelante: lo de adelante tapa lo de atrás.
  antebrazo(pts.brazoA)
  pierna(pts.piernaA)
  pierna(pts.piernaD)
  // El short: la cadera y el comienzo de los dos muslos, en una sola pieza.
  union([
    [pts.piernaA[0], pts.piernaD[0], r(R.short)],
    [pts.piernaA[0], punto(pts.piernaA[0], pts.piernaA[1], 0.45), r(R.short)],
    [pts.piernaD[0], punto(pts.piernaD[0], pts.piernaD[1], 0.45), r(R.short)],
  ])
  // La polera, con la manga de atrás: una sola silueta para pintar.
  union([[punto(cuello, cadera, 0.06), punto(cadera, cuello, 0.14), r(R.torso)], manga(pts.brazoA)])
  // El cuello de la polera, en V, y un círculo para el número de la camiseta.
  doc.setLineWidth(0.4)
  const v = punto(cuello, cadera, 0.24)
  const c0 = punto(cuello, cadera, 0.04)
  doc.line(c0[0] - r(0.03), c0[1], ...v)
  doc.line(c0[0] + r(0.03), c0[1], ...v)
  const n = punto(cuello, cadera, 0.58)
  doc.circle(n[0], n[1], r(0.034), 'S')
  doc.setLineWidth(GRUESO)
  const brazoDelante = () => {
    trazo(doc)
    capsula(doc, ...manga(pts.brazoD))
    antebrazo(pts.brazoD)
  }
  const encima = POSES[pose]?.brazoEncima ?? POSES_EXTRA[pose]?.brazoEncima
  if (!encima) brazoDelante()
  capsula(doc, cuello, punto(cuello, cabeza, 0.5), r(0.03))
  cara(doc, cabeza, r(L.cabeza), s, pelo)
  if (encima) brazoDelante()
  // Para afuera, sin el hombro y la cadera: [codo, mano] y [rodilla, pie].
  for (const k of ['brazoA', 'brazoD', 'piernaA', 'piernaD']) pts[k] = pts[k].slice(1)
  return pts
}

function cara(doc, [hx, hy], rc, s, pelo) {
  trazo(doc)
  // El pelo detrás de la cabeza (largo: una melena que cae a los hombros).
  if (pelo === 'largo') {
    // La melena cae detrás de la cabeza hasta los hombros, más hacia la nuca.
    const mx = hx - s * rc * 0.32
    doc.roundedRect(mx - rc * 0.95, hy - rc * 0.2, rc * 1.9, rc * 1.75, rc * 0.55, rc * 0.55, 'FD')
  }
  doc.circle(hx, hy, rc, 'FD')
  // La oreja, del lado de atrás.
  doc.ellipse(hx - s * rc * 0.92, hy + rc * 0.08, rc * 0.17, rc * 0.24, 'FD')
  // El pelo: un casquete cerrado sobre la coronilla, con flequillo, para pintar.
  const casco = []
  for (let k = 0; k <= 14; k += 1) {
    const g = Math.PI * (1.05 + (k * 0.9) / 14) // de la sien de atrás a la de adelante, por arriba
    casco.push([hx + s * rc * 1.04 * Math.cos(g), hy + rc * 1.04 * Math.sin(g)])
  }
  // El flequillo: de la frente vuelve en ondas hasta la nuca.
  for (let k = 0; k <= 6; k += 1) {
    const fx = 0.95 - (k * 1.9) / 6
    const onda = k % 2 ? 0.18 : 0
    casco.push([hx + s * rc * fx, hy - rc * (0.32 + onda) + (k === 6 ? rc * 0.15 : 0)])
  }
  poligono(doc, casco)
  // Ojos, mejillas y sonrisa.
  doc.setFillColor(...NEGRO)
  doc.circle(hx + s * rc * 0.12, hy + rc * 0.12, rc * 0.1, 'F')
  doc.circle(hx + s * rc * 0.55, hy + rc * 0.12, rc * 0.1, 'F')
  doc.setFillColor(...BLANCO)
  doc.setLineWidth(0.45)
  curva(doc, [hx + s * rc * 0.12, hy + rc * 0.45], [hx + s * rc * 0.25, hy + rc * 0.68], [hx + s * rc * 0.5, hy + rc * 0.68], [hx + s * rc * 0.62, hy + rc * 0.45])
  doc.setLineWidth(GRUESO)
}

// ── Material ────────────────────────────────────────────────────────────────

function globo(doc, cx, cy, rr) {
  trazo(doc)
  doc.ellipse(cx, cy, rr * 0.85, rr, 'FD')
  poligono(doc, [
    [cx - rr * 0.15, cy + rr * 1.12],
    [cx + rr * 0.15, cy + rr * 1.12],
    [cx, cy + rr * 0.97],
  ])
  doc.setLineWidth(0.4)
  curva(doc, [cx, cy + rr * 1.12], [cx - rr * 0.3, cy + rr * 1.6], [cx + rr * 0.3, cy + rr * 1.9], [cx, cy + rr * 2.4])
}

function aro(doc, cx, piso, ancho) {
  trazo(doc)
  doc.ellipse(cx, piso - ancho * 0.12, ancho / 2, ancho * 0.14, 'S')
  doc.ellipse(cx, piso - ancho * 0.12, ancho / 2 - 1.2, ancho * 0.14 - 1, 'S')
}

function pared(doc, x, y, w, h) {
  trazo(doc, 0.6)
  doc.rect(x, y, w, h, 'FD')
  doc.setLineWidth(0.3)
  const fila = 5
  for (let yy = y + fila, i = 0; yy < y + h; yy += fila, i += 1) {
    doc.line(x, yy, x + w, yy)
  }
  for (let yy = y, i = 0; yy < y + h - 0.1; yy += fila, i += 1) {
    const corr = i % 2 ? w / 2 : w / 4
    for (let xx = x + corr; xx < x + w; xx += w / 2) doc.line(xx, yy, xx, Math.min(yy + fila, y + h))
  }
}

function red(doc, x, piso, w, alto, { cuerda = false } = {}) {
  trazo(doc, 0.6)
  doc.rect(x - 0.8, piso - alto, 1.6, alto, 'FD')
  doc.rect(x + w - 0.8, piso - alto, 1.6, alto, 'FD')
  if (cuerda) {
    doc.setLineWidth(0.9)
    doc.line(x, piso - alto * 0.92, x + w, piso - alto * 0.92)
    doc.setLineWidth(GRUESO)
    return
  }
  const top = piso - alto * 0.95
  const h = alto * 0.25
  doc.rect(x, top, w, h, 'FD')
  doc.setLineWidth(0.22)
  for (let i = 1; i < 8; i += 1) doc.line(x + (i * w) / 8, top, x + (i * w) / 8, top + h)
  for (let i = 1; i < 3; i += 1) doc.line(x, top + (i * h) / 3, x + w, top + (i * h) / 3)
}

/** Una pizarra con sus patas: para armar el fixture o explicar una jugada. */
function pizarra(doc, x, piso, w, h) {
  trazo(doc, 0.6)
  doc.line(x + w * 0.15, piso - h * 0.3, x + w * 0.08, piso)
  doc.line(x + w * 0.85, piso - h * 0.3, x + w * 0.92, piso)
  doc.rect(x, piso - h, w, h * 0.72, 'FD')
  doc.setLineWidth(0.3)
  for (let i = 1; i <= 3; i += 1) doc.line(x + w * 0.12, piso - h + i * h * 0.17, x + w * (0.5 + i * 0.1), piso - h + i * h * 0.17)
  doc.setLineWidth(GRUESO)
}

function banco(doc, x, piso, w) {
  trazo(doc, 0.6)
  doc.rect(x, piso - w * 0.28, w, w * 0.07, 'FD')
  doc.rect(x + w * 0.08, piso - w * 0.21, w * 0.06, w * 0.21, 'FD')
  doc.rect(x + w * 0.86, piso - w * 0.21, w * 0.06, w * 0.21, 'FD')
}

function testigo(doc, cx, cy, l) {
  trazo(doc, 0.6)
  doc.roundedRect(cx - l / 2, cy - l * 0.12, l, l * 0.24, l * 0.1, l * 0.1, 'FD')
  doc.setLineWidth(0.3)
  doc.line(cx - l * 0.2, cy - l * 0.12, cx - l * 0.2, cy + l * 0.12)
  doc.line(cx + l * 0.2, cy - l * 0.12, cx + l * 0.2, cy + l * 0.12)
}

function corazon(doc, cx, cy, t) {
  dibujarFigura(doc, 'corazon', cx, cy, t, { color: NEGRO, grosor: GRUESO })
}

function cuerdaSaltar(doc, manoA, manoD, alto, arriba = true) {
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(1)
  const y = arriba ? Math.min(manoA[1], manoD[1]) - alto * 0.62 : Math.max(manoA[1], manoD[1]) + alto * 0.62
  curva(doc, manoA, [manoA[0] - alto * 0.25, y], [manoD[0] + alto * 0.25, y], manoD)
  doc.setLineWidth(GRUESO)
}

function bastonCinta(doc, mano, alto) {
  trazo(doc, 0.6)
  doc.setLineWidth(0.9)
  doc.line(mano[0], mano[1], mano[0] + alto * 0.12, mano[1] - alto * 0.22)
  doc.setLineWidth(0.6)
  curva(doc, [mano[0] + alto * 0.12, mano[1] - alto * 0.22], [mano[0] + alto * 0.45, mano[1] - alto * 0.5], [mano[0] + alto * 0.2, mano[1] + alto * 0.1], [mano[0] + alto * 0.5, mano[1] - alto * 0.05])
}

function silbato(doc, cx, cy, t) {
  trazo(doc, 0.6)
  doc.roundedRect(cx - t * 0.5, cy - t * 0.25, t * 0.75, t * 0.5, t * 0.2, t * 0.2, 'FD')
  doc.circle(cx + t * 0.25, cy + t * 0.05, t * 0.32, 'FD')
}

function fruta(doc, cx, cy, t) {
  manzana(doc, cx, cy, t / 2)
}

function platano(doc, cx, cy, t) {
  trazo(doc, 0.6)
  doc.lines(
    [
      [t * 0.3, t * 0.45, t * 0.85, t * 0.4, t * 1.1, -t * 0.05],
      [-t * 0.2, t * 0.2, -t * 0.75, t * 0.25, -t * 1.1, t * 0.05],
    ],
    cx - t * 0.55,
    cy - t * 0.1,
    [1, 1],
    'FD',
    true,
  )
}

function huevo(doc, cx, cy, t) {
  trazo(doc, 0.6)
  doc.ellipse(cx, cy, t * 0.35, t * 0.45, 'FD')
}

function balanza(doc, cx, piso, t) {
  trazo(doc, 0.6)
  doc.roundedRect(cx - t / 2, piso - t * 0.18, t, t * 0.18, 1, 1, 'FD')
  doc.roundedRect(cx - t * 0.18, piso - t * 0.15, t * 0.36, t * 0.1, 0.6, 0.6, 'FD')
}

function cinta(doc, x, piso, h) {
  trazo(doc, 0.6)
  doc.rect(x, piso - h, h * 0.12, h, 'FD')
  doc.setLineWidth(0.25)
  for (let i = 1; i < 10; i += 1) doc.line(x, piso - (i * h) / 10, x + h * (i % 5 ? 0.05 : 0.09), piso - (i * h) / 10)
}

function cronometro(doc, cx, cy, t) {
  trazo(doc, 0.6)
  doc.circle(cx, cy, t / 2, 'FD')
  doc.rect(cx - t * 0.08, cy - t * 0.68, t * 0.16, t * 0.14, 'FD')
  doc.line(cx, cy, cx, cy - t * 0.32)
  doc.line(cx, cy, cx + t * 0.22, cy + t * 0.08)
}

function linea(doc, x, piso, w) {
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(1.1)
  doc.line(x, piso + 0.6, x + w, piso + 0.6)
  doc.setLineWidth(GRUESO)
}

function bandera(doc, x, piso, h) {
  trazo(doc, 0.6)
  doc.setLineWidth(0.9)
  doc.line(x, piso, x, piso - h)
  doc.setLineWidth(0.6)
  poligono(doc, [
    [x, piso - h],
    [x + h * 0.45, piso - h * 0.86],
    [x, piso - h * 0.72],
  ])
}

const BALONES = {
  voley: balonVoley,
  basquet: balonBasquet,
  futbol: balonFutbol,
  balon,
  pelota: (doc, x, y, r) => {
    trazo(doc)
    doc.circle(x, y, r, 'FD')
  },
  globo,
}

// ── Escena de un paso ───────────────────────────────────────────────────────

/** Una flecha punteada del movimiento, con su punta. */
function flecha(doc, p0, p3, comba = 0) {
  doc.setDrawColor(...GRIS)
  doc.setLineWidth(0.7)
  doc.setLineDashPattern([1.6, 1.3], 0)
  const dx = p3[0] - p0[0]
  const dy = p3[1] - p0[1]
  const nx = -dy
  const ny = dx
  const p1 = [p0[0] + dx * 0.3 + nx * comba, p0[1] + dy * 0.3 + ny * comba]
  const p2 = [p0[0] + dx * 0.7 + nx * comba, p0[1] + dy * 0.7 + ny * comba]
  curva(doc, p0, p1, p2, p3)
  doc.setLineDashPattern([], 0)
  const ang = Math.atan2(p3[1] - p2[1], p3[0] - p2[0])
  const t = 2.4
  doc.setFillColor(...GRIS)
  poligono(
    doc,
    [
      p3,
      [p3[0] - t * Math.cos(ang - 0.45), p3[1] - t * Math.sin(ang - 0.45)],
      [p3[0] - t * Math.cos(ang + 0.45), p3[1] - t * Math.sin(ang + 0.45)],
    ],
    'F',
  )
  doc.setFillColor(...BLANCO)
}

const MATERIAL = new Set([
  'cono', 'aro', 'pared', 'red', 'cuerda', 'canasta', 'arco', 'valla', 'colchoneta', 'mesa',
  'banco', 'vaso', 'manzana', 'platano', 'huevo', 'jabon', 'balanza', 'cinta', 'cronometro',
  'linea', 'bandera', 'corazon', 'silbato', 'testigo', 'pizarra',
])
export const OBJETOS = [...Object.keys(BALONES), ...MATERIAL, 'cuerdaSaltar', 'paleta', 'baston']
export const ANCLAS = ['manoA', 'manoD', 'manos', 'pieA', 'pieD', 'cabeza', 'pecho']

/**
 * Dibuja un paso dentro de la caja (x, y, w, h).
 *
 * `spec` (ver los datos de cada clase):
 *  personas  [{ pose, x (0-1 en la caja), espejo, pelo }]; o `pose` sola.
 *  balon     { tipo, en: ancla, dx, dy } (dx/dy en altos de cuerpo) o
 *            { tipo, x, y } (0-1 en la caja). Tipos: voley, basquet, futbol,
 *            balon, pelota, globo.
 *  objetos   [{ tipo, x, y, t }] material de la cancha; x/y 0-1 en la caja,
 *            y = 1 es el piso; t es el tamaño relativo (1 = normal).
 *  flecha    { desde: ancla | [x, y], hasta: [x, y] (0-1), comba }
 *  tablero   para ajedrez (ver `tableroPaso`).
 */
export function dibujoPaso(doc, spec, x, y, w, h) {
  if (spec?.tablero) return tableroPaso(doc, spec.tablero, x, y, w, h)
  const suelo = y + h - 3
  const alto = Math.min(h * 0.86, w * 0.95) * (spec.escala ?? 1)
  const enCaja = ([fx, fy]) => [x + fx * w, y + fy * (suelo - y)]
  // El piso: una línea con rayitas de pasto.
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.5)
  doc.line(x + 2, suelo, x + w - 2, suelo)
  doc.setLineWidth(0.25)
  for (let i = 0; i < 5; i += 1) {
    const xx = x + 5 + (i * (w - 10)) / 5
    doc.line(xx, suelo + 1.6, xx + 2.2, suelo + 1.6)
  }

  const objetos = spec.objetos ?? []
  // El material grande va detrás de la persona.
  const atras = (o) => ['pared', 'pizarra', 'red', 'canasta', 'arco', 'mesa', 'colchoneta', 'banco', 'cinta'].includes(o.tipo)
  const material = (o) => {
    const t = (o.t ?? 1) * alto
    // En una parte del cuerpo (el silbato en la mano) o en un lugar de la caja.
    const [ox, oy] = o.en ? lugar(o) : enCaja([o.x ?? 0.8, o.y ?? 1])
    switch (o.tipo) {
      case 'cono': return cono(doc, ox, oy, t * 0.22)
      case 'aro': return aro(doc, ox, oy, t * 0.4)
      case 'pared': return pared(doc, ox, y + 2, Math.min(t * 0.18, x + w - ox - 1), suelo - y - 2)
      case 'red': return red(doc, ox, suelo, Math.min(t * 0.4, x + w - ox - 1), t * 0.95)
      case 'cuerda': return red(doc, ox, suelo, Math.min(t * 0.4, x + w - ox - 1), t * 0.85, { cuerda: true })
      case 'canasta': return canasta(doc, ox, oy - t * 1.05, t * 0.32)
      case 'arco': return arco(doc, ox, suelo - t * 0.5, Math.min(t * 0.55, x + w - ox - 1), t * 0.5)
      case 'valla': return valla(doc, ox, suelo, t * 0.32)
      case 'colchoneta': return colchoneta(doc, ox, suelo, Math.min(t * 1.1, x + w - ox - 1))
      case 'mesa': return mesaTenis(doc, ox, suelo, Math.min(t * 0.9, x + w - ox - 1))
      case 'banco': return banco(doc, ox, suelo, t * 0.6)
      case 'vaso': return vasoDeAgua(doc, ox, oy, t * 0.24)
      case 'manzana': return fruta(doc, ox, oy - t * 0.08, t * 0.16)
      case 'platano': return platano(doc, ox, oy - t * 0.06, t * 0.2)
      case 'huevo': return huevo(doc, ox, oy - t * 0.07, t * 0.15)
      case 'jabon': return jabon(doc, ox, oy - t * 0.06, t * 0.18)
      case 'balanza': return balanza(doc, ox, suelo, t * 0.4)
      case 'cinta': return cinta(doc, ox, suelo, t * 1.05)
      case 'cronometro': return cronometro(doc, ox, oy, t * 0.16)
      case 'linea': return linea(doc, ox, suelo, t * 0.3)
      case 'bandera': return bandera(doc, ox, suelo, t * 0.5)
      case 'corazon': return corazon(doc, ox, oy, t * 0.18)
      case 'silbato': return silbato(doc, ox, oy, t * 0.12)
      case 'testigo': return testigo(doc, ox, oy, t * 0.2)
      case 'pizarra': return pizarra(doc, ox, suelo, Math.min(t * 0.55, x + w - ox - 1), t * 0.75)
      default:
        if (BALONES[o.tipo]) return BALONES[o.tipo](doc, ox, oy - t * 0.07, t * 0.07)
        return null
    }
  }
  objetos.filter(atras).forEach(material)

  const personas = spec.personas ?? (spec.pose ? [{ pose: spec.pose, espejo: spec.espejo, x: spec.x, pelo: spec.pelo }] : [])
  const cuerpos = personas.map((p) =>
    nino(doc, p.pose, x + (p.x ?? 0.42) * w, suelo, alto * (p.escala ?? 1), { espejo: p.espejo, pelo: p.pelo }),
  )

  const ancla = (en, quien = 0) => {
    const c = cuerpos[quien]
    if (!c) return null
    const centro = (p, q) => [(p[0] + q[0]) / 2, (p[1] + q[1]) / 2]
    switch (en) {
      case 'manoA': return c.brazoA[1]
      case 'manoD': return c.brazoD[1]
      case 'manos': return centro(c.brazoA[1], c.brazoD[1])
      case 'pieA': return c.piernaA[1]
      case 'pieD': return c.piernaD[1]
      case 'cabeza': return c.cabeza
      case 'pecho': return centro(c.cuello, c.cadera)
      default: return null
    }
  }
  const lugar = (o) => {
    const base = typeof o.en === 'string' ? ancla(o.en, o.de ?? 0) : null
    if (base) return [base[0] + (o.dx ?? 0) * alto, base[1] + (o.dy ?? 0) * alto]
    return enCaja([o.x ?? 0.5, o.y ?? 0.5])
  }
  objetos.filter((o) => !atras(o)).forEach(material)


  for (const p of spec.extras ?? []) {
    if (p.tipo === 'cuerdaSaltar') {
      const c = cuerpos[p.de ?? 0]
      if (c) cuerdaSaltar(doc, c.brazoA[1], c.brazoD[1], alto, p.arriba !== false)
    }
    if (p.tipo === 'paleta') {
      const m = ancla(p.en ?? 'manoD', p.de ?? 0)
      if (m) paleta(doc, m[0] + (p.dx ?? 0.05) * alto, m[1] + (p.dy ?? -0.05) * alto, alto * 0.075)
    }
    if (p.tipo === 'baston') {
      const m = ancla(p.en ?? 'manoD', p.de ?? 0)
      if (m) bastonCinta(doc, m, alto)
    }
  }

  const balones = [spec.balon, ...(spec.balones ?? [])].filter(Boolean)
  for (const b of balones) {
    const [bx, by] = lugar(b)
    const r = alto * (b.tipo === 'globo' ? 0.1 : b.tipo === 'pelota' ? 0.045 : 0.095) * (b.t ?? 1)
    BALONES[b.tipo ?? 'balon'](doc, bx, by, r)
  }

  for (const f of [spec.flecha, ...(spec.flechas ?? [])].filter(Boolean)) {
    const desde = typeof f.desde === 'string' ? ancla(f.desde, f.de ?? 0) : enCaja(f.desde ?? [0.3, 0.5])
    if (!desde) continue
    const hasta = enCaja(f.hasta ?? [0.8, 0.3])
    flecha(doc, desde, hasta, f.comba ?? 0)
  }
  return null
}

// ── Ajedrez ─────────────────────────────────────────────────────────────────

const LETRAS = 'abcdefgh'

/** Una pieza de ajedrez para pintar (las seis), con su base en (cx, base). */
export function pieza(doc, tipo, cx, base, alto, { negra = false } = {}) {
  trazo(doc, 0.55)
  if (negra) doc.setFillColor(150, 156, 166)
  const w = alto * 0.62
  // El pie: igual para todas.
  doc.roundedRect(cx - w / 2, base - alto * 0.14, w, alto * 0.14, 0.5, 0.5, 'FD')
  const cuerpo = (arriba) =>
    poligono(doc, [
      [cx - w * 0.32, base - alto * 0.14],
      [cx + w * 0.32, base - alto * 0.14],
      [cx + w * 0.14, base - alto * arriba],
      [cx - w * 0.14, base - alto * arriba],
    ])
  switch (tipo) {
    case 'peon':
      cuerpo(0.5)
      doc.circle(cx, base - alto * 0.63, w * 0.25, 'FD')
      break
    case 'torre':
      cuerpo(0.72)
      poligono(doc, [
        [cx - w * 0.36, base - alto * 0.72], [cx + w * 0.36, base - alto * 0.72],
        [cx + w * 0.36, base - alto * 0.96], [cx + w * 0.2, base - alto * 0.96],
        [cx + w * 0.2, base - alto * 0.86], [cx + w * 0.07, base - alto * 0.86],
        [cx + w * 0.07, base - alto * 0.96], [cx - w * 0.07, base - alto * 0.96],
        [cx - w * 0.07, base - alto * 0.86], [cx - w * 0.2, base - alto * 0.86],
        [cx - w * 0.2, base - alto * 0.96], [cx - w * 0.36, base - alto * 0.96],
      ])
      break
    case 'alfil':
      cuerpo(0.55)
      doc.ellipse(cx, base - alto * 0.72, w * 0.22, alto * 0.18, 'FD')
      doc.circle(cx, base - alto * 0.95, w * 0.07, 'FD')
      doc.line(cx - w * 0.08, base - alto * 0.68, cx + w * 0.12, base - alto * 0.8)
      break
    case 'caballo':
      poligono(doc, [
        [cx - w * 0.32, base - alto * 0.14], [cx + w * 0.32, base - alto * 0.14],
        [cx + w * 0.22, base - alto * 0.5], [cx + w * 0.42, base - alto * 0.62],
        [cx + w * 0.38, base - alto * 0.76], [cx + w * 0.05, base - alto * 0.95],
        [cx - w * 0.12, base - alto * 0.9], [cx - w * 0.3, base - alto * 0.6],
      ])
      doc.setFillColor(...NEGRO)
      doc.circle(cx + w * 0.12, base - alto * 0.78, w * 0.04, 'F')
      doc.setFillColor(...BLANCO)
      break
    case 'dama':
      cuerpo(0.66)
      poligono(doc, [
        [cx - w * 0.3, base - alto * 0.66], [cx + w * 0.3, base - alto * 0.66],
        [cx + w * 0.38, base - alto * 0.86], [cx + w * 0.18, base - alto * 0.76],
        [cx, base - alto * 0.9], [cx - w * 0.18, base - alto * 0.76],
        [cx - w * 0.38, base - alto * 0.86],
      ])
      doc.circle(cx, base - alto * 0.95, w * 0.07, 'FD')
      break
    case 'rey':
    default:
      cuerpo(0.68)
      doc.ellipse(cx, base - alto * 0.72, w * 0.3, alto * 0.06, 'FD')
      doc.rect(cx - w * 0.05, base - alto, w * 0.1, alto * 0.24, 'FD')
      doc.rect(cx - w * 0.16, base - alto * 0.93, w * 0.32, alto * 0.06, 'FD')
  }
  doc.setFillColor(...BLANCO)
}

/**
 * Un pedazo de tablero con piezas, casillas marcadas y flechas.
 *  { n: 4-8 (casillas por lado), desde: 'a1' (esquina de abajo a la izquierda),
 *    piezas: [{ t, c: 'd4', negra }], marcas: ['d5'], cruces: ['e6'],
 *    flechas: [['d4', 'd7']] }
 */
export function tableroPaso(doc, t, x, y, w, h) {
  const n = Math.max(3, Math.min(8, t.n ?? 5))
  const lado = Math.min(w - 8, h - 6) / n
  const x0 = x + (w - lado * n) / 2
  const y0 = y + (h - lado * n) / 2 - 1
  const [c0, f0] = [LETRAS.indexOf((t.desde ?? 'a1')[0]), Number((t.desde ?? 'a1').slice(1)) - 1]
  const centro = (cas) => {
    const c = LETRAS.indexOf(cas[0]) - c0
    const f = Number(cas.slice(1)) - 1 - f0
    return [x0 + (c + 0.5) * lado, y0 + (n - f - 0.5) * lado]
  }
  doc.setDrawColor(...NEGRO)
  doc.setLineWidth(0.5)
  for (let f = 0; f < n; f += 1)
    for (let c = 0; c < n; c += 1) {
      // Las oscuras, con rayitas: así se distinguen y igual se pueden pintar.
      doc.setFillColor(...BLANCO)
      doc.rect(x0 + c * lado, y0 + f * lado, lado, lado, 'FD')
      const oscura = (c + c0 + (n - 1 - f) + f0) % 2 === 0
      if (oscura) {
        doc.setLineWidth(0.18)
        for (let k = 1; k < 4; k += 1)
          doc.line(x0 + c * lado, y0 + f * lado + (k * lado) / 4, x0 + c * lado + (k * lado) / 4, y0 + f * lado)
        for (let k = 1; k < 4; k += 1)
          doc.line(x0 + c * lado + (k * lado) / 4, y0 + (f + 1) * lado, x0 + (c + 1) * lado, y0 + f * lado + (k * lado) / 4)
        doc.setLineWidth(0.5)
      }
    }
  doc.setLineWidth(0.8)
  doc.rect(x0, y0, lado * n, lado * n, 'S')
  // Letras y números del borde, chiquitos.
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(6.5)
  doc.setTextColor(...GRIS)
  for (let c = 0; c < n; c += 1) doc.text(LETRAS[c + c0] ?? '', x0 + (c + 0.5) * lado, y0 + n * lado + 2.8, { align: 'center' })
  for (let f = 0; f < n; f += 1) doc.text(String(f + f0 + 1), x0 - 2, y0 + (n - f - 0.5) * lado + 1, { align: 'center' })
  for (const cas of t.marcas ?? []) {
    const [cx, cy] = centro(cas)
    doc.setDrawColor(...NEGRO)
    doc.setFillColor(...BLANCO)
    doc.setLineWidth(0.5)
    doc.circle(cx, cy, lado * 0.2, 'FD')
  }
  for (const cas of t.cruces ?? []) {
    const [cx, cy] = centro(cas)
    doc.setDrawColor(...NEGRO)
    doc.setLineWidth(0.8)
    const d = lado * 0.2
    doc.line(cx - d, cy - d, cx + d, cy + d)
    doc.line(cx - d, cy + d, cx + d, cy - d)
  }
  for (const p of t.piezas ?? []) {
    const [cx, cy] = centro(p.c)
    pieza(doc, p.t, cx, cy + lado * 0.42, lado * 0.84, { negra: p.negra })
  }
  for (const [a, b] of t.flechas ?? []) flecha(doc, centro(a), centro(b), 0)
  return null
}

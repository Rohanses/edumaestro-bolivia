/**
 * «El geoplano» (patio de juegos, 1.° a 4.° y 6.°). Una tabla de 5 × 5 clavos:
 * el niño toca clavos para tender la liga y formar la figura que se pide. Se
 * propuso un tangram, pero arrastrar y girar piezas con dedos chicos en un
 * celular frustra; el geoplano trabaja lo mismo (figuras, lados, esquinas
 * rectas, perímetro y área) con sólo tocar.
 */
import { RETOS, elegir, veces } from './comun.js'

export const APRENDIZAJE_GEOPLANO = {
  1: 'mat-1-g-f0',
  2: 'mat-2-g-f0',
  3: 'mat-3-g-f0',
  4: 'mat-4-g-f0',
  6: 'mat-6-g-f0',
}
export const CLAVOS = 5

export const modosGeoplano = () => [
  {
    k: 'figuras',
    nombre: 'Figuras con la liga',
    d: 'Toca los clavos para formar la figura. Cierra en el primero.',
    ic: '📐',
  },
]

const TAREAS = {
  1: [
    ['triangulo', 'cuadrado'],
    ['rectangulo', 'triangulo', 'cuadrado'],
    ['cuadrilatero', 'pentagono', 'rectangulo'],
  ],
  2: [
    ['triangulo', 'cuadrado', 'rectangulo'],
    ['cuadrilatero', 'pentagono'],
    ['triRecto', 'pentagono', 'cuadrilatero'],
  ],
  3: [['rectangulo', 'triRecto'], ['cuadrilatero', 'pentagono', 'triRecto'], ['perimetro']],
  4: [['triRecto', 'cuadrilatero'], ['perimetro'], ['area']],
  6: [['perimetro'], ['area'], ['areaTri']],
}

export const NOMBRE_FIGURA = {
  triangulo: 'un triángulo',
  cuadrado: 'un cuadrado',
  rectangulo: 'un rectángulo que no sea cuadrado',
  cuadrilatero: 'una figura de 4 lados que no sea cuadrado ni rectángulo',
  pentagono: 'una figura de 5 lados',
  triRecto: 'un triángulo con una esquina recta',
}

function reto(grado, nivel) {
  const k = { N: 0, P: 1, L: 2, OK: 2 }[nivel] ?? 0
  const tipo = elegir((TAREAS[Number(grado)] ?? TAREAS[2])[k])
  if (tipo === 'perimetro') return { tipo, n: elegir([8, 10, 12, 14]) }
  if (tipo === 'area') return { tipo, n: elegir([2, 3, 4, 6, 8, 9, 12]) }
  if (tipo === 'areaTri') return { tipo, n: elegir([2, 3, 4, 6, 8]) }
  return { tipo }
}
export const armarGeoplano = (grado, nivel) => veces(RETOS, () => reto(grado, nivel))
export const inicialGeoplano = () => ({ pts: [], cerrada: false })

export function enunciadoGeoplano(r) {
  if (r.tipo === 'perimetro')
    return {
      titulo: `Haz un rectángulo de perímetro ${r.n}`,
      sub: 'El perímetro es lo que mide todo el borde. Entre dos clavos vecinos hay 1.',
    }
  if (r.tipo === 'area')
    return {
      titulo: `Haz una figura de área ${r.n}`,
      sub: 'Cada cuadradito entre 4 clavos vale 1.',
    }
  if (r.tipo === 'areaTri')
    return {
      titulo: `Haz un triángulo de área ${r.n}`,
      sub: 'Un triángulo con esquina recta es la mitad de un rectángulo.',
    }
  return {
    titulo: `Haz ${NOMBRE_FIGURA[r.tipo]}`,
    sub: 'Toca los clavos uno por uno y cierra en el primero.',
  }
}

// ── Geometría de la liga ────────────────────────────────────────────────────
const resta = (a, b) => [a[0] - b[0], a[1] - b[1]]
const cruz = (a, b) => a[0] * b[1] - a[1] * b[0]
const punto = (a, b) => a[0] * b[0] + a[1] * b[1]

/** Quita clavos repetidos y los que quedan en medio de un lado recto. */
export function vertices(pts) {
  let p = pts.filter((x, i) => i === 0 || x[0] !== pts[i - 1][0] || x[1] !== pts[i - 1][1])
  if (p.length > 1 && p[0][0] === p.at(-1)[0] && p[0][1] === p.at(-1)[1]) p = p.slice(0, -1)
  let cambio = true
  while (cambio && p.length > 2) {
    cambio = false
    for (let i = 0; i < p.length; i++) {
      const a = p[(i - 1 + p.length) % p.length]
      const b = p[i]
      const c = p[(i + 1) % p.length]
      if (cruz(resta(b, a), resta(c, b)) === 0) {
        p = p.filter((_, j) => j !== i)
        cambio = true
        break
      }
    }
  }
  return p
}

function seCortan(a, b, c, d) {
  const o = (p, q, r) => Math.sign(cruz(resta(q, p), resta(r, p)))
  return o(a, b, c) * o(a, b, d) < 0 && o(c, d, a) * o(c, d, b) < 0
}
/** ¿La liga se cruza consigo misma? */
export function seCruza(v) {
  const n = v.length
  for (let i = 0; i < n; i++)
    for (let j = i + 2; j < n; j++) {
      if (i === 0 && j === n - 1) continue
      if (seCortan(v[i], v[(i + 1) % n], v[j], v[(j + 1) % n])) return true
    }
  return false
}
export const area = (v) =>
  Math.abs(v.reduce((t, a, i) => t + cruz(a, v[(i + 1) % v.length]), 0)) / 2
const largo2 = (a, b) => (a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2
const rectos = (v) =>
  v.filter((b, i) => {
    const a = v[(i - 1 + v.length) % v.length]
    const c = v[(i + 1) % v.length]
    return punto(resta(a, b), resta(c, b)) === 0
  }).length

export function clasificar(v) {
  const n = v.length
  if (n === 3) return rectos(v) ? 'triRecto' : 'triangulo'
  if (n === 4) {
    if (rectos(v) === 4) {
      const l = v.map((a, i) => largo2(a, v[(i + 1) % 4]))
      return l.every((x) => x === l[0]) ? 'cuadrado' : 'rectangulo'
    }
    return 'cuadrilatero'
  }
  return `lados${n}`
}
export const perimetro = (v) =>
  v.reduce((t, a, i) => t + Math.sqrt(largo2(a, v[(i + 1) % v.length])), 0)

const NOMBRE_HECHO = {
  triangulo: 'un triángulo',
  triRecto: 'un triángulo con esquina recta',
  cuadrado: 'un cuadrado',
  rectangulo: 'un rectángulo',
  cuadrilatero: 'una figura de 4 lados',
}
const hecho = (c, v) => NOMBRE_HECHO[c] ?? `una figura de ${v.length} lados`

export function revisarGeoplano(r, val) {
  if (!val.cerrada) return { ok: false, msg: 'Cierra la figura: toca otra vez el primer clavo.' }
  const v = vertices(val.pts)
  if (v.length < 3) return { ok: false, msg: 'Una figura necesita al menos 3 esquinas.' }
  if (seCruza(v)) return { ok: false, msg: 'La liga se cruza. Borra y prueba otra vez.' }
  const c = clasificar(v)
  if (r.tipo === 'perimetro') {
    const p = perimetro(v)
    if (c !== 'rectangulo' && c !== 'cuadrado')
      return { ok: false, msg: `Hiciste ${hecho(c, v)}. Tiene que ser un rectángulo.` }
    return Math.abs(p - r.n) < 1e-9
      ? { ok: true, msg: `¡Sí! Su borde mide ${r.n}.` }
      : { ok: false, msg: `Su borde mide ${Math.round(p * 10) / 10}, no ${r.n}.` }
  }
  if (r.tipo === 'area' || r.tipo === 'areaTri') {
    if (r.tipo === 'areaTri' && v.length !== 3)
      return { ok: false, msg: `Hiciste ${hecho(c, v)}. Tiene que ser un triángulo.` }
    const a = area(v)
    return a === r.n
      ? { ok: true, msg: `¡Sí! Ocupa ${r.n} cuadraditos.` }
      : { ok: false, msg: `Ocupa ${String(a).replace('.', ',')} cuadraditos, no ${r.n}.` }
  }
  const ok =
    r.tipo === 'triangulo'
      ? v.length === 3
      : r.tipo === 'pentagono'
        ? v.length === 5
        : r.tipo === 'cuadrilatero'
          ? c === 'cuadrilatero'
          : c === r.tipo
  return ok
    ? { ok: true, msg: `¡Sí! Es ${NOMBRE_FIGURA[r.tipo].replace(/ que no sea.*/, '')}.` }
    : { ok: false, msg: `Hiciste ${hecho(c, v)}.` }
}

export function pistaGeoplano(r) {
  return {
    triangulo: 'Un triángulo tiene 3 lados y 3 esquinas. Toca 3 clavos que no estén en fila.',
    cuadrado: 'Un cuadrado tiene 4 lados iguales y 4 esquinas rectas, como una baldosa.',
    rectangulo:
      'Un rectángulo tiene 4 esquinas rectas, pero 2 lados largos y 2 cortos, como una puerta.',
    cuadrilatero: 'Haz 4 lados, pero que alguna esquina no sea recta: inclina un lado.',
    pentagono: 'Cinco lados: como una casita con techo en punta.',
    triRecto:
      'Una esquina recta es como la esquina de un cuaderno: un lado derecho y otro acostado.',
    perimetro: `Suma los 4 lados. Por ejemplo, ${r.n / 2 - 1} + 1 + ${r.n / 2 - 1} + 1 = ${r.n}.`,
    area: `Cuenta los cuadraditos de adentro. Un rectángulo de ${r.n === 9 ? '3 por 3' : r.n % 4 === 0 ? `4 por ${r.n / 4}` : r.n % 3 === 0 ? `3 por ${r.n / 3}` : `2 por ${r.n / 2}`} tiene ${r.n}.`,
    areaTri: `Piensa en un rectángulo de área ${r.n * 2} y córtalo por la diagonal.`,
  }[r.tipo]
}

const MUESTRA = {
  triangulo: [
    [0, 4],
    [2, 1],
    [4, 4],
  ],
  cuadrado: [
    [1, 1],
    [3, 1],
    [3, 3],
    [1, 3],
  ],
  rectangulo: [
    [0, 1],
    [4, 1],
    [4, 3],
    [0, 3],
  ],
  cuadrilatero: [
    [0, 4],
    [1, 1],
    [4, 0],
    [3, 4],
  ],
  pentagono: [
    [2, 0],
    [4, 2],
    [3, 4],
    [1, 4],
    [0, 2],
  ],
  triRecto: [
    [0, 1],
    [0, 4],
    [3, 4],
  ],
}
export function respuestaGeoplano(r) {
  let pts = MUESTRA[r.tipo]
  if (r.tipo === 'perimetro') {
    const a = Math.min(4, r.n / 2 - 1)
    const b = r.n / 2 - a
    pts = [
      [0, 0],
      [a, 0],
      [a, b],
      [0, b],
    ]
  }
  if (r.tipo === 'area') {
    const a = [4, 3, 2, 1].find((x) => r.n % x === 0 && r.n / x <= 4)
    const b = r.n / a
    pts = [
      [0, 0],
      [a, 0],
      [a, b],
      [0, b],
    ]
  }
  if (r.tipo === 'areaTri') {
    const [a, b] = { 2: [2, 2], 3: [2, 3], 4: [2, 4], 6: [3, 4], 8: [4, 4] }[r.n]
    pts = [
      [0, 0],
      [0, b],
      [a, b],
    ]
  }
  return { pts, cerrada: true }
}

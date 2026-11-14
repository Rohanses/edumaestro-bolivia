/**
 * «La feria de fracciones» (patio de juegos, 3.° a 5.°). Una tableta de
 * chocolate partida en cuadritos: el niño pinta los que pide el pedido. Pintar
 * hace ver qué parte del entero es, que es donde fallan las fracciones.
 *   3.° — fracciones homogéneas: representar, sumar y restar.
 *   4.° — multiplicación de fracciones como «a/b de c/d» en una tableta de
 *         filas y columnas (el modelo de área).
 *   5.° — fracciones heterogéneas en una tableta con tantos cuadritos como el
 *         mínimo común múltiplo.
 */
import { RETOS, elegir, rnd, veces } from './comun.js'

export const APRENDIZAJE_FRACCIONES = { 3: 'mat-3-n-f1', 4: 'mat-4-n-f1', 5: 'mat-5-n-f1' }

export const modosFracciones = () => [
  {
    k: 'chocolate',
    nombre: 'Pedidos de chocolate',
    d: 'Pinta los cuadritos que pide cada pedido.',
    ic: '🍫',
  },
]

const mcd = (a, b) => (b ? mcd(b, a % b) : a)
const mcm = (a, b) => (a * b) / mcd(a, b)
export const simplificar = (n, d) => {
  const g = mcd(n, d) || 1
  return [n / g, d / g]
}

function tipoDe(grado, nivel) {
  const k = { N: 0, P: 1, L: 2, OK: 2 }[nivel] ?? 0
  return ({
    3: ['representa', 'suma', 'resta'],
    4: ['representa', 'deUnitaria', 'de'],
    5: ['suma', 'hetero', 'heteroResta'],
  }[Number(grado)] ?? ['representa', 'suma', 'resta'])[k]
}

function reto(grado, nivel) {
  const tipo = tipoDe(grado, nivel)
  if (tipo === 'representa') {
    const d = rnd(2, 8)
    return { tipo, cols: d, filas: 1, a: rnd(1, d - 1), d, meta: null }
  }
  if (tipo === 'suma' || tipo === 'resta') {
    const d = rnd(4, 10)
    const a = tipo === 'suma' ? rnd(1, d - 2) : rnd(2, d - 1)
    const c = tipo === 'suma' ? rnd(1, d - a) : rnd(1, a - 1)
    return { tipo, cols: d, filas: 1, a, c, d, inicio: tipo === 'resta' ? a : 0 }
  }
  if (tipo === 'deUnitaria' || tipo === 'de') {
    // p/q de r/s: tableta de s columnas y q filas; marcadas las r primeras columnas.
    const q = rnd(2, 4)
    const p = tipo === 'deUnitaria' ? 1 : rnd(1, q - 1)
    const s = rnd(2, 5)
    const r = rnd(1, s - 1 || 1)
    return { tipo, cols: s, filas: q, p, q, r, s }
  }
  // Heterogéneas: denominadores que caben en una tableta de hasta 12.
  const [b, d] = elegir([
    [2, 4],
    [2, 3],
    [3, 6],
    [2, 6],
    [4, 8],
    [3, 4],
    [2, 5],
    [4, 6],
  ])
  const m = mcm(b, d)
  if (tipo === 'hetero') {
    const a = rnd(1, b - 1)
    const c = rnd(1, Math.max(1, Math.floor(((m - (a * m) / b) * d) / m)))
    if ((a * m) / b + (c * m) / d > m) return reto(grado, nivel)
    return { tipo, cols: m, filas: 1, a, b, c, d, m }
  }
  const a = rnd(1, b - 1)
  // a/b − c/d sin quedar negativo.
  const maxC = Math.floor((a * m) / b / (m / d))
  const c = rnd(1, Math.max(1, maxC))
  if ((a * m) / b - (c * m) / d <= 0) return reto(grado, nivel)
  return { tipo, cols: m, filas: 1, a, b, c, d, m, inicio: (a * m) / b }
}

export const armarFracciones = (grado, nivel) => veces(RETOS, () => reto(grado, nivel))

/** Cuántos cuadritos deben quedar pintados. */
export function metaFracciones(r) {
  if (r.tipo === 'representa') return r.a
  if (r.tipo === 'suma') return r.a + r.c
  if (r.tipo === 'resta') return r.a - r.c
  if (r.tipo === 'deUnitaria' || r.tipo === 'de') return r.p * r.r
  if (r.tipo === 'hetero') return (r.a * r.m) / r.b + (r.c * r.m) / r.d
  return (r.a * r.m) / r.b - (r.c * r.m) / r.d
}
export const totalCuadritos = (r) => r.cols * r.filas
export const inicialFracciones = (r) => veces(r.inicio ?? 0, (k) => k)

export function enunciadoFracciones(r) {
  if (r.tipo === 'representa')
    return {
      titulo: `Pinta ${r.a}/${r.d} del chocolate`,
      sub: `El chocolate tiene ${r.d} partes iguales.`,
    }
  if (r.tipo === 'suma')
    return { titulo: `${r.a}/${r.d} + ${r.c}/${r.d}`, sub: 'Pinta las dos partes del pedido.' }
  if (r.tipo === 'resta')
    return {
      titulo: `${r.a}/${r.d} − ${r.c}/${r.d}`,
      sub: `Ya están pintados ${r.a}/${r.d}. Despinta lo que se comieron.`,
    }
  if (r.tipo === 'deUnitaria' || r.tipo === 'de')
    return {
      titulo: `${r.p}/${r.q} de ${r.r}/${r.s}`,
      sub: `La parte marcada son los ${r.r}/${r.s}. Pinta ${r.p}/${r.q} de esa parte.`,
    }
  if (r.tipo === 'hetero')
    return { titulo: `${r.a}/${r.b} + ${r.c}/${r.d}`, sub: `El chocolate tiene ${r.m} cuadritos.` }
  return {
    titulo: `${r.a}/${r.b} − ${r.c}/${r.d}`,
    sub: `Ya están pintados ${r.a}/${r.b}. Despinta ${r.c}/${r.d}.`,
  }
}

/** ¿Este cuadrito está dentro de la parte marcada (para «a/b de c/d»)? */
export const marcado = (r, i) =>
  r.tipo === 'deUnitaria' || r.tipo === 'de' ? i % r.cols < r.r : true

export function revisarFracciones(r, v) {
  const meta = metaFracciones(r)
  const total = totalCuadritos(r)
  if ((r.tipo === 'deUnitaria' || r.tipo === 'de') && v.some((i) => !marcado(r, i)))
    return { ok: false, msg: 'Pintaste fuera de la parte marcada.' }
  if (v.length === meta) {
    const [n, d] = simplificar(meta, total)
    return {
      ok: true,
      msg: `¡Sí! ${meta} de ${total} cuadritos: ${meta}/${total}${n !== meta ? ` = ${n}/${d}` : ''}.`,
    }
  }
  return {
    ok: false,
    msg: `Pintaste ${v.length} de ${total}. ${v.length < meta ? 'Falta.' : 'Te pasaste.'}`,
  }
}

export function pistaFracciones(r) {
  if (r.tipo === 'representa')
    return `El de abajo (${r.d}) dice en cuántas partes está el chocolate; el de arriba (${r.a}), cuántas pintas.`
  if (r.tipo === 'suma')
    return `Las partes son del mismo tamaño: pinta ${r.a} y después ${r.c} más.`
  if (r.tipo === 'resta') return `Despinta ${r.c} de los ${r.a} cuadritos pintados.`
  if (r.tipo === 'deUnitaria' || r.tipo === 'de')
    return `En la parte marcada hay ${r.q} filas. Pinta ${r.p} ${r.p === 1 ? 'fila' : 'filas'} de esa parte.`
  const pa = r.m / r.b
  const pc = r.m / r.d
  return `Cada 1/${r.b} son ${pa} cuadritos y cada 1/${r.d} son ${pc}. Entonces ${r.a}/${r.b} = ${r.a * pa}/${r.m} y ${r.c}/${r.d} = ${r.c * pc}/${r.m}.`
}

export function respuestaFracciones(r) {
  if (r.tipo === 'deUnitaria' || r.tipo === 'de') {
    const out = []
    for (let f = 0; f < r.p; f++) for (let c = 0; c < r.r; c++) out.push(f * r.cols + c)
    return out
  }
  return veces(metaFracciones(r), (k) => k)
}

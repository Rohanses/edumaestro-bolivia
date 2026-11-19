/**
 * «La balanza de la feria» (patio de juegos, 1.° a 3.°). La balanza de dos
 * platillos hace visible que una suma es una igualdad: lo de un lado pesa lo
 * mismo que lo del otro. En 3.° las bolsas iguales llevan a la multiplicación
 * y la división, que es su aprendizaje del Anexo 1.
 */
import { RETOS, elegir, mezclar, opcionesNum, rnd, veces } from './comun.js'

export const APRENDIZAJE_BALANZA = { 1: 'mat-1-n-f1', 2: 'mat-2-n-f0', 3: 'mat-3-n-f0' }

/**
 * Unidades de masa (dueño, 19-11-2026: «no solo trabajes con kg, usa más
 * medidas de peso y masa»). En la feria boliviana se pesa en kilos y en
 * libras (la arroba son 25 libras y el quintal 100); lo chico, en gramos.
 * `m` multiplica los números del reto: con gramos las pesas son 10, 20, 50,
 * 100 y 200 g, así que la cuenta es la misma, con un cero más.
 */
export const UNIDADES = {
  kg: { u: 'kg', m: 1, nombre: 'kilos', largo: 'kilogramos (kg)' },
  lb: { u: 'lb', m: 1, nombre: 'libras', largo: 'libras (lb)' },
  g: { u: 'g', m: 10, nombre: 'gramos', largo: 'gramos (g)' },
}

/** En 1.° kilos y libras; los gramos (números más grandes) desde 2.°. */
export const unidadesDe = (grado) => (Number(grado) === 1 ? ['kg', 'lb'] : ['kg', 'lb', 'g'])

/**
 * Lo que se pesa, con un peso CREÍBLE en cada unidad [mín, máx]: nada de una
 * papa de 12 kg. Lo pesado va en costal, cajón o racimo.
 */
export const COSAS_BALANZA = {
  kg: [
    { n: 'la sandía', e: '🍉', r: [3, 10] },
    { n: 'el zapallo', e: '🎃', r: [2, 12] },
    { n: 'la piña', e: '🍍', r: [1, 3] },
    { n: 'el pollo', e: '🐔', r: [2, 4] },
    { n: 'el racimo de plátanos', e: '🍌', r: [5, 20] },
    { n: 'el cajón de tomates', e: '🍅', r: [10, 25] },
    { n: 'la bolsa de choclos', e: '🌽', r: [5, 20] },
    { n: 'el costal de papa', e: '🥔', r: [20, 50] },
    { n: 'el costal de naranjas', e: '🍊', r: [15, 40] },
  ],
  lb: [
    { n: 'la carne', e: '🥩', r: [1, 10] },
    { n: 'el queso', e: '🧀', r: [1, 4] },
    { n: 'la cebolla', e: '🧅', r: [1, 10] },
    { n: 'la bolsa de papa', e: '🥔', r: [2, 25] },
    { n: 'la bolsa de arroz', e: '🍚', r: [1, 25] },
    { n: 'el costal de papa', e: '🥔', r: [25, 100] },
    { n: 'el costal de maíz', e: '🌽', r: [25, 100] },
  ],
  g: [
    { n: 'el huevo', e: '🥚', r: [50, 70] },
    { n: 'el limón', e: '🍋', r: [40, 90] },
    { n: 'el tomate', e: '🍅', r: [80, 200] },
    { n: 'la manzana', e: '🍎', r: [120, 250] },
    { n: 'el plátano', e: '🍌', r: [100, 200] },
    { n: 'el pan', e: '🍞', r: [50, 120] },
    { n: 'la galleta', e: '🍪', r: [10, 30] },
    { n: 'el chocolate', e: '🍫', r: [30, 100] },
    { n: 'la palta', e: '🥑', r: [150, 400] },
    { n: 'el queso', e: '🧀', r: [250, 990] },
    { n: 'la mantequilla', e: '🧈', r: [100, 500] },
  ],
}

/** Para 3.°: bolsas iguales, de lo que se vende embolsado en cada unidad. */
export const BOLSAS = {
  kg: ['azúcar', 'arroz', 'harina', 'fideo'],
  lb: ['azúcar', 'arroz', 'quinua', 'chuño'],
  g: ['maní', 'galletas', 'dulces', 'pasas'],
}

/** Datos que el niño ve en la feria, uno por unidad. */
export const DATO_UNIDAD = {
  kg: '1 kilogramo = 1000 gramos.',
  lb: 'En el mercado: 1 arroba = 25 libras y 1 quintal = 100 libras.',
  g: 'Lo liviano se pesa en gramos: 1000 g son 1 kg.',
}

/** Las pesas del cajón, según el grado (en la unidad del reto). */
export const pesasDe = (grado, unidad = 'kg') =>
  (Number(grado) === 1 ? [1, 2, 5] : Number(grado) === 2 ? [1, 2, 5, 10] : [1, 2, 5, 10, 20]).map(
    (p) => p * UNIDADES[unidad].m,
  )

/**
 * Una cosa de la unidad cuyo peso creíble cae entre lo y hi (ya en la
 * unidad), y el peso elegido. null si ninguna entra.
 */
export function cosaEntre(unidad, lo, hi) {
  const m = UNIDADES[unidad].m
  const sirven = COSAS_BALANZA[unidad]
    .map((c) => {
      const a = Math.max(lo, c.r[0])
      const b = Math.min(hi, c.r[1])
      // En gramos los pesos van de 10 en 10, como las pesas.
      const a2 = Math.ceil(a / m) * m
      const b2 = Math.floor(b / m) * m
      return a2 <= b2 ? { c, a: a2, b: b2 } : null
    })
    .filter(Boolean)
  if (!sirven.length) return null
  const { c, a, b } = elegir(sirven)
  return { cosa: { n: c.n, e: c.e }, peso: rnd(a / m, b / m) * m }
}

export const modosBalanza = () => [
  {
    k: 'pesar',
    nombre: 'Pesar en la feria',
    d: 'Pon pesas hasta que la balanza quede derecha.',
    ic: '⚖️',
  },
]

/** Qué toca en cada escalón: 🌱 equilibrar, 🌿 números más grandes o «¿cuánto pesa?», ⭐ lo más difícil del grado. */
function tipoDe(grado, nivel) {
  const g = Number(grado)
  const k = { N: 0, P: 1, L: 2, OK: 2 }[nivel] ?? 0
  const tabla = {
    1: [
      ['equilibrar', 10],
      ['equilibrar', 20],
      ['cuanto', 20],
    ],
    2: [
      ['equilibrar', 30],
      ['cuanto', 50],
      ['cuanto', 99],
    ],
    3: [
      ['equilibrar', 60],
      ['iguales', 0],
      ['igualesMas', 0],
    ],
  }
  return (tabla[g] ?? tabla[2])[k]
}

function reto(grado, nivel, unidad) {
  const [tipo, max] = tipoDe(grado, nivel)
  const U = UNIDADES[unidad]
  const m = U.m
  const base = { unidad, u: U.u, dato: DATO_UNIDAD[unidad] }
  if (tipo === 'equilibrar') {
    const x = cosaEntre(unidad, Math.max(3, Math.floor(max / 3)) * m, max * m)
    if (!x) return null
    return { ...base, tipo, ...x, pesas: pesasDe(grado, unidad) }
  }
  if (tipo === 'cuanto') {
    // Izquierda: la cosa (no se sabe) + una pesa; derecha: pesas que suman T.
    const x = cosaEntre(unidad, 2 * m, Math.floor(max * 0.6) * m)
    if (!x) return null
    const pesa = rnd(1, Math.min(10, max - x.peso / m)) * m
    const total = x.peso + pesa
    return {
      ...base,
      tipo,
      ...x,
      pesa,
      total,
      opciones: opcionesNum(x.peso / m, {
        trampas: [(total + pesa) / m, total / m],
        min: 1,
      }).map((o) => o * m),
    }
  }
  // 3.°: bolsas iguales (multiplicación y división).
  const k = rnd(2, 5)
  const x = rnd(2, 10)
  const pesa = tipo === 'igualesMas' ? rnd(1, 9) : 0
  const total = k * x + pesa
  return {
    ...base,
    tipo,
    cosa: { n: elegir(BOLSAS[unidad]), e: '🛍️' },
    k,
    peso: x * m,
    pesa: pesa * m,
    total: total * m,
    opciones: opcionesNum(x, { trampas: [total - k, Math.round(total / (k + 1))], min: 1 }).map(
      (o) => o * m,
    ),
  }
}

/** Cada reto en una unidad al azar del grado; si ninguna cosa entra, en kilos. */
function retoConUnidad(grado, nivel) {
  for (const u of mezclar(unidadesDe(grado))) {
    const r = reto(grado, nivel, u)
    if (r) return r
  }
  return reto(grado, nivel, 'kg')
}

export const armarBalanza = (grado, nivel) => veces(RETOS, () => retoConUnidad(grado, nivel))

export const sumaPesas = (ps) => ps.reduce((t, p) => t + p, 0)
export const inicialBalanza = (r) => (r.tipo === 'equilibrar' ? [] : null)

export function revisarBalanza(r, v) {
  if (r.tipo === 'equilibrar') {
    const s = sumaPesas(v ?? [])
    if (s === r.peso)
      return { ok: true, msg: `¡Derecha! ${r.peso} ${r.u} de un lado y ${r.peso} ${r.u} del otro.` }
    return {
      ok: false,
      msg:
        s < r.peso
          ? `Hay ${s} ${r.u}. La balanza baja del lado de ${r.cosa.n}: falta.`
          : `Hay ${s} ${r.u}. Te pasaste: quita una pesa.`,
    }
  }
  if (v === r.peso) return { ok: true, msg: `¡Sí! ${explicarBalanza(r)}` }
  return {
    ok: false,
    msg: v == null ? 'Elige una respuesta.' : 'Esa no. La balanza estaría chueca.',
  }
}

export function pistaBalanza(r, v) {
  if (r.tipo === 'equilibrar') {
    const s = sumaPesas(v ?? [])
    if (s > r.peso) return `Sobran ${s - r.peso} ${r.u}. Toca una pesa para sacarla.`
    const falta = r.peso - s
    const grande = [...r.pesas].reverse().find((p) => p <= falta)
    return `Faltan ${falta} ${r.u}. Empieza con la pesa más grande que entra: ${grande} ${r.u}.`
  }
  if (r.tipo === 'cuanto')
    return `A la derecha hay ${r.total} ${r.u}. Quita los ${r.pesa} ${r.u} de la pesa: ${r.total} − ${r.pesa}.`
  if (r.tipo === 'iguales')
    return `Reparte ${r.total} ${r.u} en ${r.k} bolsas iguales: ${r.total} ÷ ${r.k}.`
  return `Primero quita la pesa de ${r.pesa} ${r.u}: quedan ${r.total - r.pesa} ${r.u}. Después repártelos en ${r.k} bolsas.`
}

export function respuestaBalanza(r) {
  if (r.tipo !== 'equilibrar') return r.peso
  const out = []
  let falta = r.peso
  for (const p of [...r.pesas].reverse()) while (p <= falta) (out.push(p), (falta -= p))
  return out
}

export function explicarBalanza(r) {
  if (r.tipo === 'equilibrar')
    return `${r.peso} ${r.u} se forman con ${respuestaBalanza(r).join(' + ')}.`
  if (r.tipo === 'cuanto')
    return `${r.peso} + ${r.pesa} = ${r.total}, así que ${r.cosa.n} pesa ${r.peso} ${r.u}.`
  if (r.tipo === 'iguales')
    return `${r.k} × ${r.peso} = ${r.total}: cada bolsa pesa ${r.peso} ${r.u}.`
  return `${r.k} × ${r.peso} + ${r.pesa} = ${r.total}: cada bolsa pesa ${r.peso} ${r.u}.`
}

/**
 * «La balanza de la feria» (patio de juegos, 1.° a 3.°). La balanza de dos
 * platillos hace visible que una suma es una igualdad: lo de un lado pesa lo
 * mismo que lo del otro. En 3.° las bolsas iguales llevan a la multiplicación
 * y la división, que es su aprendizaje del Anexo 1.
 */
import { RETOS, elegir, opcionesNum, rnd, veces } from './comun.js'

export const APRENDIZAJE_BALANZA = { 1: 'mat-1-n-f1', 2: 'mat-2-n-f0', 3: 'mat-3-n-f0' }

export const COSAS_BALANZA = [
  { n: 'la papa', e: '🥔' },
  { n: 'el choclo', e: '🌽' },
  { n: 'la sandía', e: '🍉' },
  { n: 'la piña', e: '🍍' },
  { n: 'el zapallo', e: '🎃' },
  { n: 'el queso', e: '🧀' },
  { n: 'el pan', e: '🍞' },
  { n: 'los tomates', e: '🍅' },
]

/** Las pesas que hay en el cajón de la feria, según el grado. */
export const pesasDe = (grado) =>
  Number(grado) === 1 ? [1, 2, 5] : Number(grado) === 2 ? [1, 2, 5, 10] : [1, 2, 5, 10, 20]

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

function reto(grado, nivel) {
  const [tipo, max] = tipoDe(grado, nivel)
  const cosa = elegir(COSAS_BALANZA)
  if (tipo === 'equilibrar') {
    const peso = rnd(Math.max(3, Math.floor(max / 3)), max)
    return { tipo, cosa, peso, pesas: pesasDe(grado) }
  }
  if (tipo === 'cuanto') {
    // Izquierda: la cosa (no se sabe) + una pesa; derecha: pesas que suman T.
    const peso = rnd(2, Math.floor(max * 0.6))
    const pesa = rnd(1, Math.min(10, max - peso))
    const total = peso + pesa
    return {
      tipo,
      cosa,
      peso,
      pesa,
      total,
      opciones: opcionesNum(peso, { trampas: [total + pesa, total], min: 1 }),
    }
  }
  // 3.°: bolsas iguales (multiplicación y división).
  const k = rnd(2, 5)
  const x = rnd(2, 10)
  const pesa = tipo === 'igualesMas' ? rnd(1, 9) : 0
  const total = k * x + pesa
  return {
    tipo,
    cosa,
    k,
    peso: x,
    pesa,
    total,
    opciones: opcionesNum(x, { trampas: [total - k, Math.round(total / (k + 1))], min: 1 }),
  }
}

export const armarBalanza = (grado, nivel) => veces(RETOS, () => reto(grado, nivel))

export const sumaPesas = (ps) => ps.reduce((t, p) => t + p, 0)
export const inicialBalanza = (r) => (r.tipo === 'equilibrar' ? [] : null)

export function revisarBalanza(r, v) {
  if (r.tipo === 'equilibrar') {
    const s = sumaPesas(v ?? [])
    if (s === r.peso)
      return { ok: true, msg: `¡Derecha! ${r.peso} kg de un lado y ${r.peso} kg del otro.` }
    return {
      ok: false,
      msg:
        s < r.peso
          ? `Hay ${s} kg. La balanza baja del lado de ${r.cosa}: falta.`
          : `Hay ${s} kg. Te pasaste: quita una pesa.`,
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
    if (s > r.peso) return `Sobran ${s - r.peso} kg. Toca una pesa para sacarla.`
    const falta = r.peso - s
    const grande = [...r.pesas].reverse().find((p) => p <= falta)
    return `Faltan ${falta} kg. Empieza con la pesa más grande que entra: ${grande} kg.`
  }
  if (r.tipo === 'cuanto')
    return `A la derecha hay ${r.total} kg. Quita los ${r.pesa} kg de la pesa: ${r.total} − ${r.pesa}.`
  if (r.tipo === 'iguales')
    return `Reparte ${r.total} kg en ${r.k} bolsas iguales: ${r.total} ÷ ${r.k}.`
  return `Primero quita la pesa de ${r.pesa} kg: quedan ${r.total - r.pesa} kg. Después repártelos en ${r.k} bolsas.`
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
    return `${r.peso} kg se forman con ${respuestaBalanza(r).join(' + ')}.`
  if (r.tipo === 'cuanto')
    return `${r.peso} + ${r.pesa} = ${r.total}, así que ${r.cosa} pesa ${r.peso} kg.`
  if (r.tipo === 'iguales') return `${r.k} × ${r.peso} = ${r.total}: cada bolsa pesa ${r.peso} kg.`
  return `${r.k} × ${r.peso} + ${r.pesa} = ${r.total}: cada bolsa pesa ${r.peso} kg.`
}

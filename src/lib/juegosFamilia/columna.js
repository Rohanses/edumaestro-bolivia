// Operaciones en columna (dueño, 15-11-2026: «actualizar la forma de resolver
// los ejercicios»). En vez de elegir entre 4 respuestas, el niño escribe la
// cuenta cifra por cifra como en el cuaderno y el juego sólo revisa. Elegir
// deja adivinar; escribir en columna no.
//
// Sólo donde la columna ayuda: sumas que llevan, restas que prestan y
// multiplicar por una cifra. Para 3 + 4, 54 + 10 o 63 × 100 (cálculo mental)
// la columna estorba y se sigue eligiendo.

export const SIGNO = { '+': '+', '-': '−', '×': '×' }

const cifras = (n) => String(n).split('').map(Number)
const entero = (v) => Number.isInteger(v) && v >= 0

/** ¿Alguna columna lleva? (la suma de las cifras de una columna pasa de 9) */
function llevaAlguna(nums) {
  let lleva = 0
  for (let p = 0; p < 6; p++) {
    const s = nums.reduce((t, x) => t + (Math.floor(x / 10 ** p) % 10), 0) + lleva
    if (s >= 10) return true
    lleva = 0
  }
  return false
}
/** ¿Alguna columna presta? (arriba hay menos que abajo) */
function prestaAlguna(a, b) {
  for (let p = 0; p < 6; p++)
    if (Math.floor(a / 10 ** p) % 10 < Math.floor(b / 10 ** p) % 10) return true
  return false
}

/** ¿Esta cuenta vale la pena en columna? */
export function vaEnColumna(nums, op) {
  if (!nums?.length || !nums.every(entero)) return false
  if (op === '+') return nums.length >= 2 && Math.max(...nums) >= 10 && llevaAlguna(nums)
  // Restar de 20 en adelante: 16 − 7 se sabe de memoria en 1.°.
  if (op === '-')
    return nums.length === 2 && nums[0] > nums[1] && nums[0] >= 20 && prestaAlguna(nums[0], nums[1])
  if (op === '×') {
    const [a, b] = nums
    // Por una cifra (2 a 9); por 10 o por 100 es cálculo mental y se elige.
    return nums.length === 2 && a >= 10 && b >= 2 && b <= 9
  }
  return false
}

export const resultado = (nums, op) =>
  op === '+' ? nums.reduce((s, x) => s + x, 0) : op === '-' ? nums[0] - nums[1] : nums[0] * nums[1]

const limpiar = (html) =>
  String(html ?? '')
    .replace(/<[^>]+>/g, ' ')
    .replace(/\s+/g, ' ')
    .trim()

/**
 * La cuenta de un ejercicio del camino, o null si no va en columna. Sirve el
 * campo `columna` que ponen algunos generadores (problemas: el niño elige si
 * suma o resta) o una operación escrita tal cual: «48 + 27 = ?».
 */
export function cuentaDe(e) {
  if (!e || e.tipo || e.ayudaTipo) return null
  if (e.columna) {
    const { nums, op } = e.columna
    return vaEnColumna(nums, op) && String(resultado(nums, op)) === String(e.correcta)
      ? { ...e.columna }
      : null
  }
  if (/frac/.test(String(e.pregunta))) return null
  const m = limpiar(e.pregunta).match(/^(?:¿Cuánto es )?(\d+) ([+−×-]) (\d+)(?: = \?|\?)$/)
  if (!m) return cuentaDelProblema(e)
  const op = m[2] === '−' ? '-' : m[2]
  const nums = [Number(m[1]), Number(m[3])]
  if (!vaEnColumna(nums, op)) return null
  return String(resultado(nums, op)) === String(e.correcta) ? { nums, op } : null
}

/**
 * Un problema con palabras que se resuelve con UNA cuenta de dos números que
 * aparecen en el texto (dueño, 15-11-2026: «en todo el espacio familiar»).
 * El niño primero elige el signo. Si hay más números, decimales, fracciones
 * o la respuesta no sale de una sola cuenta, no se ofrece: para eso está el
 * cuaderno de cuentas.
 */
export function cuentaDelProblema(e) {
  const ok = Number(e?.correcta)
  if (!Number.isInteger(ok) || ok < 0) return null
  const texto = limpiar(`${e.pregunta ?? ''} ${e.contexto ?? ''}`)
  // Decimales, horas, fracciones, porcentajes o una cuenta ya escrita con
  // signos (negativos, «7 + ? = 12»): no es un problema de una sola cuenta.
  if (/\d[.,:/]\d|frac|%|[+−×÷=-]/.test(texto)) return null
  const nums = [...new Set((texto.match(/\d+/g) ?? []).map(Number))]
  if (nums.length !== 2) return null
  const [x, y] = nums
  const a = Math.max(x, y),
    b = Math.min(x, y)
  const posibles = [
    ['+', [x, y]],
    ['-', [a, b]],
    ['×', b <= 9 ? [a, b] : null],
  ].filter(([op, n]) => n && resultado(n, op) === ok)
  if (posibles.length !== 1) return null
  const [op, n] = posibles[0]
  return vaEnColumna(n, op) ? { nums: n, op, elegir: true } : null
}

/** Los signos para elegir en un problema: el × sólo cuando la cuenta es de multiplicar. */
export const signosDe = (op) => (op === '×' ? ['+', '-', '×'] : ['+', '-'])

/**
 * Lo que el niño arma en el cuaderno de cuentas: dos números y un signo.
 * Devuelve la cuenta o el motivo por el que todavía no se puede.
 */
export function armarDelCuaderno(a, op, b) {
  const x = Number(a),
    y = Number(b)
  if (!/^\d{1,6}$/.test(String(a)) || !/^\d{1,6}$/.test(String(b)))
    return { error: 'Escribe los dos números, sin comas ni puntos.' }
  if (op === '-' && y > x) return { error: 'Para restar, arriba va el número más grande.' }
  if (op === '×' && y > 9)
    return { error: 'Para multiplicar aquí, abajo va un número de una cifra.' }
  return { cuenta: { nums: [x, y], op } }
}

/**
 * La cuenta armada para dibujarla: cada número con sus cifras alineadas a la
 * derecha en `n` columnas (null donde no hay cifra) y el resultado esperado.
 */
export function armar(nums, op) {
  const r = resultado(nums, op)
  const n = Math.max(String(r).length, ...nums.map((x) => String(x).length))
  const alinear = (x) => {
    const c = cifras(x)
    return [...Array(n - c.length).fill(null), ...c]
  }
  return { nums, op, r, n, filas: nums.map(alinear), R: alinear(r) }
}

/** Una casilla del resultado está bien. Delante del número vale vacía o 0. */
export const casillaBien = (c, i, v) => (c.R[i] == null ? v == null || v === 0 : v === c.R[i])

/** Todas las casillas del resultado están bien. */
export const todoBien = (c, res) => c.R.every((_, i) => casillaBien(c, i, res[i]))

/** La primera columna mal desde la derecha (las unidades), o -1. */
export function primeraMal(c, res) {
  for (let i = c.n - 1; i >= 0; i--) if (!casillaBien(c, i, res[i])) return i
  return -1
}

const LUGAR = ['unidades', 'decenas', 'centenas', 'unidades de mil', 'decenas de mil']
export const lugar = (c, i) => LUGAR[c.n - 1 - i] ?? 'columna'

/** Lo que lleva a la columna i desde la de su derecha (suma y multiplicación). */
export function llevaA(c, i) {
  let lleva = 0
  for (let k = c.n - 1; k > i; k--) {
    const s =
      c.op === '+'
        ? c.filas.reduce((t, f) => t + (f[k] ?? 0), 0) + lleva
        : (c.filas[0][k] ?? 0) * c.nums[1] + lleva
    lleva = Math.floor(s / 10)
  }
  return lleva
}

/** Cuánto da la columna i antes de separar lo que se lleva. */
export function totalColumna(c, i) {
  if (c.op === '+') return c.filas.reduce((t, f) => t + (f[i] ?? 0), 0) + llevaA(c, i)
  if (c.op === '×') return (c.filas[0][i] ?? 0) * c.nums[1] + llevaA(c, i)
  return null
}

/** ¿La columna de las unidades de la resta necesita prestar? (para el primer consejo) */
export const prestaEn = (c, i) => {
  // Lo que queda arriba en la columna i después de los préstamos que hacen falta.
  let presto = 0
  for (let k = c.n - 1; k >= i; k--) {
    const arriba = (c.filas[0][k] ?? 0) - presto
    const abajo = c.filas[1][k] ?? 0
    if (k === i) return arriba < abajo
    presto = arriba < abajo ? 1 : 0
  }
  return false
}

/** Qué dice Kusi cuando una columna está mal: dónde mirar, sin dar la respuesta. */
export function porQue(c, i) {
  const l = lugar(c, i)
  if (c.R[i] == null) return `En las ${l} no va nada: la cuenta ya terminó.`
  if (c.op === '+') {
    const ll = llevaA(c, i)
    const sumandos = c.filas.map((f) => f[i] ?? 0).join(' + ')
    return ll
      ? `Mira las ${l}: ${sumandos}, y no te olvides de ${ll === 1 ? 'la que llevabas' : `las ${ll} que llevabas`}.`
      : `Mira las ${l}: suma otra vez ${sumandos}.`
  }
  if (c.op === '-') {
    if (prestaEn(c, i))
      return `En las ${l} arriba hay menos que abajo: toca la cifra de su izquierda para prestar 10.`
    return `Mira las ${l}: quita otra vez, con lo que quedó arriba después de prestar.`
  }
  const ll = llevaA(c, i)
  const d = c.filas[0][i]
  if (d == null) return `En las ${l} sólo va lo que llevabas: ${ll}.`
  return ll
    ? `Mira las ${l}: ${d} × ${c.nums[1]}, y súmale ${ll === 1 ? 'la que llevabas' : `las ${ll} que llevabas`}.`
    : `Mira las ${l}: ${d} × ${c.nums[1]}.`
}

/** El primer consejo: por dónde empezar. */
export function comoEmpezar(c) {
  const u = c.n - 1
  if (c.op === '-')
    return prestaEn(c, u)
      ? `Empieza por las unidades: ${c.filas[0][u]} − ${c.filas[1][u]} no se puede. Toca la cifra de arriba a su izquierda para prestar.`
      : `Empieza por las unidades: ${c.filas[0][u]} − ${c.filas[1][u]}.`
  const t =
    c.op === '+' ? c.filas.map((f) => f[u] ?? 0).join(' + ') : `${c.filas[0][u]} × ${c.nums[1]}`
  return `Empieza por las unidades: ${t}. Si pasa de 9, anota arriba lo que llevas.`
}

/**
 * ¿Sirve el cuaderno «Hacer una cuenta en columna» en esta pregunta?
 * Dueño, 21-12-2026: «quitar el botón donde no sirve». Salía en toda pregunta
 * de Matemática con dos números, también en la ley de signos, en las
 * coordenadas del mapa o con fracciones, donde una suma en columna no ayuda.
 * Sólo cuando hay una cuenta de enteros positivos que hacer y algún número de
 * dos cifras o más (3 + 4 se resuelve de cabeza).
 */
export function sirveCuaderno(texto) {
  const t = String(texto ?? '')
  // Negativos, fracciones, coordenadas (x, y), potencias y decimales.
  // El signo pegado al número es un negativo; «347 − 285» con espacios es restar.
  if (/(^|[^\d\s]|[^\d]\s)[−-]\d/.test(t)) return false
  if (/\d\s*\/\s*\d|\(\s*\d+\s*[,;]\s*\d+\s*\)|[²³^]|\d,\d/.test(t)) return false
  const nums = (t.match(/\d+(?:\.\d{3})*/g) ?? []).map((n) => Number(n.replace(/\./g, '')))
  if (nums.length < 2) return false
  return nums.some((n) => n >= 10)
}

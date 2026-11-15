/**
 * «El ábaco japonés» del patio de juegos (dueño, 14-11-2026: «que entre a
 * trabajar números y sumas, pero que también esté en el patio»). Es un soroban:
 * en cada varilla una cuenta arriba que vale 5 y cuatro abajo que valen 1; una
 * cuenta vale sólo cuando toca la viga del medio.
 *
 * El soroban no es parte de la Estrategia Nacional: aquí es una herramienta para
 * llegar a los aprendizajes de números y operaciones del Anexo 1. Por eso cada
 * modo cuenta para un aprendizaje del grado (monedas y escalera, como la
 * tiendita) y la dificultad sale del escalón del niño en ese aprendizaje.
 *
 * Aquí vive sólo la lógica, para poder probarla (components/familia/Abaco.jsx).
 */

export const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))

/** Varillas por grado: lo justo para los números del grado, y que quepa en el celular. */
export const varillasDe = (grado) => (Number(grado) <= 2 ? 3 : Number(grado) <= 4 ? 4 : 5)

/** Una varilla: la cuenta de 5 abajo (contando) y cuántas de 1 arriba (contando). */
export const varillaDe = (d) => ({ cinco: d >= 5, unos: d % 5 })
export const digitoDe = (v) => (v.cinco ? 5 : 0) + v.unos

export function ponerNumero(n, varillas) {
  return String(n)
    .padStart(varillas, '0')
    .slice(-varillas)
    .split('')
    .map((d) => varillaDe(Number(d)))
}
export const valorDe = (estado) => estado.reduce((t, v) => t * 10 + digitoDe(v), 0)

/**
 * Los modos y el aprendizaje del Anexo 1 al que suma cada uno, por grado.
 * Formar números sólo es un aprendizaje propio en 1.°; en los demás grados se
 * practica dentro del cálculo, así que cuenta para el mismo aprendizaje que las
 * sumas. «Multiplicar sumando» (3.° y 4.°) es la multiplicación como suma
 * repetida, que es por donde se entiende.
 */
export const MODOS_ABACO = {
  formar: {
    nombre: 'Formar números',
    d: 'Pon el número en el ábaco: unidades, decenas, centenas.',
    ic: '🔢',
  },
  sumar: {
    nombre: 'Sumar y restar',
    d: 'Ya está puesto el primer número. Suma o resta moviendo las cuentas.',
    ic: '➕',
  },
  multiplicar: {
    nombre: 'Multiplicar sumando',
    d: '3 × 12 es sumar 12 tres veces. Súmalo en el ábaco, una vez tras otra.',
    ic: '✖️',
  },
}
export const APRENDIZAJE_ABACO = {
  1: { formar: 'mat-1-n-f0', sumar: 'mat-1-n-f1' },
  2: { formar: 'mat-2-n-f0', sumar: 'mat-2-n-f0' },
  3: { formar: 'mat-3-n-f0', sumar: 'mat-3-n-f0', multiplicar: 'mat-3-n-f0' },
  4: { formar: 'mat-4-n-f0', sumar: 'mat-4-n-f0', multiplicar: 'mat-4-n-f0' },
  5: { formar: 'mat-5-n-f0', sumar: 'mat-5-n-f0' },
  6: { formar: 'mat-6-n-f0', sumar: 'mat-6-n-f0' },
}
/** El aprendizaje con que el patio muestra el ábaco («Cuenta para…»). */
export const APRENDIZAJE_PATIO_ABACO = Object.fromEntries(
  Object.entries(APRENDIZAJE_ABACO).map(([g, m]) => [g, m.sumar]),
)
export const modosDelGrado = (grado) => Object.keys(APRENDIZAJE_ABACO[Number(grado)] ?? {})

export const RETOS_POR_RONDA = 6

/** El tope de los números por grado y escalón (🌱 N, 🌿 P, ⭐ L y ✅ OK). */
function tope(grado, nivel) {
  const g = Number(grado)
  const k = { N: 0, P: 1, L: 2, OK: 2 }[nivel] ?? 0
  const tabla = {
    1: [20, 99, 99],
    2: [99, 999, 999],
    3: [999, 999, 9999],
    4: [999, 9999, 9999],
    5: [9999, 99999, 99999],
    6: [9999, 99999, 99999],
  }
  return (tabla[g] ?? tabla[2])[k]
}

const digitos = (n) => String(n).split('').reverse().map(Number)

/** ¿Alguna columna pasa de 9 (suma) o pide prestado (resta)? */
export function llevaOPresta(a, b, signo) {
  const da = digitos(a)
  const db = digitos(b)
  return db.some((d, i) => (signo > 0 ? (da[i] ?? 0) + d > 9 : (da[i] ?? 0) - d < 0))
}
/** ¿Alguna columna necesita a los «amigos del 5» (cruzar el 5 sin llevar)? */
export function usaAmigosDel5(a, b, signo) {
  const da = digitos(a)
  const db = digitos(b)
  return db.some((d, i) => {
    const c = da[i] ?? 0
    const r = c + signo * d
    return r >= 0 && r <= 9 && d > 0 && c < 5 !== r < 5
  })
}

function formar(grado, nivel) {
  const max = tope(grado, nivel)
  let n = rnd(Math.min(11, max), max)
  // En ⭐ salen números con ceros en medio (305, 4070): ahí se equivocan.
  if ((nivel === 'L' || nivel === 'OK') && n >= 100) {
    const s = String(n).split('')
    s[rnd(1, s.length - 2)] = '0'
    n = Number(s.join(''))
  }
  return { tipo: 'formar', inicio: 0, pasos: [n], texto: `Forma el ${n}` }
}

/**
 * Sumas y restas por escalón: 🌱 sin llevar y sin cruzar el 5, 🌿 con «amigos
 * del 5» y sin llevar, ⭐ llevando o prestando («amigos del 10»).
 */
function sumar(grado, nivel) {
  const max = tope(grado, nivel)
  const quiere = nivel === 'N' ? 'simple' : nivel === 'P' ? 'cinco' : 'diez'
  for (let i = 0; i < 400; i++) {
    const signo = Math.random() < (nivel === 'N' ? 0.25 : 0.4) ? -1 : 1
    const a = rnd(Math.min(10, max), max)
    const b = rnd(1, Math.max(1, Math.min(nivel === 'N' ? 9 : max, a)))
    const r = a + signo * b
    if (r < 0 || r > max) continue
    const lleva = llevaOPresta(a, b, signo)
    const cinco = usaAmigosDel5(a, b, signo)
    const ok = quiere === 'simple' ? !lleva && !cinco : quiere === 'cinco' ? !lleva && cinco : lleva
    if (!ok) continue
    return {
      tipo: 'sumar',
      inicio: a,
      signo,
      sumando: b,
      pasos: [r],
      texto: `${a} ${signo > 0 ? '+' : '−'} ${b}`,
    }
  }
  return { tipo: 'sumar', inicio: 12, signo: 1, sumando: 3, pasos: [15], texto: '12 + 3' }
}

function multiplicar(grado, nivel) {
  const veces = nivel === 'N' ? rnd(2, 3) : rnd(3, 5)
  const n = nivel === 'N' ? rnd(2, 9) : nivel === 'P' ? rnd(11, 24) : rnd(25, 99)
  return {
    tipo: 'multiplicar',
    inicio: 0,
    sumando: n,
    veces,
    pasos: Array.from({ length: veces }, (_, k) => n * (k + 1)),
    texto: `${veces} × ${n}`,
  }
}

export function armarReto(modo, grado, nivel) {
  if (modo === 'multiplicar') return multiplicar(grado, nivel)
  if (modo === 'sumar') return sumar(grado, nivel)
  return formar(grado, nivel)
}
export function armarRonda(modo, grado, nivel) {
  return Array.from({ length: RETOS_POR_RONDA }, () => armarReto(modo, grado, nivel))
}

const NOMBRE_VARILLA = ['unidades', 'decenas', 'centenas', 'unidades de mil', 'decenas de mil']

/**
 * La pista: la primera varilla (de izquierda a derecha) que todavía no está
 * como debe, y con qué dedos se mueve. Para sumar y restar dice si toca usar a
 * los amigos del 5 o del 10, que es lo que se aprende con el soroban.
 */
export function pista(reto, actual, meta) {
  const da = digitos(actual)
  const dm = digitos(meta)
  const largo = Math.max(da.length, dm.length)
  for (let i = largo - 1; i >= 0; i--) {
    const c = da[i] ?? 0
    const m = dm[i] ?? 0
    if (c === m) continue
    const donde = `En las ${NOMBRE_VARILLA[i] ?? 'varillas'}`
    if (reto.tipo === 'formar') {
      const v = varillaDe(m)
      return `${donde} va un ${m}: ${v.cinco ? 'baja la cuenta de 5' : 'la cuenta de 5 queda arriba'}${v.unos ? ` y sube ${v.unos} de abajo` : ''}.`
    }
    const k = m - c
    const q = Math.abs(k)
    const resto = (n, verbo) => (n ? ` y ${verbo} ${n}` : '')
    if (k > 0 && c < 5 && m >= 5)
      return q < 5
        ? `${donde} suma ${q}: amigos del 5, baja el 5 y quita ${5 - q}.`
        : `${donde} suma ${q}: baja el 5${resto(q - 5, 'sube')}.`
    if (k < 0 && c >= 5 && m < 5)
      return q < 5
        ? `${donde} quita ${q}: amigos del 5, sube el 5 y añade ${5 - q}.`
        : `${donde} quita ${q}: sube el 5${resto(q - 5, 'baja')}.`
    return k > 0
      ? `${donde} suma ${q}: sube cuentas con el pulgar.`
      : `${donde} quita ${q}: baja cuentas con el índice.`
  }
  return 'Ya está: toca «Revisar».'
}

/**
 * La pista cuando hay que llevar o prestar, mirando la columna de las unidades
 * del sumando antes de moverla: es la que más cuesta.
 */
export function pistaLlevar(reto) {
  if (reto.tipo !== 'sumar') return null
  const c = reto.inicio % 10
  const d = reto.sumando % 10
  if (reto.signo > 0 && c + d > 9)
    return `Las unidades no alcanzan: amigos del 10. Sube 1 en las decenas y quita ${10 - d} en las unidades.`
  if (reto.signo < 0 && c - d < 0)
    return `No alcanza para quitar ${d}: amigos del 10. Quita 1 en las decenas y añade ${10 - d} en las unidades.`
  return null
}

/** Cómo se mueven los dedos en cada modo: va como ayuda bajo el soroban. */
export const DEDOS = {
  formar: 'Pulgar: sube las cuentas de abajo. Índice: baja la cuenta de 5 y baja las de abajo.',
  sumar:
    'Amigos del 5: para sumar 4 sin cuentas libres, baja el 5 y quita 1. Amigos del 10: para sumar 9, sube 1 en la varilla de la izquierda y quita 1.',
  multiplicar: 'Suma el mismo número una vez tras otra. Toca «Revisar» después de cada vez.',
}

/** Para la mano del tutorial: qué cuenta tocar ahora para acercarse a `meta` (o null si ya está). */
export function dedoHacia(estado, meta) {
  const n = estado.length
  const digitos = String(meta).padStart(n, '0').slice(-n).split('').map(Number)
  for (let k = 0; k < n; k++) {
    const v = estado[k],
      d = digitos[k]
    const cinco = d >= 5,
      unos = d % 5
    if (v.cinco !== cinco) return { k, cielo: true, sube: v.cinco }
    if (v.unos < unos) return { k, cielo: false, b: v.unos, sube: true }
    if (v.unos > unos) return { k, cielo: false, b: unos, sube: false }
  }
  return null
}

const LUGARES = [
  ['unidad', 'unidades'],
  ['decena', 'decenas'],
  ['centena', 'centenas'],
  ['unidad de mil', 'unidades de mil'],
  ['decena de mil', 'decenas de mil'],
]
/**
 * Cómo se forma el número del ábaco, en palabras (dueño, 15-11-2026: «que
 * mencione cuánto vale cada uno y cómo se forman los números»):
 * «17 = 1 decena + 7 unidades (5 + 1 + 1)».
 */
export function formaDe(estado) {
  const n = estado.length
  const partes = []
  estado.forEach((v, k) => {
    const d = digitoDe(v)
    if (!d) return
    const [uno, varios] = LUGARES[n - 1 - k]
    const cuentas = [...(v.cinco ? [5] : []), ...Array(v.unos).fill(1)]
    partes.push(
      `${d} ${d === 1 ? uno : varios}${cuentas.length > 1 ? ` (${cuentas.join(' + ')})` : ''}`,
    )
  })
  const total = valorDe(estado)
  return partes.length ? `${total} = ${partes.join(' + ')}` : '0: ninguna cuenta toca la viga'
}

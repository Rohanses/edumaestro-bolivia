// Generadores de ejercicios de los juegos del Espacio familia. Cada llamada
// arma un ejercicio nuevo con reglas fijas (sin IA), así que no se repiten.
// Los dibujos salen como SVG/HTML propios: nada viene de afuera ni del usuario.
// Las lecturas sí están escritas a mano y se eligen al azar.

import { GEN_456, JUEGOS_456, cuerpo } from './generadores456.js'
import { GEN_MAS, JUEGOS_MAS, LECTURAS_MAS } from './generadoresMas.js'
import { PUESTOS, QUIENES, elegir } from './productos.js'
import { FRUTAS, SIMBOLOS, cuentoResta, cuantosDe, etiquetas, variado } from './cosas1.js'
import { VARIANTES } from './variantes.js'
import { poligono3d } from './figuras3d.js'

// Los cuerpos de 3.° se dibujan igual que los de 4.°, en vez de un emoji.
const SOLIDO = { '🧊': 'cubo', '📦': 'prisma', '🥫': 'cilindro' }

export const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))
export const pick = (arr) => arr[rnd(0, arr.length - 1)]
export const mezclar = (arr) => {
  const a = arr.slice()
  for (let i = a.length - 1; i > 0; i--) {
    const j = rnd(0, i)
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}
export const esc = (s) =>
  String(s).replace(
    /[&<>"]/g,
    (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c],
  )
export function opciones(correcta, distractores, n = 4) {
  const vistos = new Set([String(correcta)])
  const out = [correcta]
  for (const d of distractores) {
    if (out.length >= n) break
    if (d === null || d === undefined || (typeof d === 'number' && d < 0) || vistos.has(String(d)))
      continue
    vistos.add(String(d))
    out.push(d)
  }
  return mezclar(out)
}
const UN = [
  'cero',
  'uno',
  'dos',
  'tres',
  'cuatro',
  'cinco',
  'seis',
  'siete',
  'ocho',
  'nueve',
  'diez',
  'once',
  'doce',
  'trece',
  'catorce',
  'quince',
  'dieciséis',
  'diecisiete',
  'dieciocho',
  'diecinueve',
]
const VEINTI = [
  'veinte',
  'veintiuno',
  'veintidós',
  'veintitrés',
  'veinticuatro',
  'veinticinco',
  'veintiséis',
  'veintisiete',
  'veintiocho',
  'veintinueve',
]
const DEC = {
  3: 'treinta',
  4: 'cuarenta',
  5: 'cincuenta',
  6: 'sesenta',
  7: 'setenta',
  8: 'ochenta',
  9: 'noventa',
}
export function enLetras(n) {
  if (n < 20) return UN[n]
  if (n < 30) return VEINTI[n - 20]
  const d = Math.floor(n / 10),
    u = n % 10
  return DEC[d] + (u ? ' y ' + UN[u] : '')
}
export const frac = (a, b) => `<span class="frac"><b>${a}</b><span>${b}</span></span>`
// `quitadas`: en una resta, los cuadritos que se quitan quedan borrosos y
// tachados (dueño, 15-11-2026): así se ve qué se resta y qué queda.
export function tira(partes, pintadas, extra = 0, quitadas = 0) {
  const w = 340,
    h = 64,
    gap = 4,
    cw = (w - gap * (partes - 1)) / partes
  let r = ''
  for (let i = 0; i < partes; i++) {
    const x = (i * (cw + gap)).toFixed(1)
    const quitada = i >= pintadas + extra && i < pintadas + extra + quitadas
    const color =
      i < pintadas
        ? 'var(--sun)'
        : i < pintadas + extra
          ? 'var(--fam)'
          : quitada
            ? 'var(--sun)'
            : 'var(--card)'
    r += `<rect x="${x}" y="2" width="${cw.toFixed(1)}" height="${h - 4}" rx="6" fill="${color}" stroke="var(--ink)" stroke-width="2"${quitada ? ' class="quitada" opacity="0.32" stroke-dasharray="5 4"' : ''}/>`
    if (quitada)
      r += `<line x1="${(+x + 6).toFixed(1)}" y1="10" x2="${(+x + cw - 6).toFixed(1)}" y2="${h - 10}" stroke="var(--ink)" stroke-width="2.5" opacity="0.55" stroke-linecap="round"/>`
  }
  return `<svg class="tira" viewBox="-2 0 ${w + 4} ${h}" role="img" aria-label="Tira en ${partes} partes${quitadas ? `, ${quitadas} tachadas` : ''}">${r}</svg>`
}
export const emojis = (e, n) => Array.from({ length: n }, () => `<span>${e}</span>`).join('')

// Cuando se equivoca, el juego le muestra por qué con su propio número.
export function porqueDiv(p, a, x) {
  const t = a * x
  if (t === p) return ''
  return t < p
    ? `Si a cada uno le tocaran ${x}: ${a} × ${x} = ${t}. Todavía sobran ${p - t}, así que le tocan más.`
    : `Si a cada uno le tocaran ${x}: ${a} × ${x} = ${t}. Harían falta ${t - p} más de los que hay, así que le tocan menos.`
}
export function porquePrueba(p, a, x) {
  const t = a * x
  return `Prueba: ${a} × ${x} = ${t}. ${t < p ? `Es menos que ${p}, tiene que ser un número más grande.` : `Es más que ${p}, tiene que ser un número más chico.`}`
}
export function porqueSaltos(p, a, x) {
  const t = a * x
  return `Con ${x} saltos de ${a} llegas a ${t}. ${t < p ? `Todavía no llegas a ${p}: faltan saltos.` : `Te pasas de ${p}: son menos saltos.`}`
}
export function porqueMul(f, c, x) {
  return `${f} filas de ${c} es ${Array(f).fill(c).join(' + ')} = ${f * c}, no ${x}.`
}

// ---------- generadores: cada uno arma un ejercicio nuevo, sin IA ----------
export const GEN = {
  ...GEN_456,
  ...GEN_MAS,
  'mat-1-n-f0': {
    N() {
      // Cada vez otra cosa del banco de 1.° (cosas1.js): antes eran siempre 6 dibujos.
      const n = rnd(3, 10),
        [x] = variado(1)
      return {
        pregunta: `¿${cuantosDe(x)} hay?`,
        visual: `<div class="visual grande">${emojis(x.e, n)}</div>`,
        correcta: n,
        ops: opciones(n, [n - 1, n + 1, n + 2, n - 2]),
        pista: 'Toca cada dibujo con el dedo mientras cuentas en voz alta.',
        hablar: `¿${cuantosDe(x)} hay?`,
      }
    },
    P() {
      const n = rnd(13, 59),
        inv = (n % 10) * 10 + Math.floor(n / 10)
      return {
        pregunta: `¿Cuál es el número «${enLetras(n)}»?`,
        correcta: n,
        ops: opciones(n, [inv !== n ? inv : null, n + 10, n - 10, n + 1]),
        pista: `Primero escucha las decenas: «${enLetras(Math.floor(n / 10) * 10)}» son ${Math.floor(n / 10)} decenas. Lo que viene después son las unidades.`,
        hablar: `¿Cuál es el número ${enLetras(n)}?`,
      }
    },
    L() {
      const d = rnd(2, 9),
        u = rnd(1, 9),
        n = d * 10 + u
      const atados = Array.from(
        { length: d },
        () => `<span class="atado">${'<i></i>'.repeat(10)}</span>`,
      ).join('')
      const sueltos = Array.from({ length: u }, () => '<span class="suelto"></span>').join(' ')
      return {
        pregunta: '¿Qué número forman?',
        visual: `<div class="atados">${atados}<span>${sueltos}</span></div><div class="cuenta">${d} atados de 10 y ${u} sueltos</div>`,
        correcta: n,
        ops: opciones(n, [u * 10 + d, d + u, n + 10, n - 1]),
        pista: 'Cada atado tiene 10. Cuenta de 10 en 10 y después suma los sueltos.',
        hablar: '¿Qué número forman?',
      }
    },
  },
  'mat-2-n-f0': {
    N() {
      if (Math.random() < 0.5) {
        const a = rnd(2, 6),
          b = rnd(1, 4),
          [x] = elegir(1, { contables: true }),
          quien = pick(QUIENES)
        return {
          pregunta: `${quien} compró ${a} ${x.p} y después ${b} más. ¿Cuánt${x.f ? 'as' : 'os'} ${x.p} tiene?`,
          visual: `<div class="visual">${emojis(x.e, a)}<span>➕</span>${emojis(x.e, b)}</div>`,
          correcta: a + b,
          ops: opciones(a + b, [a + b + 1, a + b - 1, a, a - b]),
          pista: `Junta ${x.f ? 'todas las' : 'todos los'} ${x.p} y cuéntal${x.f ? 'as' : 'os'} desde ${x.f ? 'la primera' : 'el primero'}.`,
          hablar: `${quien} compró ${a} ${x.p} y después ${b} más. ¿Cuánt${x.f ? 'as' : 'os'} ${x.p} tiene?`,
        }
      }
      // Antes, siempre naranjas (dueño, 10-11-2026): ahora un cuentito distinto.
      const a = rnd(5, 9),
        b = rnd(1, a - 2)
      const { pregunta, x } = cuentoResta(a, b)
      return {
        pregunta,
        visual: `<div class="visual">${emojis(x.e, a - b)}${Array.from({ length: b }, () => `<span style="opacity:.25">${x.e}</span>`).join('')}</div>`,
        correcta: a - b,
        ops: opciones(a - b, [a + b, a - b + 1, a - b - 1, b]),
        pista: 'Los dibujos clarito ya no están. Cuenta solo los que quedan.',
        hablar: pregunta,
      }
    },
    P() {
      if (Math.random() < 0.5) {
        const a = rnd(12, 35),
          b = rnd(8, 19)
        return {
          pregunta: `En el micro van ${a} personas. Suben ${b}. ¿Cuántas van ahora?`,
          visual: '<div class="visual grande">🚌</div>',
          correcta: a + b,
          ops: opciones(a + b, [a - b, a + b + 10, a + b - 10, a + b + 1]),
          // En columna: el niño elige si suma o resta y después la escribe.
          columna: { nums: [a, b], op: '+', elegir: true },
          pista: '¿Suben o bajan? Si suben, son más: hay que sumar.',
          hablar: `En el micro van ${a} personas. Suben ${b}. ¿Cuántas van ahora?`,
        }
      }
      const a = rnd(30, 50),
        b = rnd(11, 19)
      return {
        pregunta: `Juan tenía ${a} figuritas. Le regaló ${b} a su primo. ¿Cuántas le quedan?`,
        visual: '<div class="visual grande">🃏</div>',
        correcta: a - b,
        ops: opciones(a - b, [a + b, a - b + 10, a - b - 10, a - b + 1]),
        columna: { nums: [a, b], op: '-', elegir: true },
        pista: 'Si regala, le quedan menos: hay que restar.',
        hablar: `Juan tenía ${a} figuritas. Le regaló ${b} a su primo. ¿Cuántas le quedan?`,
      }
    },
    L() {
      const t = rnd(70, 95),
        m = rnd(20, 35),
        tt = rnd(15, t - m - 8),
        q = t - m - tt
      return {
        pregunta: `Doña Rosa llevó ${t} salteñas a la feria. Vendió ${m} en la mañana y ${tt} a mediodía. ¿Cuántas le quedan?`,
        visual: '<div class="visual grande">🥟</div>',
        correcta: q,
        ops: opciones(q, [m + tt, t - m, t - tt, q + 10]),
        pista:
          'Hazlo en dos pasos: primero suma todo lo que vendió, después réstalo de lo que llevó.',
        hablar: `Doña Rosa llevó ${t} salteñas a la feria. Vendió ${m} en la mañana y ${tt} a mediodía. ¿Cuántas le quedan?`,
      }
    },
  },
  'mat-2-e-f0': {
    N() {
      const [a, b, c0] = mezclar(SIMBOLOS).slice(0, 3)
      const tres = Math.random() < 0.4
      const c = tres ? c0 : null
      const patron = tres ? [a, b, c, a, b, c, a, b] : [a, b, a, b, a, b, a]
      const sigue = tres ? c : b
      return {
        tipo: 'serie',
        serie: patron.concat(['?']),
        correcta: sigue,
        ops: opciones(sigue, [a, b, c, SIMBOLOS.find((x) => ![a, b, c].includes(x))], 3),
        pista: 'Di los dibujos en voz alta, uno por uno. ¿Qué suena después?',
        pregunta: '¿Qué sigue?',
        hablar: '¿Qué sigue?',
      }
    },
    P() {
      const salto = pick([2, 5, 10]),
        ini = salto === 10 ? rnd(1, 9) * 10 : rnd(1, 10) * (salto === 5 ? 5 : 1)
      const serie = [0, 1, 2, 3].map((i) => ini + i * salto),
        sig = ini + 4 * salto
      return {
        tipo: 'serie',
        serie: serie.concat(['?']),
        correcta: sig,
        ops: opciones(sig, [sig + 1, sig - 1, sig + salto, sig - salto + 1]),
        pista: '¿Cuánto salta de un número al otro? Sigue saltando igual.',
        pregunta: '¿Qué número sigue?',
        hablar: '¿Qué número sigue?',
      }
    },
    L() {
      const salto = pick([3, 4, 5, -2, -3, -5]),
        ini = salto > 0 ? rnd(1, 20) : rnd(40, 60)
      const serie = [0, 1, 2, 3, 4].map((i) => ini + i * salto),
        hueco = rnd(1, 3),
        falta = serie[hueco]
      const vis = serie.map((v, i) => (i === hueco ? '?' : v))
      return {
        tipo: 'serie',
        serie: vis,
        correcta: falta,
        ops: opciones(falta, [falta + 1, falta - 1, falta + salto, falta - salto + 1]),
        pista: 'Mira si la serie crece o baja, y de cuánto en cuánto.',
        pregunta: '¿Qué número falta?',
        hablar: '¿Qué número falta?',
      }
    },
  },
  'mat-3-n-f0': {
    // Primero la operación; el material (caramelos, maple, saltos, tabla) es la ayuda.
    // k es el número de pregunta en la ronda: los números crecen dentro del nivel.
    N(k) {
      const [lo, hi] = k < 2 ? [2, 3] : k < 4 ? [2, 5] : [3, 6]
      if (k % 2 === 0) {
        const f = rnd(lo, hi),
          c = rnd(lo, hi),
          p = f * c
        return {
          op: 'mul',
          a: f,
          b: c,
          p,
          ayudaTipo: 'maple',
          f,
          c,
          filas: 0,
          pregunta: `${f} × ${c} = ?`,
          contexto: `Como ${f} filas de ${c} huevos en un maple.`,
          correcta: p,
          ops: opciones(p, [f + c, p + c, p - c, p + 1]),
          hablar: `${f} por ${c}`,
        }
      }
      const a = rnd(Math.max(2, lo), hi),
        b = rnd(lo, hi),
        p = a * b
      return {
        op: 'div',
        a,
        b,
        p,
        ayudaTipo: 'reparte',
        platos: Array(a).fill(0),
        resto: p,
        pregunta: `${p} ÷ ${a} = ?`,
        contexto: `Como repartir ${p} caramelos en ${a} platos.`,
        correcta: b,
        ops: opciones(b, [p - a, b + 1, b - 1, a]),
        hablar: `${p} dividido entre ${a}`,
      }
    },
    P(k) {
      const [lo, hi] = k < 2 ? [2, 5] : k < 4 ? [3, 7] : [6, 9]
      const a = rnd(lo, hi),
        b = rnd(lo, hi),
        p = a * b
      if (k % 2 === 0)
        return {
          op: 'mul',
          a,
          b,
          p,
          ayudaTipo: 'saltos',
          modo: 'mul',
          pos: 0,
          n: 0,
          pregunta: `${b} × ${a} = ?`,
          contexto: `Como dar ${b} saltos de ${a} en la recta.`,
          correcta: p,
          ops: opciones(p, [a + b, p + a, p - a, p + 1]),
          hablar: `${b} por ${a}`,
        }
      return {
        op: 'div',
        a,
        b,
        p,
        ayudaTipo: 'saltos',
        modo: 'div',
        pos: 0,
        n: 0,
        pregunta: `${p} ÷ ${a} = ?`,
        contexto: `Como contar cuántos saltos de ${a} hay hasta ${p}.`,
        correcta: b,
        ops: opciones(b, [p - a, b + 1, b - 1, a]),
        hablar: `${p} dividido entre ${a}`,
      }
    },
    L(k) {
      const [lo, hi] = k < 2 ? [3, 6] : [6, 9]
      const a = rnd(lo, hi),
        b = rnd(lo, hi),
        p = a * b,
        tipo = k < 2 ? k : k % 3
      const base = {
        op: 'div',
        a,
        b,
        p,
        ayudaTipo: 'tabla',
        correcta: b,
        ops: opciones(b, [p - a, b + 1, b - 1, a]),
      }
      if (tipo === 0)
        return { ...base, pregunta: `${p} ÷ ${a} = ?`, hablar: `${p} dividido entre ${a}` }
      if (tipo === 1)
        return { ...base, pregunta: `${a} × ? = ${p}`, hablar: `${a} por cuánto da ${p}` }
      const [x] = elegir(1, { contables: true }),
        lugar = pick(PUESTOS)
      return {
        ...base,
        pregunta: `${p} ÷ ${a} = ?`,
        contexto: `En ${lugar} hay ${p} ${x.p} y ${x.f ? 'las' : 'los'} ponen en bolsas de ${a}. ¿Cuántas bolsas llenan?`,
        hablar: `En ${lugar} hay ${p} ${x.p} y ${x.f ? 'las' : 'los'} ponen en bolsas de ${a}. ¿Cuántas bolsas llenan?`,
      }
    },
  },
  'mat-3-g-f0': {
    N() {
      const n = pick([3, 4, 5, 6, 7, 8])
      const lados = Math.random() < 0.5
      const pregunta = lados
        ? '¿Cuántos lados tiene esta figura?'
        : '¿Cuántas esquinas (vértices) tiene esta figura?'
      return {
        pregunta,
        visual: poligono(n),
        correcta: n,
        ops: opciones(n, [n + 1, n - 1, n + 2]),
        pista: lados
          ? 'Pasa el dedo por cada lado y cuéntalos. Marca con la vista dónde empezaste.'
          : 'Toca cada esquina con el dedo y cuéntalas. Marca con la vista dónde empezaste.',
        hablar: pregunta,
      }
    },
    P() {
      const n = pick([3, 4, 5, 6])
      const nombres = { 3: 'Triángulo', 4: 'Cuadrilátero', 5: 'Pentágono', 6: 'Hexágono' }
      if (Math.random() < 0.5)
        return {
          pregunta: '¿Cómo se llama esta figura?',
          visual: poligono(n),
          correcta: nombres[n],
          ops: mezclar(Object.values(nombres)),
          pista: 'Cuenta los lados: tri es 3, cuadri es 4, penta es 5 y hexa es 6.',
          hablar: '¿Cómo se llama esta figura?',
        }
      return {
        pregunta: `¿Cuántos vértices (esquinas) tiene un ${nombres[n].toLowerCase()}?`,
        visual: poligono(n),
        correcta: n,
        ops: opciones(n, [n + 1, n - 1, n * 2]),
        pista: 'En una figura plana hay tantos vértices como lados. Toca cada esquina.',
        hablar: `¿Cuántos vértices tiene un ${nombres[n]}?`,
      }
    },
    L() {
      const c = pick([
        [
          '¿Cuántas caras tiene una caja de fósforos (prisma rectangular)?',
          6,
          [4, 8, 12],
          '📦',
          'Arriba, abajo, adelante, atrás y los dos costados.',
        ],
        [
          '¿Cuántas aristas (bordes) tiene un cubo?',
          12,
          [6, 8, 10],
          '🧊',
          'Cuenta los bordes de arriba (4), los de abajo (4) y los que suben (4).',
        ],
        [
          '¿Cuántos vértices tiene un cubo?',
          8,
          [6, 4, 12],
          '🧊',
          'Cuatro esquinas arriba y cuatro abajo.',
        ],
        [
          '¿Cuántas caras tiene una pirámide de base cuadrada?',
          5,
          [4, 6, 8],
          '🔺',
          'La base cuadrada y un triángulo por cada lado de la base.',
        ],
        [
          '¿Cuántas caras tiene un prisma triangular (como un toblerone)?',
          5,
          [3, 6, 9],
          '🔺',
          'Dos triángulos en las puntas y tres rectángulos alrededor.',
        ],
        [
          '¿Qué cuerpo rueda: el cilindro o el cubo?',
          'El cilindro',
          ['El cubo', 'Los dos', 'Ninguno'],
          '🥫',
          'Piensa en una lata y en un dado: ¿cuál puedes hacer rodar?',
        ],
      ])
      return {
        pregunta: c[0],
        visual: SOLIDO[c[3]] ? cuerpo(SOLIDO[c[3]]) : `<div class="visual grande">${c[3]}</div>`,
        correcta: c[1],
        ops: opciones(c[1], c[2]),
        pista: c[4],
        hablar: c[0],
      }
    },
  },
  'mat-3-g-f1': {
    N() {
      const l = rnd(3, 13),
        obj = pick(['lápiz', 'crayón', 'clavo', 'listón'])
      return {
        pregunta: `¿Cuánto mide el ${obj}?`,
        visual: regla(0, l, obj),
        correcta: `${l} cm`,
        ops: opciones(`${l} cm`, [`${l + 1} cm`, `${l - 1} cm`, `${l + 2} cm`]),
        pista: 'El objeto empieza en el 0. Mira el número donde termina.',
        hablar: `¿Cuánto mide el ${obj}?`,
      }
    },
    P() {
      const a = rnd(1, 5),
        l = rnd(3, 9),
        b = a + l
      return {
        pregunta: '¿Cuánto mide el lápiz? Ojo: no empieza en el 0.',
        visual: regla(a, b),
        correcta: `${l} cm`,
        ops: opciones(`${l} cm`, [`${b} cm`, `${l + 1} cm`, `${a} cm`]),
        pista: `Empieza en el ${a} y termina en el ${b}. Cuenta los saltos de centímetro entre los dos, o resta ${b} − ${a}.`,
        hablar: '¿Cuánto mide el lápiz?',
      }
    },
    L() {
      const k = rnd(0, 2)
      if (k === 0) {
        const m = rnd(1, 3)
        return {
          pregunta: `${m} ${m === 1 ? 'metro es' : 'metros son'} ¿cuántos centímetros?`,
          visual: '<div class="visual grande">📏</div>',
          correcta: `${m * 100} cm`,
          ops: opciones(`${m * 100} cm`, [`${m * 10} cm`, `${m * 1000} cm`, `${m} cm`]),
          pista: '1 metro tiene 100 centímetros.',
          hablar: `${m} metros, ¿cuántos centímetros son?`,
        }
      }
      if (k === 1) {
        const a = rnd(90, 150),
          b = rnd(30, 60)
        return {
          pregunta: `La mesa mide ${a} cm de largo y la silla ${b} cm. ¿Cuánto más mide la mesa?`,
          visual: '<div class="visual grande">🪑</div>',
          correcta: `${a - b} cm`,
          ops: opciones(`${a - b} cm`, [`${a + b} cm`, `${a - b + 10} cm`, `${a - b - 10} cm`]),
          pista: '«¿Cuánto más?» se resuelve restando el más chico del más grande.',
          hablar: `La mesa mide ${a} centímetros y la silla ${b}. ¿Cuánto más mide la mesa?`,
        }
      }
      const c = pick([
        [
          '¿Qué mide más o menos 1 metro de alto?',
          'Una puerta hasta la manija',
          ['Un lápiz', 'Una casa', 'Una uña'],
        ],
        [
          '¿Qué mide más o menos 1 cm?',
          'El ancho de una uña',
          ['Una cuarta', 'Un cuaderno', 'Un brazo'],
        ],
        [
          '¿Qué mide más o menos 20 cm?',
          'Una cuarta (mano abierta)',
          ['Una puerta', 'Un grano de arroz', 'Una cancha'],
        ],
      ])
      return {
        pregunta: c[0],
        visual: '<div class="visual grande">📐</div>',
        correcta: c[1],
        ops: opciones(c[1], c[2]),
        // El niño elige la imagen, no el nombre (dueño, 15-11-2026).
        imagenes: Object.fromEntries([c[1], ...c[2]].map((o) => [o, IMAGEN_COSA[o]])),
        pista: 'Piensa en cosas que ya mediste en casa con la regla o con tu cuarta.',
        hablar: c[0],
      }
    },
  },
  'mat-3-e-f0': {
    N() {
      const salto = pick([2, 5, 10]),
        ini = rnd(1, 9) * salto
      const serie = [0, 1, 2, 3].map((i) => ini + i * salto),
        sig = ini + 4 * salto
      return {
        tipo: 'serie',
        serie: serie.concat(['?']),
        correcta: sig,
        ops: opciones(sig, [sig + 1, sig - 1, sig + salto]),
        pregunta: '¿Qué número sigue?',
        pista: '¿Cuánto salta de un número al otro? Sigue saltando igual.',
        hablar: '¿Qué número sigue?',
      }
    },
    P() {
      const salto = pick([3, 4, 25, 50]),
        ini = salto >= 25 ? rnd(1, 8) * 25 : rnd(10, 40)
      const serie = [0, 1, 2, 3, 4].map((i) => ini + i * salto),
        hueco = rnd(1, 3),
        falta = serie[hueco]
      return {
        tipo: 'serie',
        serie: serie.map((v, i) => (i === hueco ? '?' : v)),
        correcta: falta,
        ops: opciones(falta, [falta + 1, falta - 1, falta + salto]),
        pregunta: '¿Qué número falta?',
        pista: 'Mira los dos números de al lado: el que falta está justo al medio.',
        hablar: '¿Qué número falta?',
      }
    },
    L() {
      if (Math.random() < 0.5) {
        const ini = rnd(2, 5),
          serie = [0, 1, 2, 3].map((i) => ini * 2 ** i),
          sig = ini * 16
        return {
          tipo: 'serie',
          serie: serie.concat(['?']),
          correcta: sig,
          ops: opciones(sig, [serie[3] + (serie[3] - serie[2]), sig + 2, sig - 2]),
          pregunta: '¿Qué número sigue? Ojo con la regla.',
          pista: 'No suma siempre lo mismo: cada número es el doble del anterior.',
          hablar: '¿Qué número sigue?',
        }
      }
      const salto = pick([3, 4, 6, 7]),
        ini = rnd(60, 99)
      const serie = [0, 1, 2, 3].map((i) => ini - i * salto),
        sig = ini - 4 * salto
      return {
        tipo: 'serie',
        serie: serie.concat(['?']),
        correcta: sig,
        ops: opciones(sig, [sig + 1, sig - 1, ini + salto]),
        pregunta: '¿Qué número sigue?',
        pista: 'La serie baja. ¿De cuánto en cuánto?',
        hablar: '¿Qué número sigue?',
      }
    },
  },
  'mat-3-e-f1': {
    N() {
      const g = grafico()
      const c = pick(g.datos)
      return {
        pregunta: `¿Cuántos eligieron ${c[0]}?`,
        visual: g.svg,
        correcta: c[1],
        ops: opciones(c[1], [c[1] + 1, c[1] - 1, c[1] + 2]),
        pista: 'Sube con el dedo hasta la punta de la barra y mira el número de al lado.',
        hablar: `¿Cuántos eligieron ${c[0]}?`,
      }
    },
    P() {
      const g = grafico(),
        ord = g.datos.slice().sort((a, b) => b[1] - a[1])
      if (Math.random() < 0.5)
        return {
          pregunta: '¿Cuál fue la fruta preferida del curso?',
          visual: g.svg,
          correcta: ord[0][0],
          ops: mezclar(g.datos.map((d) => d[0])),
          pista: 'La preferida es la que tiene la barra más alta.',
          hablar: '¿Cuál fue la fruta preferida?',
        }
      const [a, b] = [ord[0], ord[ord.length - 1]]
      return {
        pregunta: `¿Cuántos más eligieron ${a[0]} que ${b[0]}?`,
        visual: g.svg,
        correcta: a[1] - b[1],
        ops: opciones(a[1] - b[1], [a[1] + b[1], a[1], a[1] - b[1] + 1]),
        pista: 'Lee las dos barras y resta la más baja de la más alta.',
        hablar: `¿Cuántos más eligieron ${a[0]} que ${b[0]}?`,
      }
    },
    L() {
      const g = grafico(),
        t = g.datos.reduce((s, d) => s + d[1], 0)
      if (Math.random() < 0.5)
        return {
          pregunta: '¿Cuántos estudiantes votaron en total?',
          visual: g.svg,
          correcta: t,
          ops: opciones(t, [t + 2, t - 2, t + 10]),
          pista: 'Lee cada barra y súmalas todas. Anota en tu cabeza de a una.',
          hablar: '¿Cuántos votaron en total?',
        }
      const [a, b] = mezclar(g.datos).slice(0, 2)
      return {
        pregunta: `¿Cuántos eligieron ${a[0]} o ${b[0]}, juntando los dos?`,
        visual: g.svg,
        correcta: a[1] + b[1],
        ops: opciones(a[1] + b[1], [Math.abs(a[1] - b[1]), a[1] + b[1] + 1, a[1] + b[1] - 2]),
        pista: '«Juntando» quiere decir sumar las dos barras.',
        hablar: `¿Cuántos eligieron ${a[0]} o ${b[0]} juntos?`,
      }
    },
  },
  'cyl-3-go-f0': {
    N() {
      const c = pick([
        [
          'mi perro se llama toby',
          'Mi perro se llama Toby.',
          ['mi perro se llama Toby.', 'Mi perro se llama toby'],
        ],
        [
          'vivo en cochabamba',
          'Vivo en Cochabamba.',
          ['vivo en Cochabamba.', 'Vivo en cochabamba.'],
        ],
        [
          'el lunes vamos a la feria',
          'El lunes vamos a la feria.',
          ['el lunes vamos a la feria.', 'El lunes vamos a la feria'],
        ],
        [
          'ana y luis juegan fútbol',
          'Ana y Luis juegan fútbol.',
          ['Ana y luis juegan fútbol.', 'ana y Luis juegan fútbol'],
        ],
        [
          'mi mamá se llama rosa',
          'Mi mamá se llama Rosa.',
          ['mi mamá se llama Rosa.', 'Mi mamá se llama rosa.'],
        ],
        [
          'el lago titicaca es grande',
          'El lago Titicaca es grande.',
          ['el lago Titicaca es grande.', 'El lago titicaca es grande.'],
        ],
        [
          'mañana viajamos a oruro',
          'Mañana viajamos a Oruro.',
          ['mañana viajamos a Oruro.', 'Mañana viajamos a Oruro'],
        ],
      ])
      return {
        pregunta: '¿Cuál está bien escrita?',
        contexto: `«${c[0]}»`,
        correcta: c[1],
        ops: mezclar([c[1], ...c[2]]),
        largas: true,
        pista: 'Mayúscula al empezar y en los nombres de personas y lugares. Punto al terminar.',
        hablar: '¿Cuál está bien escrita?',
      }
    },
    P() {
      const c = pick([
        ['Fui a la feria ___ compré papas.', 'y', ['pero', 'porque']],
        ['Quería salir a jugar, ___ estaba lloviendo.', 'pero', ['y', 'porque']],
        ['Me puse la chompa ___ hacía frío.', 'porque', ['pero', 'y']],
        ['Primero me lavo las manos ___ después como.', 'y', ['porque', 'pero']],
        ['Estudié mucho, ___ saqué buena nota.', 'por eso', ['pero', 'aunque']],
        ['Tenía hambre, ___ comí una manzana.', 'por eso', ['pero', 'aunque']],
        ['Llegué tarde ___ perdí el micro.', 'porque', ['pero', 'y']],
        ['Me gusta el queso, ___ no me gusta la leche.', 'pero', ['porque', 'por eso']],
      ])
      return {
        pregunta: 'Elige la palabra que une las ideas',
        contexto: c[0],
        correcta: c[1],
        ops: mezclar([c[1], ...c[2]]),
        pista: '«y» suma ideas, «pero» dice algo contrario, «porque» da la razón.',
        hablar: c[0].replace('___', 'mmm'),
      }
    },
    L() {
      const c = pick([
        [
          'En la feria compramos papas, choclo, habas y queso.',
          [
            'En la feria compramos papas choclo habas y queso.',
            'En la feria compramos, papas choclo habas, y queso.',
          ],
        ],
        [
          'Mi abuela, que vive en Sucre, hace pan.',
          ['Mi abuela que vive en Sucre hace pan.', 'Mi abuela, que vive en Sucre hace, pan.'],
        ],
        [
          'Para la huerta necesitamos tierra, agua, semillas y sol.',
          [
            'Para la huerta necesitamos, tierra agua semillas y sol.',
            'Para la huerta necesitamos tierra agua, semillas, y sol.',
          ],
        ],
        [
          'No fui a la escuela porque estaba enfermo.',
          ['No fui a la escuela pero estaba enfermo.', 'No fui a la escuela y estaba enfermo.'],
        ],
        [
          'Mi hermano tiene un perro, un gato y dos gallinas.',
          [
            'Mi hermano tiene un perro un gato y dos gallinas.',
            'Mi hermano tiene, un perro, un gato, y dos gallinas.',
          ],
        ],
        [
          'Llovió toda la noche, por eso el río creció.',
          [
            'Llovió toda la noche, pero el río creció.',
            'Llovió toda la noche, aunque el río creció.',
          ],
        ],
        [
          'En mi mochila llevo cuadernos, lápices, una regla y la merienda.',
          [
            'En mi mochila llevo cuadernos lápices una regla y la merienda.',
            'En mi mochila llevo, cuadernos, lápices, una regla, y la merienda.',
          ],
        ],
      ])
      return {
        pregunta: '¿Cuál está mejor escrita?',
        correcta: c[0],
        ops: mezclar([c[0], ...c[1]]),
        largas: true,
        pista: 'En una lista, va coma entre las cosas y antes de la última va «y» sin coma.',
        hablar: '¿Cuál está mejor escrita?',
      }
    },
  },
  'reto-3': {
    L() {
      const a = rnd(2, 9),
        b = rnd(2, 9),
        p = a * b,
        k = rnd(0, 2)
      if (k === 0)
        return {
          tipo: 'carrera',
          pregunta: `${a} × ${b}`,
          correcta: p,
          ops: opciones(p, [p + a, p - a, a + b, p + 1]),
          pista: `${a} × ${b} = ${p}.`,
        }
      if (k === 1)
        return {
          tipo: 'carrera',
          pregunta: `${p} ÷ ${a}`,
          correcta: b,
          ops: opciones(b, [b + 1, b - 1, a, b + 2]),
          pista: `${p} ÷ ${a} = ${b}, porque ${a} × ${b} = ${p}.`,
        }
      return {
        tipo: 'carrera',
        pregunta: `${a} × ? = ${p}`,
        correcta: b,
        ops: opciones(b, [b + 1, b - 1, a, p - a]),
        pista: `${a} × ${b} = ${p}.`,
      }
    },
  },
  'mat-3-n-f1': {
    N() {
      const d = rnd(3, 8),
        n = rnd(1, d - 1)
      return {
        pregunta: '¿Qué parte de la tira está pintada?',
        visual: tira(d, n),
        correcta: `${n}/${d}`,
        ops: opciones(`${n}/${d}`, [
          `${d - n}/${d}`,
          `${d}/${n}`,
          `${n}/${d + 1}`,
          `${n + 1}/${d}`,
        ]),
        pista: 'Abajo va en cuántas partes iguales está cortada. Arriba, cuántas están pintadas.',
        hablar: '¿Qué parte de la tira está pintada?',
      }
    },
    P() {
      const d = rnd(4, 9),
        a = rnd(1, d - 2),
        b = rnd(1, d - a - 1)
      if (Math.random() < 0.6)
        return {
          pregunta: `${frac(a, d)} + ${frac(b, d)} = ?`,
          visual: tira(d, a, b),
          correcta: `${a + b}/${d}`,
          ops: opciones(`${a + b}/${d}`, [
            `${a + b}/${d * 2}`,
            `${a * b}/${d}`,
            `${a + b + 1}/${d}`,
            `${b}/${d}`,
          ]),
          pista: 'Las partes son del mismo tamaño: suma solo los de arriba. El de abajo no cambia.',
          hablar: `${a} de ${d} más ${b} de ${d}`,
        }
      const t = a + b
      return {
        pregunta: `${frac(t, d)} − ${frac(b, d)} = ?`,
        visual: tira(d, a, 0, b),
        correcta: `${a}/${d}`,
        ops: opciones(`${a}/${d}`, [
          `${a}/${d - b}`,
          `${t + b}/${d}`,
          `${a + 1}/${d}`,
          `${b}/${d}`,
        ]),
        pista: 'Resta solo los de arriba. Las partes siguen siendo del mismo tamaño.',
        hablar: `${t} de ${d} menos ${b} de ${d}`,
      }
    },
    L() {
      const d = pick([6, 8, 10, 12]),
        a = rnd(1, Math.floor(d / 2) - 1),
        b = rnd(1, Math.floor(d / 2) - 1),
        q = d - a - b
      if (Math.random() < 0.5)
        return {
          pregunta: `La torta tiene ${d} partes iguales. Ana comió ${a} y Luis ${b}. ¿Qué parte de la torta comieron entre los dos?`,
          torta: {
            partes: d,
            comieron: [
              ['Ana', a],
              ['Luis', b],
            ],
            pregunta: 'comieron',
          },
          correcta: `${a + b}/${d}`,
          ops: opciones(`${a + b}/${d}`, [
            `${q}/${d}`,
            `${a + b}/${d * 2}`,
            `${a}/${d}`,
            `${a + b + 1}/${d}`,
          ]),
          pista: 'Suma lo que comió cada uno. Las partes son del mismo tamaño.',
          hablar: `La torta tiene ${d} partes iguales. Ana comió ${a} y Luis ${b}. ¿Qué parte comieron entre los dos?`,
        }
      return {
        pregunta: `La torta tiene ${d} partes iguales. Ana comió ${a} y Luis ${b}. ¿Qué parte de la torta queda?`,
        torta: {
          partes: d,
          comieron: [
            ['Ana', a],
            ['Luis', b],
          ],
          pregunta: 'queda',
        },
        correcta: `${q}/${d}`,
        ops: opciones(`${q}/${d}`, [
          `${a + b}/${d}`,
          `${q}/${d * 2}`,
          `${q + 1}/${d}`,
          `${d - a}/${d}`,
        ]),
        pista: `Toda la torta es ${d}/${d}. Resta lo que comieron los dos.`,
        hablar: `La torta tiene ${d} partes iguales. Ana comió ${a} y Luis ${b}. ¿Qué parte queda?`,
      }
    },
  },
}

// Lectura: textos escritos a mano (no se generan), con preguntas de dónde, quiénes y qué.
const LECTURAS = {
  N: [
    {
      t: 'Lupe tiene un perro. Se llama Pirata. Pirata duerme en el patio.',
      q: [
        ['¿Quién tiene un perro?', 'Lupe', ['Pirata', 'La mamá']],
        ['¿Cómo se llama el perro?', 'Pirata', ['Lupe', 'Patio']],
        ['¿Dónde duerme Pirata?', 'En el patio', ['En la cama', 'En la escuela']],
      ],
    },
    {
      t: 'Tito va a la feria con su abuela. Compran papas y choclo.',
      q: [
        ['¿Con quién va Tito?', 'Con su abuela', ['Con su perro', 'Solo']],
        ['¿A dónde van?', 'A la feria', ['Al río', 'A la escuela']],
        ['¿Qué compran?', 'Papas y choclo', ['Pan y leche', 'Dulces']],
      ],
    },
  ],
  P: [
    {
      t: 'El sábado, Marcos y su hermana Ana fueron al lago Titicaca. Subieron a un bote de totora. Vieron patos y peces pequeños. Ana tuvo un poco de miedo, pero Marcos le tomó la mano.',
      q: [
        [
          '¿Quiénes fueron al lago?',
          'Marcos y su hermana Ana',
          ['Marcos y su papá', 'Ana y su abuela'],
        ],
        ['¿En qué subieron?', 'En un bote de totora', ['En un micro', 'En una bicicleta']],
        ['¿Qué vieron?', 'Patos y peces pequeños', ['Vacas', 'Llamas y ovejas']],
      ],
    },
    {
      t: 'En la escuela de Wara hicieron una huerta. Cada curso sembró algo distinto. Los de segundo sembraron lechuga y cebolla. Wara riega las plantas todos los martes.',
      q: [
        ['¿Dónde hicieron la huerta?', 'En la escuela', ['En la casa de Wara', 'En el mercado']],
        ['¿Qué sembraron los de segundo?', 'Lechuga y cebolla', ['Papa y haba', 'Flores']],
        ['¿Cuándo riega Wara las plantas?', 'Todos los martes', ['Todos los días', 'Los domingos']],
      ],
    },
  ],
  L: [
    {
      t: 'Rosa salió de su casa sin chamarra. A media mañana empezó a soplar un viento muy frío en El Alto. Rosa se frotaba las manos y temblaba. Su amigo Iván se sacó la chompa y se la prestó.',
      q: [
        ['¿Dónde pasa la historia?', 'En El Alto', ['En el lago', 'En Santa Cruz']],
        [
          '¿Por qué temblaba Rosa?',
          'Porque hacía frío y no llevó chamarra',
          ['Porque tenía miedo', 'Porque estaba cansada'],
        ],
        ['¿Cómo es Iván?', 'Es un buen amigo', ['Es egoísta', 'Es travieso']],
      ],
    },
    {
      t: 'Diego guardó monedas en su alcancía durante tres meses. Quería comprar una pelota. Cuando por fin la compró, invitó a sus primos a la cancha del barrio.',
      q: [
        ['¿Qué quería comprar Diego?', 'Una pelota', ['Una alcancía', 'Un helado']],
        ['¿Cuánto tiempo ahorró?', 'Tres meses', ['Tres días', 'Un año']],
        [
          '¿Por qué invitó a sus primos?',
          'Para jugar con la pelota nueva',
          ['Porque llovía', 'Para hacer la tarea'],
        ],
      ],
    },
  ],
}
const PISTA_LECTURA = {
  N: 'Lee otra vez la oración donde está la palabra de la pregunta.',
  P: 'Busca en el texto: ¿quiénes?, ¿dónde?, ¿qué? La respuesta está escrita.',
  L: 'Aquí la respuesta no está escrita igual. Piensa qué pasó antes y qué pasó después.',
}

// ---------- dibujos para los juegos de 3.° ----------
function poligono(n) {
  const en3d = poligono3d(n)
  if (en3d) return en3d
  const r = 70,
    cx = 90,
    cy = 85,
    pts = []
  for (let i = 0; i < n; i++) {
    const a = -Math.PI / 2 + (i * 2 * Math.PI) / n
    pts.push(`${(cx + r * Math.cos(a)).toFixed(1)},${(cy + r * Math.sin(a)).toFixed(1)}`)
  }
  const v = pts
    .map((p) => p.split(','))
    .map(([x, y]) => `<circle cx="${x}" cy="${y}" r="5" fill="var(--fam)"/>`)
    .join('')
  return `<svg class="figura" viewBox="0 0 180 170" role="img" aria-label="Figura"><polygon points="${pts.join(' ')}" fill="var(--sun-soft)" stroke="var(--fam-deep)" stroke-width="4" stroke-linejoin="round"/>${v}</svg>`
}
const em = (e) => `<span class="img-emoji">${e}</span>`
// La uña y el grano de arroz no tienen emoji claro: van dibujados.
const UNA = `<svg viewBox="0 0 80 80" aria-hidden="true"><path d="M24 78 V30 a16 16 0 0 1 32 0 V78 Z" fill="#f2c4a0" stroke="#9a6b4b" stroke-width="3"/><rect x="29" y="16" width="22" height="24" rx="10" fill="#fde7ea" stroke="#c9737f" stroke-width="3"/><path d="M27 52 h26 M27 62 h26" stroke="#c99777" stroke-width="2" fill="none"/><path d="M29 9 h22" stroke="#d63384" stroke-width="3"/><path d="M29 5 v8 M51 5 v8" stroke="#d63384" stroke-width="3"/></svg>`
const ARROZ = `<svg viewBox="0 0 80 80" aria-hidden="true"><ellipse cx="40" cy="42" rx="7" ry="15" transform="rotate(30 40 42)" fill="#fffaf0" stroke="#a89f86" stroke-width="3"/><ellipse cx="37" cy="38" rx="2" ry="7" transform="rotate(30 37 38)" fill="#ffffff"/></svg>`
// La cuarta es la medida de la mano bien abierta, de la punta del pulgar a la
// del meñique (unos 20 cm): el dibujo marca esa distancia, no la mano sola.
const CUARTA = `<svg viewBox="0 0 80 80" aria-hidden="true"><g fill="#f2c4a0" stroke="#9a6b4b" stroke-width="2.5" stroke-linejoin="round"><rect x="5" y="44" width="11" height="26" rx="5.5" transform="rotate(-62 10 57)"/><rect x="66" y="40" width="9" height="22" rx="4.5" transform="rotate(48 70 51)"/><rect x="50" y="20" width="10" height="32" rx="5" transform="rotate(18 55 36)"/><rect x="36" y="14" width="10" height="36" rx="5"/><rect x="22" y="18" width="10" height="34" rx="5" transform="rotate(-16 27 35)"/><path d="M20 48 Q20 40 30 40 L56 40 Q64 42 62 54 L58 70 Q56 77 47 77 L32 77 Q22 76 21 66 Z"/></g><path d="M3 12 L77 12" stroke="#d63384" stroke-width="3" stroke-linecap="round"/><path d="M3 7 v10 M77 7 v10" stroke="#d63384" stroke-width="3" stroke-linecap="round"/><path d="M3 17 V52 M77 17 V44" stroke="#d63384" stroke-width="1.5" stroke-dasharray="3 3"/></svg>`
const IMAGEN_COSA = {
  'Una puerta hasta la manija': em('🚪'),
  'Un lápiz': em('✏️'),
  'Una casa': em('🏠'),
  'Una uña': UNA,
  'El ancho de una uña': UNA,
  'Una cuarta': CUARTA,
  'Una cuarta (mano abierta)': CUARTA,
  'Un cuaderno': em('📓'),
  'Un brazo': em('💪'),
  'Una puerta': em('🚪'),
  'Un grano de arroz': ARROZ,
  'Una cancha': em('🏟️'),
}

/**
 * Cada objeto con su dibujo (dueño, 15-11-2026: «el dibujo no parece un
 * clavo»). Antes los cuatro eran la misma barra con punta. El dibujo va de x0
 * a x1 (lo que mide) entre y 18 y 42.
 */
function objetoEnRegla(obj, x0, x1) {
  const L = x1 - x0,
    f = (v) => v.toFixed(1)
  if (obj === 'clavo') {
    const punta = Math.min(14, L * 0.18)
    return (
      `<rect x="${f(x0)}" y="14" width="8" height="32" rx="2" fill="#8c96a3" stroke="#4b5563" stroke-width="1.5"/>` +
      `<rect x="${f(x0 + 8)}" y="25.5" width="${f(L - 8 - punta)}" height="9" fill="#b3bcc7" stroke="#4b5563" stroke-width="1.5"/>` +
      `<line x1="${f(x0 + 8)}" y1="29" x2="${f(x1 - punta)}" y2="29" stroke="#e5e9ee" stroke-width="1.5"/>` +
      `<polygon points="${f(x1 - punta)},25.5 ${f(x1)},30 ${f(x1 - punta)},34.5" fill="#8c96a3" stroke="#4b5563" stroke-width="1.5" stroke-linejoin="round"/>`
    )
  }
  if (obj === 'crayón') {
    const punta = Math.min(16, L * 0.2)
    let s =
      `<rect x="${f(x0)}" y="21" width="${f(L - punta)}" height="18" rx="3" fill="#e0533d" stroke="#8a2414" stroke-width="1.5"/>` +
      `<rect x="${f(x0 + (L - punta) * 0.22)}" y="21" width="${f((L - punta) * 0.56)}" height="18" fill="#f6e7c8" stroke="#8a2414" stroke-width="1.5"/>`
    for (const k of [0.32, 0.5, 0.68])
      s += `<line x1="${f(x0 + (L - punta) * k)}" y1="21" x2="${f(x0 + (L - punta) * k)}" y2="39" stroke="#8a2414" stroke-width="1"/>`
    return (
      s +
      `<polygon points="${f(x1 - punta)},22 ${f(x1)},30 ${f(x1 - punta)},38" fill="#e0533d" stroke="#8a2414" stroke-width="1.5" stroke-linejoin="round"/>`
    )
  }
  if (obj === 'listón') {
    const y = 30,
      a = 5
    let d = `M${f(x0)},${y - 7}`
    const n = Math.max(2, Math.round(L / 30))
    for (let k = 1; k <= n; k++)
      d += ` Q${f(x0 + (L * (k - 0.5)) / n)},${y - 7 + (k % 2 ? -a : a)} ${f(x0 + (L * k) / n)},${y - 7}`
    d += ` L${f(x1 - 6)},${y} L${f(x1)},${y + 7}`
    for (let k = n; k >= 1; k--)
      d += ` Q${f(x0 + (L * (k - 0.5)) / n)},${y + 7 + (k % 2 ? -a : a)} ${f(x0 + (L * (k - 1)) / n)},${y + 7}`
    d += ` L${f(x0 + 6)},${y} Z`
    return `<path d="${d}" fill="#d63384" stroke="#86124d" stroke-width="1.5" stroke-linejoin="round"/>`
  }
  // Lápiz: borrador, cuerpo amarillo, madera y la mina.
  const goma = Math.min(12, L * 0.14),
    madera = Math.min(16, L * 0.2)
  return (
    `<rect x="${f(x0)}" y="21" width="${f(goma)}" height="18" rx="3" fill="#f29bb0" stroke="#8a3a4f" stroke-width="1.5"/>` +
    `<rect x="${f(x0 + goma)}" y="21" width="4" height="18" fill="#c9ccd1" stroke="#6b7280" stroke-width="1"/>` +
    `<rect x="${f(x0 + goma + 4)}" y="21" width="${f(L - goma - 4 - madera)}" height="18" fill="#f5c518" stroke="#8a6d00" stroke-width="1.5"/>` +
    `<line x1="${f(x0 + goma + 4)}" y1="30" x2="${f(x1 - madera)}" y2="30" stroke="#d9a900" stroke-width="2"/>` +
    `<polygon points="${f(x1 - madera)},21 ${f(x1)},30 ${f(x1 - madera)},39" fill="#e8c48a" stroke="#8a6d00" stroke-width="1.5" stroke-linejoin="round"/>` +
    `<polygon points="${f(x1 - madera * 0.35)},26.9 ${f(x1)},30 ${f(x1 - madera * 0.35)},33.1" fill="#3f3f46"/>`
  )
}
function regla(a, b, obj = 'lápiz') {
  const max = 15,
    w = 340,
    x0 = 14,
    xs = (v) => x0 + (v / max) * (w - 2 * x0)
  let s = `<rect x="4" y="54" width="${w - 8}" height="44" rx="6" fill="#f3d27a" stroke="#a4801f"/>`
  for (let v = 0; v <= max; v++) {
    s += `<line x1="${xs(v).toFixed(1)}" y1="54" x2="${xs(v).toFixed(1)}" y2="${v % 5 === 0 ? 72 : 66}" stroke="#5b4510" stroke-width="1.5"/>`
    s += `<text x="${xs(v).toFixed(1)}" y="90" text-anchor="middle" font-size="12" fill="#3f2f08" font-weight="700">${v}</text>`
  }
  s += objetoEnRegla(obj, xs(a), xs(b))
  s += `<line x1="${xs(a).toFixed(1)}" y1="42" x2="${xs(a).toFixed(1)}" y2="54" stroke="var(--fam)" stroke-dasharray="3 3"/><line x1="${xs(b).toFixed(1)}" y1="42" x2="${xs(b).toFixed(1)}" y2="54" stroke="var(--fam)" stroke-dasharray="3 3"/>`
  return `<svg class="recta" viewBox="0 0 ${w} 104" role="img" aria-label="Un ${obj} sobre una regla en centímetros">${s}</svg>`
}
function grafico() {
  const frutas = etiquetas(FRUTAS, 4, { minus: true })
  const datos = frutas.map((f) => [f, rnd(2, 12)])
  while (new Set(datos.map((d) => d[1])).size < datos.length)
    datos.forEach((d) => (d[1] = rnd(2, 12)))
  const w = 340,
    h = 220,
    x0 = 34,
    y0 = 180,
    top = 20,
    ys = (v) => y0 - (v / 12) * (y0 - top),
    bw = (w - x0 - 10) / 4
  let s = ''
  for (let v = 0; v <= 12; v += 2)
    s += `<line x1="${x0}" y1="${ys(v).toFixed(1)}" x2="${w - 6}" y2="${ys(v).toFixed(1)}" stroke="var(--line)"/><text x="${x0 - 6}" y="${(ys(v) + 4).toFixed(1)}" text-anchor="end" font-size="12" fill="var(--muted)">${v}</text>`
  datos.forEach(([f, v], i) => {
    const x = x0 + i * bw + 10
    s += `<rect x="${x.toFixed(1)}" y="${ys(v).toFixed(1)}" width="${(bw - 20).toFixed(1)}" height="${(y0 - ys(v)).toFixed(1)}" rx="6" fill="${['var(--fam)', 'var(--sun)', '#5b9bd5', '#e0892b'][i]}"/>`
    s += `<text x="${(x + (bw - 20) / 2).toFixed(1)}" y="${y0 + 22}" text-anchor="middle" font-size="20">${f.split(' ')[0]}</text>`
  })
  return {
    datos,
    svg: `<div class="eti-graf">Fruta preferida del curso (votos)</div><svg class="recta" viewBox="0 0 ${w} ${h}" role="img" aria-label="Gráfico de barras de frutas preferidas">${s}</svg>`,
  }
}

// Lecturas de 3.°: idea principal y detalles. Escritas a mano, no generadas.
const LECTURAS_3 = {
  N: [
    {
      t: 'La llama es un animal de los Andes. Tiene el cuello largo y la lana suave. Las familias usan su lana para tejer chompas y aguayos. La llama también ayuda a cargar cosas en el campo.',
      q: [
        [
          '¿De qué trata principalmente el texto?',
          'De la llama y cómo ayuda a las familias',
          ['De cómo se teje un aguayo', 'De los Andes'],
        ],
        ['¿Cómo es el cuello de la llama?', 'Largo', ['Corto', 'Gordo']],
        [
          '¿Para qué usan su lana?',
          'Para tejer chompas y aguayos',
          ['Para hacer pan', 'Para cargar cosas'],
        ],
      ],
    },
    {
      t: 'El domingo hubo feria en la plaza. Doña Juana vendía quesos y Don Pedro vendía frutas. Había mucha gente y música. Al final del día, todos se fueron contentos a sus casas.',
      q: [
        [
          '¿De qué trata principalmente el texto?',
          'De un domingo de feria en la plaza',
          ['De Doña Juana', 'De la música'],
        ],
        ['¿Qué vendía Don Pedro?', 'Frutas', ['Quesos', 'Pan']],
        ['¿Cómo se fue la gente?', 'Contenta', ['Triste', 'Cansada y enojada']],
      ],
    },
  ],
  P: [
    {
      t: 'El agua es muy importante para la vida. Las plantas la necesitan para crecer, los animales para beber y las personas para cocinar y lavarse. Por eso debemos cuidarla: cerrar bien el grifo, no botar basura a los ríos y reutilizar el agua cuando se pueda.',
      q: [
        [
          '¿Cuál es la idea principal?',
          'El agua es importante y debemos cuidarla',
          ['Los animales beben agua', 'Hay que cerrar el grifo'],
        ],
        ['¿Para qué necesitan agua las plantas?', 'Para crecer', ['Para lavarse', 'Para cocinar']],
        [
          '¿Cuál es una forma de cuidar el agua?',
          'No botar basura a los ríos',
          ['Dejar el grifo abierto', 'Regar la calle'],
        ],
      ],
    },
    {
      t: 'En Oruro se celebra un carnaval muy famoso. Miles de bailarines recorren las calles con trajes de colores. La diablada y la morenada son danzas que no pueden faltar. Por su belleza, el carnaval fue reconocido como patrimonio de la humanidad.',
      q: [
        [
          '¿De qué trata principalmente el texto?',
          'Del carnaval de Oruro',
          ['De los trajes de colores', 'De la morenada'],
        ],
        [
          '¿Qué danzas no pueden faltar?',
          'La diablada y la morenada',
          ['El tinku y la cueca', 'El caporal y el huayño'],
        ],
        ['¿Por qué fue reconocido?', 'Por su belleza', ['Porque es corto', 'Porque es nuevo']],
      ],
    },
  ],
  L: [
    {
      t: 'Hace muchos años, los pueblos andinos guardaban la papa de una forma especial: la dejaban congelar en las noches frías y la secaban al sol de día. Así nacía el chuño, que podía durar meses sin malograrse. Gracias a este saber, las familias tenían comida incluso en los tiempos en que no había cosecha.',
      q: [
        [
          '¿Cuál es la idea principal?',
          'El chuño permitió guardar comida para mucho tiempo',
          ['La papa se congela en la noche', 'Las noches andinas son frías'],
        ],
        ['¿Qué pasaba de día con la papa?', 'Se secaba al sol', ['Se cocinaba', 'Se congelaba']],
        [
          '¿Por qué era importante el chuño?',
          'Porque daba comida cuando no había cosecha',
          ['Porque es más rico que la papa', 'Porque se hace rápido'],
        ],
      ],
    },
    {
      t: 'Los cóndores viven en las montañas altas y pueden volar durante horas casi sin mover las alas. Aprovechan el aire caliente que sube desde el suelo para elevarse. Hoy quedan pocos cóndores, porque pierden su hogar y a veces son cazados. Cuidarlos es tarea de todos.',
      q: [
        [
          '¿Cuál es la idea principal?',
          'El cóndor es un ave especial que hay que cuidar',
          ['El aire caliente sube', 'Las montañas son altas'],
        ],
        [
          '¿Cómo hacen para volar tanto tiempo?',
          'Aprovechan el aire caliente que sube',
          ['Mueven mucho las alas', 'Descansan en los árboles'],
        ],
        [
          '¿Por qué quedan pocos cóndores?',
          'Porque pierden su hogar y los cazan',
          ['Porque no saben volar', 'Porque comen poco'],
        ],
      ],
    },
  ],
}
// Relatos para escuchar: el celular los lee en voz alta; el texto queda escondido como ayuda.
const RELATOS_3 = {
  N: [
    {
      t: 'Tomás quería un perrito. Todos los días le daba de comer al perro del vecino y lo sacaba a pasear. Un día el vecino le dijo: como lo cuidas tan bien, te regalo uno de sus cachorros. Tomás saltó de alegría.',
      q: [
        [
          '¿De qué se trató el relato?',
          'De cómo Tomás consiguió un perrito',
          ['De un vecino enojado', 'De un paseo por el parque'],
        ],
        [
          '¿Qué hacía Tomás cada día?',
          'Le daba de comer al perro del vecino',
          ['Jugaba fútbol', 'Iba a la feria'],
        ],
        ['¿Cómo se sintió Tomás al final?', 'Muy alegre', ['Triste', 'Asustado']],
      ],
    },
    {
      t: 'Lucía llevó su gatita Mishi a la escuela en el día de las mascotas. Mishi se asustó con tanto ruido y se escondió debajo de una mesa. Lucía le habló despacito, le mostró su juguete favorito y Mishi salió ronroneando. Todos aplaudieron.',
      q: [
        [
          '¿De qué se trató el relato?',
          'De cómo Lucía calmó a su gatita asustada',
          ['De una mesa rota', 'De un concurso de canto'],
        ],
        [
          '¿Dónde se escondió Mishi?',
          'Debajo de una mesa',
          ['En una mochila', 'Arriba de un árbol'],
        ],
        [
          '¿Qué hizo Lucía para que saliera?',
          'Le habló despacito y le mostró su juguete',
          ['La llamó a gritos', 'Se fue a su casa'],
        ],
      ],
    },
  ],
  P: [
    {
      t: 'En la escuela organizaron una campaña de reciclaje. Cada curso juntó botellas y papel durante un mes. Con lo que vendieron, compraron libros para la biblioteca. La directora felicitó a todos y dijo que cuidar el planeta también ayuda a aprender.',
      q: [
        [
          '¿Cuál es la idea central?',
          'Reciclando, la escuela consiguió libros y cuidó el planeta',
          ['La directora es amable', 'Las botellas son de plástico'],
        ],
        ['¿Cuánto tiempo juntaron botellas y papel?', 'Un mes', ['Un día', 'Un año']],
        ['¿Qué compraron?', 'Libros para la biblioteca', ['Pelotas', 'Uniformes']],
      ],
    },
    {
      t: 'En Sucre, el curso de Mateo quería visitar el parque cretácico, pero no tenían dinero para el transporte. Decidieron vender empanadas en la hora de recreo durante dos semanas. Al final juntaron lo suficiente y vieron las huellas de dinosaurios. Mateo dijo que el viaje fue mejor porque lo lograron juntos.',
      q: [
        [
          '¿Cuál es la idea central?',
          'El curso trabajó junto para pagar su visita al parque',
          ['Las empanadas son ricas', 'Los dinosaurios eran grandes'],
        ],
        ['¿Qué vendieron?', 'Empanadas', ['Helados', 'Libros']],
        ['¿Qué vieron en el parque?', 'Huellas de dinosaurios', ['Leones', 'Un río grande']],
      ],
    },
  ],
  L: [
    {
      t: 'Wayra vivía en un pueblo donde faltaba el agua. Un día observó que en las noches de neblina las hojas amanecían mojadas. Con su abuelo colgaron redes finas en el cerro, y cada mañana recogían gotas en baldes. Pronto, todo el pueblo hizo lo mismo y las huertas volvieron a florecer.',
      q: [
        [
          '¿Cuál es la idea central?',
          'Wayra encontró una forma de juntar agua de la neblina',
          ['El abuelo tenía redes', 'Las hojas se mojan en la noche'],
        ],
        [
          '¿Qué observó Wayra?',
          'Que las hojas amanecían mojadas en noches de neblina',
          ['Que llovía mucho', 'Que el río estaba lleno'],
        ],
        [
          '¿Qué pasó al final con el pueblo?',
          'Todos copiaron la idea y las huertas florecieron',
          ['Se fueron a otro lugar', 'Compraron agua en la ciudad'],
        ],
      ],
    },
    {
      t: 'Don Felipe, un tejedor de Tarabuco, notó que los jóvenes del pueblo ya no querían aprender a tejer. En lugar de enojarse, invitó a los chicos a diseñar sus propios dibujos para el aguayo: celulares, bicicletas y fútbol junto a los antiguos símbolos. Al poco tiempo, su taller estaba lleno de aprendices.',
      q: [
        [
          '¿Cuál es la idea central?',
          'Don Felipe logró que los jóvenes quisieran tejer mezclando lo nuevo con lo antiguo',
          ['Los jóvenes usan celulares', 'Tarabuco es un pueblo'],
        ],
        [
          '¿Cuál era el problema al inicio?',
          'Los jóvenes no querían aprender a tejer',
          ['No había lana', 'El taller se quemó'],
        ],
        [
          '¿Cómo se resolvió?',
          'Los dejó diseñar sus propios dibujos',
          ['Les pagó dinero', 'Cerró el taller'],
        ],
      ],
    },
  ],
}
export const LECTURAS_POR = {
  ...LECTURAS_MAS,
  'cyl-2-cl-f0': { banco: LECTURAS, pistas: PISTA_LECTURA },
  'cyl-3-cl-f0': {
    banco: LECTURAS_3,
    pistas: {
      N: 'La idea principal es de qué habla TODO el texto, no una sola oración.',
      P: 'Pregúntate: si tuviera que contarlo en una frase, ¿qué diría?',
      L: 'Busca la razón: palabras como «por eso», «gracias a» o «porque» ayudan.',
    },
  },
  'cyl-3-co-f0': {
    banco: RELATOS_3,
    oral: true,
    pistas: {
      N: 'Escúchalo otra vez y piensa: ¿qué le pasó al personaje?',
      P: 'La idea central es lo más importante de todo lo que escuchaste.',
      L: 'Piensa en el problema del inicio y en cómo se resolvió al final.',
    },
  },
}

// Qué juego tiene cada aprendizaje fundamental. Los que no están aquí se
// trabajan con la actividad en casa (parada «en casa» del camino).
export const JUEGOS = {
  ...JUEGOS_456,
  ...JUEGOS_MAS,
  'mat-1-n-f0': 'Elige la respuesta',
  'mat-2-n-f0': 'Elige la respuesta',
  'mat-2-e-f0': 'Completa la serie',
  'cyl-2-cl-f0': 'Lee y responde',
  'mat-3-n-f0': {
    N: 'El maple de huevos',
    P: 'Los saltos de la rana',
    L: 'Multiplica como experto',
  },
  'mat-3-n-f1': 'Fracciones con tiras',
  'mat-3-g-f0': 'Figuras y cuerpos',
  'mat-3-g-f1': 'Mide con la regla',
  'mat-3-e-f0': 'Completa la serie',
  'mat-3-e-f1': 'Lee el gráfico',
  'cyl-3-co-f0': 'Escucha y responde',
  'cyl-3-cl-f0': 'Lee y responde',
  'cyl-3-go-f0': 'Escribe bien',
}
export const nombreJuego = (id, nivel) => {
  const j = JUEGOS[id]
  return typeof j === 'string' ? j : (j?.[nivel] ?? null)
}

/** Una ronda: 6 ejercicios (3 preguntas si es lectura); el reto son 40 de cálculo rápido. */
export function armarRonda(id, nivel, reto = false, variante = null) {
  if (reto) return Array.from({ length: 40 }, () => GEN['reto-3'].L())
  const v = variante ? VARIANTES[id]?.find((x) => x.clave === variante) : null
  if (v) return seis(() => v.gen[nivel]())
  const lp = LECTURAS_POR[id]
  if (lp) {
    const lect = pick(lp.banco[nivel])
    return lect.q.map(([p, ok, malas]) => ({
      tipo: lp.oral ? 'oral' : 'lectura',
      texto: lect.t,
      pregunta: p,
      correcta: ok,
      ops: mezclar([ok, ...malas]),
      pista: lp.pistas[nivel],
      hablar: p,
    }))
  }
  return seis((k) => GEN[id][nivel](k))
}

/** Seis ejercicios distintos de un generador. */
function seis(gen) {
  const vistos = new Set()
  const r = []
  for (let i = 0; r.length < 6 && i < 300; i++) {
    const e = gen(r.length)
    const clave = [e.pregunta, e.texto, e.contexto, e.visual, e.serie, e.items, e.correcta].join(
      '|',
    )
    if (vistos.has(clave)) continue
    vistos.add(clave)
    r.push(e)
  }
  return r
}

/**
 * Los juegos de un aprendizaje: el de siempre (clave null) y los de
 * variantes.js. El nombre del de siempre puede cambiar por nivel.
 */
export function juegosDe(id, nivel = 'N') {
  if (!JUEGOS[id]) return []
  return [
    { clave: null, nombre: nombreJuego(id, nivel) },
    ...(VARIANTES[id] ?? []).map((v) => ({ clave: v.clave, nombre: v.nombre })),
  ]
}

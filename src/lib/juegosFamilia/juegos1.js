// Seis juegos nuevos de Matemática de 1.° (dueño, 10-11-2026: «muchos juegos
// son repetitivos en formas»). Uno por aprendizaje del Anexo 1, cada uno con
// OTRA forma de pensar lo mismo: comparar dos grupos, la micro que sube y baja
// gente, adivinanzas de figuras, medir con clips, ordenar lo que pasa primero y
// contar palitos de una encuesta. Lo que se cuenta sale del banco de cosas1.js.
//
// Mismo formato de ejercicio que generadores.js; `ordena()` arma los de tocar
// en orden. No cambia la escalera: el avance sigue siendo del aprendizaje.
import { emojis, mezclar, opciones, pick, rnd } from './generadores.js'
import { ordena } from './variantesMat.js'
import { ADIVINANZAS, ANIMALES, SECUENCIAS, TODO, temaPicto, variado } from './cosas1.js'

const mas = (x) => `Más ${x.p}`

/** Dos filas de dibujos, una debajo de la otra, para comparar. */
const dosFilas = (x, a, y, b) =>
  `<div class="visual">${emojis(x.e, a)}</div><div class="visual">${emojis(y.e, b)}</div>`

/** La micro con la gente que va adentro. */
const micro = (n) => `<div class="visual">🚌${emojis('🧍', n)}</div>`

/** Una cosa larga medida con clips: la barra y, debajo, los clips en fila. */
function conClips(lista) {
  const u = 34
  const alto = 58
  let s = ''
  lista.forEach(([e, n], i) => {
    const y = 8 + i * alto
    s += `<rect x="40" y="${y}" width="${n * u}" height="20" rx="8" fill="${i ? '#e0892b' : 'var(--fam)'}"/>`
    s += `<text x="20" y="${y + 17}" text-anchor="middle" font-size="20">${e}</text>`
    for (let k = 0; k < n; k++)
      s += `<rect x="${42 + k * u}" y="${y + 26}" width="${u - 6}" height="12" rx="6" fill="none" stroke="#5b9bd5" stroke-width="3"/>`
  })
  const w = 50 + Math.max(...lista.map(([, n]) => n)) * u
  return `<svg class="recta" viewBox="0 0 ${w} ${lista.length * alto}" role="img" aria-label="Medida con clips">${s}</svg>`
}

/** Palitos de conteo: cada grupo de 5 va tachado. */
const palitos = (n) =>
  `${'<s>||||</s> '.repeat(Math.floor(n / 5))}${'|'.repeat(n % 5)}`.trim() || '—'
const tablaPalitos = (titulo, filas) =>
  `<table class="tabla-datos"><caption>${titulo}</caption><tbody>${filas
    .map(
      ([n, e, k]) =>
        `<tr><th>${e} ${n}</th><td style="font-family:monospace;font-size:1.25em;letter-spacing:.08em;font-weight:700">${palitos(k)}</td></tr>`,
    )
    .join('')}</tbody></table>`

const FIGURAS = ['Círculo', 'Triángulo', 'Cuadrado', 'Rectángulo']
const LARGOS = [
  ['✏️', 'el lápiz'],
  ['🖍️', 'el crayón'],
  ['🥄', 'la cuchara'],
  ['🍌', 'el plátano'],
  ['🥕', 'la zanahoria'],
  ['🔑', 'la llave'],
  ['🐍', 'la víbora'],
  ['🪶', 'la pluma'],
  ['🧦', 'la media'],
  ['🌽', 'el choclo'],
]

export const NUEVOS_1 = {
  'mat-1-n-f0': [
    {
      clave: 'donde-mas',
      nombre: '¿Dónde hay más?',
      gen: {
        N: () => {
          const [x, y] = variado(2, ANIMALES)
          const a = rnd(1, 6),
            b = Math.random() < 0.2 ? a : rnd(1, 6)
          return {
            pregunta: `¿Hay más ${x.p} o más ${y.p}?`,
            visual: dosFilas(x, a, y, b),
            correcta: a === b ? 'Hay igual' : a > b ? mas(x) : mas(y),
            ops: [mas(x), mas(y), 'Hay igual'],
            largas: true,
            pista: 'Une con el dedo uno de arriba con uno de abajo. ¿Dónde sobran?',
            hablar: `¿Hay más ${x.p} o más ${y.p}?`,
          }
        },
        P: () => {
          const [x, y] = variado(2, TODO)
          const a = rnd(6, 14),
            b = Math.random() < 0.15 ? a : rnd(6, 14)
          return {
            pregunta: `¿Hay más ${x.p} o más ${y.p}?`,
            visual: dosFilas(x, a, y, b),
            correcta: a === b ? 'Hay igual' : a > b ? mas(x) : mas(y),
            ops: [mas(x), mas(y), 'Hay igual'],
            largas: true,
            pista: 'Cuenta cada fila y compara los dos números.',
            hablar: `¿Hay más ${x.p} o más ${y.p}?`,
          }
        },
        L: () => {
          const d1 = rnd(1, 9),
            u1 = rnd(0, 9),
            a = d1 * 10 + u1
          // La mitad, con los mismos dígitos al revés (34 y 43): ahí se equivocan.
          const b = Math.random() < 0.5 && u1 && u1 !== d1 ? u1 * 10 + d1 : rnd(10, 99)
          if (a === b) return NUEVOS_1['mat-1-n-f0'][0].gen.L()
          return {
            pregunta: `${a} es ___ que ${b}`,
            correcta: a > b ? 'mayor' : 'menor',
            ops: ['mayor', 'menor'],
            pista:
              'Mira primero las decenas (el número de la izquierda). Si son iguales, mira las unidades.',
            hablar: `${a} es mayor o menor que ${b}`,
          }
        },
      },
    },
  ],

  'mat-1-n-f1': [
    {
      clave: 'micro',
      nombre: 'La micro',
      gen: {
        N: () => {
          const a = rnd(1, 5),
            b = rnd(1, 4)
          return {
            pregunta: `En la micro van ${a} personas. En la parada suben ${b}. ¿Cuántas van ahora?`,
            visual: `${micro(a)}<div class="visual">➕${emojis('🧍', b)}</div>`,
            correcta: a + b,
            ops: opciones(a + b, [a + b + 1, a + b - 1, a, b]),
            pista: 'Junta los que ya iban con los que subieron y cuéntalos.',
            hablar: `Van ${a} personas y suben ${b}. ¿Cuántas van ahora?`,
          }
        },
        P: () => {
          const a = rnd(5, 10),
            b = rnd(1, a - 1)
          return {
            pregunta: `En la micro van ${a} personas. En la parada bajan ${b}. ¿Cuántas quedan?`,
            visual: `<div class="visual">🚌${emojis('🧍', a - b)}${Array.from({ length: b }, () => '<span style="opacity:.25">🧍</span>').join('')}</div>`,
            correcta: a - b,
            ops: opciones(a - b, [a + b, a - b + 1, a - b - 1, b]),
            pista: 'Los clarito ya bajaron. Cuenta solo los que siguen en la micro.',
            hablar: `Van ${a} personas y bajan ${b}. ¿Cuántas quedan?`,
          }
        },
        L: () => {
          const a = rnd(5, 12),
            b = rnd(1, 20 - a > 6 ? 6 : 20 - a),
            c = rnd(1, Math.min(a + b - 1, 9))
          const t = a + b - c
          return {
            pregunta: `En la micro van ${a} personas. Suben ${b}. Después bajan ${c}. ¿Cuántas van al final?`,
            correcta: t,
            ops: opciones(t, [a + b, a - c, t + 1, t - 1]),
            pista: `Primero los que suben: ${a} + ${b}. Después quita los que bajan.`,
            hablar: `Van ${a}, suben ${b} y bajan ${c}. ¿Cuántas van al final?`,
          }
        },
      },
    },
  ],

  'mat-1-g-f0': [
    {
      clave: 'adivina',
      nombre: 'Adivina la figura',
      gen: Object.fromEntries(
        ['N', 'P', 'L'].map((nivel, i) => [
          nivel,
          () => {
            const k = pick(Object.keys(ADIVINANZAS))
            // Cada nivel tiene dos adivinanzas por figura: 8 distintas por nivel.
            const pista = ADIVINANZAS[k][i + rnd(0, 1)]
            const ok = k[0].toUpperCase() + k.slice(1)
            return {
              pregunta: '¿Quién soy?',
              contexto: `«${pista}»`,
              correcta: ok,
              ops: mezclar(FIGURAS),
              largas: true,
              pista: 'Dibuja en el aire cada figura con el dedo y cuenta sus lados.',
              hablar: `${pista} ¿Quién soy?`,
            }
          },
        ]),
      ),
    },
  ],

  'mat-1-g-f1': [
    {
      clave: 'clips',
      nombre: 'Mide con clips',
      gen: {
        N: () => {
          const [e, nom] = pick(LARGOS),
            n = rnd(2, 8)
          return {
            pregunta: `¿Cuántos clips mide ${nom}?`,
            visual: conClips([[e, n]]),
            correcta: n,
            ops: opciones(n, [n + 1, n - 1, n + 2]),
            pista: 'Cuenta los clips que hay debajo, de uno en uno.',
            hablar: `¿Cuántos clips mide ${nom}?`,
          }
        },
        P: () => {
          const [[e1, n1], [e2, n2]] = mezclar(LARGOS).slice(0, 2)
          const a = rnd(3, 8),
            b = rnd(2, 7)
          if (a === b) return NUEVOS_1['mat-1-g-f1'][0].gen.P()
          const [largo, corto] = a > b ? [n1, n2] : [n2, n1]
          return {
            pregunta: `¿Cuántos clips más largo es ${largo} que ${corto}?`,
            visual: conClips([
              [e1, a],
              [e2, b],
            ]),
            correcta: Math.abs(a - b),
            ops: opciones(Math.abs(a - b), [Math.max(a, b), Math.abs(a - b) + 1, a + b]),
            pista: 'Cuenta los clips de cada uno y mira cuántos le sobran al más largo.',
            hablar: `¿Cuántos clips más largo es ${largo} que ${corto}?`,
          }
        },
        L: () => {
          if (Math.random() < 0.5) {
            const [quien, que] = pick([
              ['papá', 'la mesa'],
              ['la abuela', 'la puerta'],
              ['el tío', 'la cama'],
              ['la maestra', 'el pizarrón'],
            ])
            const n = rnd(4, 9)
            return {
              pregunta: `${que[0].toUpperCase() + que.slice(1)} mide ${n} manos de ${quien}. Si la mides con tus manos, que son más chicas, ¿cuántas manos te salen?`,
              correcta: `Más de ${n}`,
              ops: [`Más de ${n}`, `Menos de ${n}`, `Justo ${n}`],
              largas: true,
              pista: 'Con una mano chica necesitas más pasos para llegar al final.',
              hablar: `Mide ${n} manos de ${quien}. ¿Con tus manos te salen más o menos?`,
            }
          }
          const [e, nom] = pick(LARGOS),
            a = rnd(3, 7),
            b = rnd(2, 6)
          return {
            pregunta: `${nom[0].toUpperCase() + nom.slice(1)} mide ${a} clips. La regla mide ${b} clips más. ¿Cuántos clips mide la regla?`,
            visual: conClips([[e, a]]),
            correcta: a + b,
            ops: opciones(a + b, [a, b, a + b + 1, a + b - 1]),
            pista: `Empieza en ${a} y cuenta ${b} clips más.`,
            hablar: `Mide ${a} clips. La regla mide ${b} más. ¿Cuánto mide la regla?`,
          }
        },
      },
    },
  ],

  'mat-1-e-f0': [
    {
      clave: 'que-pasa',
      nombre: '¿Qué pasa primero?',
      gen: {
        N: () =>
          ordena({
            pregunta: 'Toca en orden: ¿qué pasa primero, después y al final?',
            buenos: pick(SECUENCIAS.N),
            pista: 'Piensa qué tiene que pasar antes para que pase lo siguiente.',
          }),
        P: () =>
          ordena({
            pregunta: 'Toca los cuatro dibujos en el orden en que pasan.',
            buenos: pick(SECUENCIAS.P),
            pista: 'Cuéntalo como un cuentito: primero…, después…, al final…',
          }),
        L: () =>
          ordena({
            pregunta: 'Toca las palabras en el orden en que vienen.',
            buenos: pick(SECUENCIAS.L),
            pista: 'Dilas en voz alta como las dices siempre.',
          }),
      },
    },
  ],

  'mat-1-e-f1': [
    {
      clave: 'palitos',
      nombre: 'Cuenta los palitos',
      gen: {
        N: () => {
          const { titulo, filas } = temaPicto(3, 9)
          const c = pick(filas)
          return {
            pregunta: `Cada palito es un voto. ¿Cuántos votos tiene «${c[0]}»?`,
            visual: tablaPalitos(titulo, filas),
            correcta: c[2],
            ops: opciones(c[2], [c[2] + 1, c[2] - 1, c[2] + 2]),
            pista: 'El grupo tachado vale 5. Cuenta los palitos sueltos que siguen.',
            hablar: `¿Cuántos votos tiene ${c[0]}?`,
          }
        },
        P: () => {
          const { titulo, filas } = temaPicto(3, 13)
          const masV = Math.random() < 0.5
          const ok = filas.slice().sort((a, b) => (masV ? b[2] - a[2] : a[2] - b[2]))[0][0]
          return {
            pregunta: `¿Cuál tiene ${masV ? 'más' : 'menos'} votos?`,
            visual: tablaPalitos(titulo, filas),
            correcta: ok,
            ops: mezclar(filas.map((x) => x[0])),
            pista: 'Cuenta de 5 en 5 los grupos tachados y suma los sueltos.',
            hablar: `¿Cuál tiene ${masV ? 'más' : 'menos'} votos?`,
          }
        },
        L: () => {
          const { titulo, filas } = temaPicto(3, 14)
          const [x, y] = mezclar(filas).slice(0, 2)
          const [g, p] = x[2] > y[2] ? [x, y] : [y, x]
          const d = g[2] - p[2]
          return {
            pregunta: `¿Cuántos votos más tiene «${g[0]}» que «${p[0]}»?`,
            visual: tablaPalitos(titulo, filas),
            correcta: d,
            ops: opciones(d, [g[2], d + 1, d - 1, g[2] + p[2]]),
            pista: 'Cuenta los votos de cada uno y resta: el grande menos el chico.',
            hablar: `¿Cuántos votos más tiene ${g[0]} que ${p[0]}?`,
          }
        },
      },
    },
  ],
}

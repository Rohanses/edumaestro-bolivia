// Más juegos por aprendizaje (dueño, 31-10-2026: «20 juegos por área y curso»).
//
// Cada aprendizaje fundamental del Anexo 1 tiene su juego de siempre (GEN /
// JUEGOS en generadores.js) y, aquí, otros juegos con OTRA forma de pensar el
// mismo aprendizaje: ordenar, encontrar el que no va, comprar en la tienda,
// leer la balanza… No es el mismo ejercicio con otro dibujo. El avance (la
// escalera 🌱 → ✅) sigue siendo del aprendizaje, juegue el juego que juegue.
//
// Formato de cada ejercicio: el mismo de generadores.js. Nuevo: `tipo: 'ordena'`
// con `items` (lo que el niño toca en orden) y `correcta` = los items en el
// orden bueno unidos con ' · '.
import { emojis, enLetras, mezclar, opciones, pick, rnd } from './generadores.js'
import { elegir, elegirPara, precioDe, un } from './productos.js'
import { VARIANTES_LENG } from './variantesLeng.js'
import { VARIANTES_MAT } from './variantesMat.js'
import { VARIANTES_RECTA } from './variantesRecta.js'
import { VARIANTES_CARTILLA } from './variantesCartilla.js'
import { VARIANTES_CARTILLA_456 } from './variantesCartilla456.js'
import {
  ANIMALES,
  NINOS,
  PARA_BALANZA,
  PAREJAS_PESO,
  SIMBOLOS,
  cuantosDe,
  temaPicto,
  variado,
} from './cosas1.js'
import { NUEVOS_1 } from './juegos1.js'
import { GEOMETRIA_3D } from './geometria3d.js'

const SEP = ' · '
const COLORES = ['var(--fam)', 'var(--sun)', '#5b9bd5', '#e0892b', '#a77bd1']

/** Un ejercicio de ordenar: `buenos` ya en el orden correcto. */
function ordena({ pregunta, buenos, pista, hablar, visual }) {
  const items = buenos.map(String)
  let mezcla = mezclar(items)
  for (let k = 0; k < 5 && mezcla.join(SEP) === items.join(SEP); k++) mezcla = mezclar(items)
  const correcta = items.join(SEP)
  return {
    tipo: 'ordena',
    pregunta,
    visual,
    items: mezcla,
    correcta,
    // Para las pruebas de rondas justas y para «Era: …» al mostrar la correcta.
    ops: [correcta, [...items].reverse().join(SEP)],
    pista,
    hablar: hablar ?? pregunta,
  }
}

/** Distintos de a, en un rango, sin repetir. */
function distintos(k, a, b) {
  const s = new Set()
  while (s.size < k) s.add(rnd(a, b))
  return [...s]
}

// ── dibujos ───────────────────────────────────────────────────────────────────
const monedas = (bs) =>
  `<div class="visual">${Array.from({ length: bs }, () => '<span class="moneda">1</span>').join('')}</div>`

function rectaSaltos(desde, salto, hasta = 20) {
  const w = 340,
    x0 = 16,
    xs = (v) => x0 + (v / hasta) * (w - 2 * x0)
  let s = `<line x1="${x0}" y1="70" x2="${w - x0}" y2="70" stroke="var(--fam-deep)" stroke-width="3"/>`
  for (let v = 0; v <= hasta; v++) {
    s += `<line x1="${xs(v)}" y1="64" x2="${xs(v)}" y2="76" stroke="var(--fam-deep)" stroke-width="${v % 5 ? 1 : 2}"/>`
    if (v % 5 === 0 || v === desde)
      s += `<text x="${xs(v)}" y="96" text-anchor="middle" font-size="13" font-weight="700" fill="var(--fam-deep)">${v}</text>`
  }
  const fin = desde + salto
  const mx = (xs(desde) + xs(fin)) / 2
  s += `<path d="M${xs(desde)},62 Q${mx},${18} ${xs(fin)},62" fill="none" stroke="#e0892b" stroke-width="3" stroke-dasharray="6 4"/>`
  s += `<text x="${xs(desde)}" y="52" text-anchor="middle" font-size="22">🐸</text>`
  s += `<text x="${mx}" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#b25a06">${salto > 0 ? '+' : '−'}${Math.abs(salto)}</text>`
  return `<svg class="recta" viewBox="0 0 ${w} 104" role="img" aria-label="Recta numérica">${s}</svg>`
}

const FIG = {
  triángulo: (c) => `<polygon points="30,6 56,52 4,52" fill="${c}"/>`,
  cuadrado: (c) => `<rect x="6" y="6" width="46" height="46" rx="3" fill="${c}"/>`,
  círculo: (c) => `<circle cx="29" cy="29" r="24" fill="${c}"/>`,
  rectángulo: (c) => `<rect x="2" y="14" width="56" height="30" rx="3" fill="${c}"/>`,
}
const figuras = (lista) =>
  `<div class="visual">${lista
    .map(
      ([k, c], i) =>
        `<span class="fig-n"><svg viewBox="0 0 60 58" width="56" height="54" aria-hidden="true"><g stroke="var(--fam-deep)" stroke-width="2.5">${FIG[k](c)}</g></svg><b>${i + 1}</b></span>`,
    )
    .join('')}</div>`

const barrita = (largo, color, marca) =>
  `<div class="barrita"><i style="width:${largo * 9}%;background:${color}"></i><b>${marca}</b></div>`

// ── 1.° Matemática ────────────────────────────────────────────────────────────
const V1 = {
  'mat-1-n-f0': [
    {
      clave: 'ordena-num',
      nombre: 'Ordena los números',
      gen: {
        N: () =>
          ordena({
            pregunta: 'Toca los números del más chico al más grande.',
            buenos: distintos(3, 1, 10).sort((a, b) => a - b),
            pista: 'Cuenta desde 1: el que dices primero es el más chico.',
          }),
        P: () =>
          ordena({
            pregunta: 'Toca los números del más chico al más grande.',
            buenos: distintos(4, 5, 30).sort((a, b) => a - b),
            pista: 'Mira primero las decenas: 2 decenas es más que 1 decena.',
          }),
        L: () => {
          const g = Math.random() < 0.5
          const b = distintos(4, 10, 99).sort((x, y) => (g ? y - x : x - y))
          return ordena({
            pregunta: `Toca los números del más ${g ? 'grande al más chico' : 'chico al más grande'}.`,
            buenos: b,
            pista: 'Compara las decenas; si son iguales, compara las unidades.',
          })
        },
      },
    },
    {
      clave: 'vecinos',
      nombre: 'Los vecinos del número',
      gen: {
        N: () => {
          const n = rnd(2, 9),
            antes = Math.random() < 0.5
          const ok = antes ? n - 1 : n + 1
          return {
            pregunta: `¿Qué número va ${antes ? 'antes' : 'después'} del ${n}?`,
            visual: `<div class="serie"><span>${antes ? '?' : n}</span><span>${antes ? n : '?'}</span></div>`,
            correcta: ok,
            ops: opciones(ok, [antes ? n + 1 : n - 1, n, ok + 2]),
            pista: `Cuenta en voz alta hasta el ${n}.`,
            hablar: `¿Qué número va ${antes ? 'antes' : 'después'} del ${n}?`,
          }
        },
        P: () => {
          const n = rnd(11, 49)
          return {
            pregunta: `¿Qué número está entre el ${n - 1} y el ${n + 1}?`,
            correcta: n,
            ops: opciones(n, [n + 2, n - 2, n + 10]),
            pista: `Cuenta: ${n - 1}, … , ${n + 1}. ¿Cuál dijiste en el medio?`,
            hablar: `¿Qué número está entre el ${n - 1} y el ${n + 1}?`,
          }
        },
        L: () => {
          const n = rnd(20, 89),
            diez = Math.random() < 0.5
          const ok = diez ? n + 10 : n - 10
          return {
            // «10 más que 41» suena a comparar (mayor que), no a sumar (dueño,
            // 07-11-2026): la operación se escribe como en el cuaderno.
            pregunta: `¿Cuánto es ${n} ${diez ? '+' : '−'} 10?`,
            correcta: ok,
            ops: opciones(ok, [diez ? n + 1 : n - 1, diez ? n - 10 : n + 10, ok + 1]),
            pista: 'Solo cambia la decena: sube o baja uno el primer número.',
            hablar: `¿Cuánto es ${n} ${diez ? 'más' : 'menos'} diez?`,
          }
        },
      },
    },
    {
      clave: 'dictado',
      nombre: 'El dictado de números',
      gen: {
        N: () => {
          const n = rnd(1, 10)
          return {
            pregunta: `¿Cuál es el «${enLetras(n)}»?`,
            correcta: n,
            ops: opciones(
              n,
              distintos(4, 1, 10).filter((x) => x !== n),
            ),
            pista: 'Escucha bien la palabra y busca el número que dices igual.',
            hablar: `¿Cuál es el ${enLetras(n)}?`,
          }
        },
        P: () => {
          const n = rnd(11, 20)
          return {
            pregunta: `¿Cómo se lee el ${n}?`,
            correcta: enLetras(n),
            ops: mezclar(
              [n, n === 20 ? 19 : n + 1, n - 1]
                .map((x) => enLetras(x))
                .filter((x, i, a) => a.indexOf(x) === i),
            ),
            largas: true,
            pista: 'Del 11 al 15 tienen nombre propio: once, doce, trece, catorce, quince.',
            hablar: `¿Cómo se lee este número?`,
          }
        },
        L: () => {
          const d = rnd(2, 9),
            u = rnd(1, 9),
            n = d * 10 + u
          return {
            pregunta: `¿Cómo se lee el ${n}?`,
            correcta: enLetras(n),
            ops: mezclar([n, u * 10 + d, d * 10 + ((u % 9) + 1)].map((x) => enLetras(x))).filter(
              (x, i, a) => a.indexOf(x) === i,
            ),
            largas: true,
            pista: `Primero la decena (${enLetras(d * 10)}), después «y» y la unidad.`,
            hablar: '¿Cómo se lee este número?',
          }
        },
      },
    },
  ],

  'mat-1-n-f1': [
    {
      clave: 'tienda',
      nombre: 'La tiendita',
      gen: {
        N: () => {
          const [px, py] = elegir(2, { precio: [1, 4] })
          const [a, b] = [precioDe(px, 1, 4), precioDe(py, 1, 4)]
          const [x, y] = [px.e, py.e]
          return {
            pregunta: `${x} cuesta Bs ${a} y ${y} cuesta Bs ${b}. ¿Cuánto pagas por los dos?`,
            visual: `<div class="visual">${x}<span>Bs ${a}</span><span>➕</span>${y}<span>Bs ${b}</span></div>`,
            correcta: `Bs ${a + b}`,
            ops: opciones(a + b, [a + b + 1, a + b - 1, a, a + b + 2]).map((v) => `Bs ${v}`),
            pista: 'Junta las monedas de los dos precios y cuéntalas.',
            hablar: `Cuesta ${a} y ${b} bolivianos. ¿Cuánto pagas?`,
          }
        },
        P: () => {
          const tengo = rnd(5, 10),
            cuesta = rnd(1, tengo - 1)
          return {
            pregunta: `Tienes Bs ${tengo}. Compras un helado 🍦 de Bs ${cuesta}. ¿Cuánto te queda?`,
            visual: monedas(tengo),
            correcta: `Bs ${tengo - cuesta}`,
            ops: opciones(tengo - cuesta, [tengo + cuesta, tengo - cuesta + 1, cuesta]).map(
              (v) => `Bs ${v}`,
            ),
            pista: `Tapa ${cuesta} monedas con el dedo y cuenta las que quedan.`,
            hablar: `Tienes ${tengo} bolivianos y gastas ${cuesta}. ¿Cuánto te queda?`,
          }
        },
        L: () => {
          const a = rnd(5, 9),
            b = rnd(3, 9),
            paga = 20
          const [x, y] = elegirPara([a, b])
          return {
            pregunta: `Compras ${un(x)} ${x.e} de Bs ${a} y ${un(y)} ${y.e} de Bs ${b}. Pagas con Bs ${paga}. ¿Cuánto te devuelven?`,
            correcta: `Bs ${paga - a - b}`,
            ops: opciones(paga - a - b, [a + b, paga - a, paga - a - b + 1, paga - b]).map(
              (v) => `Bs ${v}`,
            ),
            pista: 'Primero suma lo que compras. Después cuenta desde ese número hasta 20.',
            hablar: `${un(x)} de ${a} y ${un(y)} de ${b}. Pagas con veinte. ¿Cuánto te devuelven?`,
          }
        },
      },
    },
    {
      clave: 'faltan',
      nombre: '¿Cuántos faltan?',
      gen: {
        N: () => {
          const t = rnd(4, 8),
            hay = rnd(1, t - 1),
            [x] = variado(1)
          const q = `Quiero ${t} ${x.p}. Tengo ${hay}. ¿${cuantosDe(x)} me faltan?`
          return {
            pregunta: q,
            visual: `<div class="visual">${emojis(x.e, hay)}${'<span class="hueco-v"></span>'.repeat(t - hay)}</div>`,
            correcta: t - hay,
            ops: opciones(t - hay, [t, hay, t - hay + 1]),
            pista: 'Cuenta los espacios vacíos.',
            hablar: q,
          }
        },
        P: () => {
          const t = rnd(8, 12),
            a = rnd(2, t - 2)
          return {
            pregunta: `${a} + ? = ${t}`,
            correcta: t - a,
            ops: opciones(t - a, [t + a, t - a + 1, t - a - 1]),
            pista: `Empieza en ${a} y cuenta con los dedos hasta llegar a ${t}.`,
            hablar: `${a} más cuánto es ${t}`,
          }
        },
        L: () => {
          const t = rnd(13, 20),
            a = rnd(5, t - 3)
          return {
            pregunta: `${a} + ? = ${t}`,
            correcta: t - a,
            ops: opciones(t - a, [t + a, t - a + 1, t - a - 1, t - a + 10]),
            pista: `¿Cuánto falta de ${a} a 10? ¿Y de 10 a ${t}? Suma los dos.`,
            hablar: `${a} más cuánto es ${t}`,
          }
        },
      },
    },
    {
      clave: 'rana',
      nombre: 'Los saltos de la rana',
      gen: {
        N: () => {
          const a = rnd(0, 6),
            s = rnd(1, 4)
          return {
            pregunta: `La rana está en el ${a} y salta ${s}. ¿A qué número llega?`,
            visual: rectaSaltos(a, s, 10),
            correcta: a + s,
            ops: opciones(a + s, [a + s + 1, a + s - 1, s]),
            pista: 'Sigue la flecha con el dedo, de rayita en rayita.',
            hablar: `Está en el ${a} y salta ${s}. ¿A qué número llega?`,
          }
        },
        P: () => {
          const a = rnd(5, 10),
            s = -rnd(1, 4)
          return {
            pregunta: `La rana está en el ${a} y salta ${-s} hacia atrás. ¿A qué número llega?`,
            visual: rectaSaltos(a, s, 10),
            correcta: a + s,
            ops: opciones(a + s, [a - s, a + s + 1, a + s - 1]),
            pista: 'Hacia atrás los números se hacen más chicos.',
            hablar: `Está en el ${a} y salta ${-s} hacia atrás.`,
          }
        },
        L: () => {
          const a = rnd(3, 14),
            s = Math.random() < 0.5 ? rnd(3, 20 - a) : -rnd(3, Math.min(a, 9))
          return {
            pregunta: `${a} ${s > 0 ? '+' : '−'} ${Math.abs(s)} = ?`,
            visual: rectaSaltos(a, s, 20),
            correcta: a + s,
            ops: opciones(a + s, [a - s, a + s + 1, a + s - 1, a + s + 10]),
            pista: 'La rana te muestra el salto: cuenta las rayitas.',
            hablar: `${a} ${s > 0 ? 'más' : 'menos'} ${Math.abs(s)}`,
          }
        },
      },
    },
  ],

  'mat-1-g-f0': [
    {
      clave: 'intruso',
      nombre: 'El que no va',
      gen: {
        N: () => {
          const [k, otra] = mezclar(Object.keys(FIG)).slice(0, 2)
          const pos = rnd(0, 3)
          const lista = Array.from({ length: 4 }, (_, i) => [i === pos ? otra : k, pick(COLORES)])
          return {
            pregunta: '¿Qué figura no es como las demás?',
            visual: figuras(lista),
            correcta: pos + 1,
            ops: [1, 2, 3, 4],
            pista: 'Mira la forma, no el color.',
            hablar: '¿Qué figura no es como las demás?',
          }
        },
        P: () => {
          const k = pick(['cuadrado', 'rectángulo', 'triángulo'])
          const otras = Object.keys(FIG).filter((x) => x !== k)
          const pos = rnd(0, 3)
          const lista = Array.from({ length: 4 }, (_, i) => [
            i === pos ? k : pick(otras),
            pick(COLORES),
          ])
          return {
            pregunta: `¿Cuál es el ${k}?`,
            visual: figuras(lista),
            correcta: pos + 1,
            ops: [1, 2, 3, 4],
            pista: {
              cuadrado: 'El cuadrado tiene 4 lados iguales.',
              rectángulo: 'El rectángulo tiene 2 lados largos y 2 cortos.',
              triángulo: 'El triángulo tiene 3 lados.',
            }[k],
            hablar: `¿Cuál es el ${k}?`,
          }
        },
        L: () => {
          const lista = Array.from({ length: 4 }, () => [pick(Object.keys(FIG)), pick(COLORES)])
          const k = pick(['triángulo', 'círculo', 'cuadrado'])
          const n = lista.filter((x) => x[0] === k).length
          return {
            pregunta: `¿Cuántos ${k === 'círculo' ? 'círculos' : k === 'cuadrado' ? 'cuadrados' : 'triángulos'} hay?`,
            visual: figuras(lista),
            correcta: n,
            ops: [0, 1, 2, 3, 4],
            pista: 'Toca cada figura y di su nombre en voz alta.',
            hablar: `¿Cuántos ${k} hay?`,
          }
        },
      },
    },
    {
      clave: 'casa',
      nombre: 'Figuras en mi casa',
      gen: {
        N: () => {
          const c = pick([
            ['⚽', 'círculo', 'la pelota'],
            ['🍪', 'círculo', 'la galleta'],
            ['🍕', 'triángulo', 'la tajada de pizza'],
            ['🖼️', 'cuadrado', 'el cuadro'],
            ['📕', 'rectángulo', 'el libro'],
            ['🚪', 'rectángulo', 'la puerta'],
          ])
          const op = mezclar(Object.keys(FIG).filter((x) => x !== c[1])).slice(0, 2)
          return {
            pregunta: `¿Qué tiene la forma de un ${c[1]}?`,
            visual: forma1(c[1]),
            correcta: c[0],
            ops: mezclar([c[0], ...op.map((k) => OBJ[k])]),
            pista: 'Busca el objeto que tiene el mismo borde que la figura.',
            hablar: `¿Qué tiene la forma de un ${c[1]}?`,
          }
        },
        P: () => {
          const c = pick([
            ['🥚', 'Ninguna: es ovalado'],
            ['🍩', 'Círculo'],
            ['💿', 'Círculo'],
            ['📺', 'Rectángulo'],
            ['✉️', 'Rectángulo'],
            ['🧀', 'Triángulo'],
            ['🪟', 'Cuadrado'],
            ['🔺', 'Triángulo'],
          ])
          return {
            pregunta: '¿Qué figura es?',
            visual: `<div class="visual grande">${c[0]}</div>`,
            correcta: c[1],
            ops: mezclar([
              c[1],
              ...mezclar(
                ['Triángulo', 'Cuadrado', 'Círculo', 'Rectángulo', 'Ninguna: es ovalado'].filter(
                  (x) => x !== c[1],
                ),
              ).slice(0, 3),
            ]),
            largas: true,
            pista:
              'Mira el borde: redondo, 3 lados, 4 lados iguales o 2 largos y 2 cortos. El huevo es ovalado.',
            hablar: '¿Qué figura es?',
          }
        },
        L: () => {
          const pide = pick([
            ['3 lados', '🍕'],
            ['3 esquinas', '🍕'],
            ['4 lados iguales', '🎲'],
            ['ninguna esquina', '🪙'],
            ['el borde redondo', '🪙'],
            ['2 lados largos y 2 cortos', '📱'],
            ['4 esquinas, pero no es un cuadrado', '📱'],
          ])
          return {
            pregunta: `¿Qué tiene ${pide[0]}?`,
            correcta: pide[1],
            ops: mezclar(['🍕', '🎲', '🪙', '📱']),
            pista: 'Imagina el borde de cada objeto y cuenta sus lados.',
            hablar: `¿Qué tiene ${pide[0]}?`,
          }
        },
      },
    },
  ],

  'mat-1-g-f1': [
    {
      clave: 'ordena-largo',
      nombre: 'De la más corta a la más larga',
      gen: {
        N: () => {
          const largos = distintos(3, 2, 10)
          const marcas = ['A', 'B', 'C']
          const visual = largos.map((l, i) => barrita(l, COLORES[i], marcas[i])).join('')
          return ordena({
            pregunta: 'Toca las cintas de la más corta a la más larga.',
            visual: `<div class="barritas">${visual}</div>`,
            buenos: largos
              .map((l, i) => [l, marcas[i]])
              .sort((a, b) => a[0] - b[0])
              .map((x) => x[1]),
            pista: 'Todas empiezan en el mismo lugar: mira dónde termina cada una.',
          })
        },
        P: () => {
          const largos = distintos(4, 2, 10)
          const marcas = ['A', 'B', 'C', 'D']
          return ordena({
            pregunta: 'Toca las cintas de la más larga a la más corta.',
            visual: `<div class="barritas">${largos.map((l, i) => barrita(l, COLORES[i], marcas[i])).join('')}</div>`,
            buenos: largos
              .map((l, i) => [l, marcas[i]])
              .sort((a, b) => b[0] - a[0])
              .map((x) => x[1]),
            pista: 'Empieza por la que llega más lejos.',
          })
        },
        L: () => {
          // Cuatro animales de tamaños distintos, de los 32 del banco.
          const c = []
          for (const a of mezclar(ANIMALES)) {
            if (!c.some((x) => x.t === a.t)) c.push(a)
            if (c.length === 4) break
          }
          return ordena({
            pregunta: 'Ordena del más pequeño al más grande.',
            buenos: c.sort((a, b) => a.t - b.t).map((x) => x.e),
            pista: 'Piensa en el tamaño de verdad de cada animal.',
          })
        },
      },
    },
    {
      clave: 'pesa',
      nombre: '¿Cuál pesa más?',
      gen: {
        N: () => {
          const p = pick(PAREJAS_PESO).slice(0, 2)
          const liv = Math.random() < 0.5
          return {
            pregunta: `¿Cuál pesa ${liv ? 'menos' : 'más'}?`,
            correcta: liv ? p[1] : p[0],
            ops: mezclar(p),
            pista: '¿Cuál podrías levantar tú solo?',
            hablar: `¿Cuál pesa ${liv ? 'menos' : 'más'}?`,
          }
        },
        P: () => {
          const c = []
          for (const a of mezclar(ANIMALES)) {
            if (!c.some((x) => x.t === a.t)) c.push(a)
            if (c.length === 3) break
          }
          return ordena({
            pregunta: 'Ordena del más liviano al más pesado.',
            buenos: c.sort((a, b) => a.t - b.t).map((x) => x.e),
            pista: 'Imagina que los tienes en la mano.',
          })
        },
        L: () => {
          const a = rnd(2, 6),
            b = rnd(2, 6)
          if (a === b) return V1['mat-1-g-f1'][1].gen.L()
          // Antes, siempre manzanas y naranjas (dueño, 10-11-2026).
          const [x, y] = variado(2, PARA_BALANZA)
          const una = (z) => `${z.f ? 'Una' : 'Un'} ${z.s}`
          return {
            pregunta: `En la balanza: ${a} ${x.p} ${x.e} pesan igual que ${b} ${y.p} ${y.e}. ¿Cuál pesa más, una por una?`,
            correcta: a < b ? una(x) : una(y),
            ops: [una(x), una(y)],
            largas: true,
            pista: 'Si se necesitan menos para pesar lo mismo, cada una pesa más.',
            hablar: `${a} ${x.p} pesan igual que ${b} ${y.p}. ¿Cuál pesa más?`,
          }
        },
      },
    },
  ],

  'mat-1-e-f0': [
    {
      clave: 'crea',
      nombre: 'Sigue la fila',
      gen: {
        N: () => {
          const e = variado(1)[0].e
          const k = pick([3, 4])
          const ini = rnd(1, 2)
          return ordena({
            pregunta: 'Ordena las filas de la que tiene menos a la que tiene más.',
            buenos: Array.from({ length: k }, (_, i) => e.repeat(ini + i)),
            pista: 'Cada fila tiene uno más que la anterior: empieza por la más cortita.',
          })
        },
        P: () => {
          const k = pick([2, 5, 10]),
            a = rnd(0, 3) * k
          return ordena({
            pregunta: `Cuenta de ${k} en ${k} desde el ${a}. Toca los números en orden.`,
            buenos: [a + k, a + 2 * k, a + 3 * k, a + 4 * k],
            pista: `A cada número súmale ${k}.`,
          })
        },
        L: () => {
          const k = pick([2, 5, 10]),
            a = rnd(5, 9) * k
          return ordena({
            pregunta: `Cuenta hacia atrás de ${k} en ${k} desde el ${a}.`,
            buenos: [a - k, a - 2 * k, a - 3 * k, a - 4 * k],
            pista: `A cada número quítale ${k}.`,
          })
        },
      },
    },
    {
      clave: 'regla',
      nombre: '¿Cuál es la regla?',
      gen: {
        N: () => {
          // Antes, siempre los mismos cuatro animales (dueño, 10-11-2026).
          const [a, b] = mezclar([...new Set([...ANIMALES.map((x) => x.e), ...SIMBOLOS])]).slice(
            0,
            2,
          )
          const s = pick([
            [a, b, a, b, a, b],
            [a, a, b, a, a, b],
          ])
          const ok = s[1] === b ? `${a} ${b}` : `${a} ${a} ${b}`
          return {
            tipo: 'serie',
            serie: s,
            pregunta: '¿Qué grupo se repite?',
            correcta: ok,
            ops: mezclar([`${a} ${b}`, `${a} ${a} ${b}`, `${b} ${b} ${a}`]),
            pista: 'Tapa con la mano y busca el pedacito que vuelve a aparecer.',
            hablar: '¿Qué grupo se repite?',
          }
        },
        P: () => {
          const k = pick([1, 2, 3, 5]),
            a = rnd(1, 10)
          return {
            tipo: 'serie',
            serie: Array.from({ length: 5 }, (_, i) => a + i * k),
            pregunta: '¿Cuál es la regla?',
            correcta: `Sumar ${k}`,
            ops: mezclar([1, 2, 3, 5].map((x) => `Sumar ${x}`)),
            pista: 'Mira cuánto crece de un número al siguiente.',
            hablar: '¿Cuál es la regla?',
          }
        },
        L: () => {
          const k = pick([2, 3, 5, 10]),
            a = rnd(6, 12) * k,
            sube = Math.random() < 0.5
          return {
            tipo: 'serie',
            serie: Array.from({ length: 5 }, (_, i) => (sube ? a + i * k : a - i * k)),
            pregunta: '¿Cuál es la regla?',
            correcta: `${sube ? 'Sumar' : 'Restar'} ${k}`,
            ops: mezclar([
              `Sumar ${k}`,
              `Restar ${k}`,
              `${sube ? 'Sumar' : 'Restar'} ${k === 10 ? 5 : k + 1}`,
            ]),
            pista: '¿Los números suben o bajan? ¿De cuánto en cuánto?',
            hablar: '¿Cuál es la regla?',
          }
        },
      },
    },
  ],

  'mat-1-e-f1': [
    {
      clave: 'encuesta',
      nombre: 'La encuesta del curso',
      gen: {
        N: () => {
          const { titulo, filas: f } = temaPicto(3, 6)
          const [x, y] = mezclar(f).slice(0, 2)
          const d = Math.abs(x[2] - y[2])
          return {
            pregunta: `¿Cuántos más hay en «${x[2] > y[2] ? x[0] : y[0]}» que en «${x[2] > y[2] ? y[0] : x[0]}»?`,
            visual: picto(f, titulo),
            correcta: d,
            ops: opciones(d, [d + 1, d - 1, Math.max(x[2], y[2])]),
            pista: 'Pon el dedo en las dos filas y cuenta los que sobran en la más larga.',
            hablar: '¿Cuántos más hay en una fila que en la otra?',
          }
        },
        P: () => {
          const { titulo, filas: f } = temaPicto(3, 5)
          const t = f.reduce((s, x) => s + x[2], 0)
          return {
            pregunta: '¿Cuántos dibujos hay en total?',
            visual: picto(f, titulo),
            correcta: t,
            ops: opciones(t, [t + 1, t - 1, t + 2]),
            pista: 'Cuenta cada fila y junta los tres números.',
            hablar: '¿Cuántos dibujos hay en total?',
          }
        },
        L: () => {
          const { titulo, filas: f } = temaPicto(4, 7)
          return ordena({
            pregunta: 'Ordena las filas de la que tiene más a la que tiene menos.',
            visual: picto(f, titulo),
            buenos: [...f].sort((a, b) => b[2] - a[2]).map((x) => x[1]),
            pista: 'Empieza por la fila más larga.',
          })
        },
      },
    },
    {
      clave: 'tabla',
      nombre: 'De la tabla al dibujo',
      gen: {
        N: () => {
          const n = rnd(2, 6),
            e = variado(1)[0].e
          const ops = mezclar([n, n + 1, n - 1].map((k) => emojis(e, k).replace(/<\/?span>/g, '')))
          return {
            pregunta: `¿Qué fila tiene ${n}?`,
            correcta: emojis(e, n).replace(/<\/?span>/g, ''),
            ops,
            largas: true,
            pista: 'Cuenta los dibujos de cada fila.',
            hablar: `¿Qué fila tiene ${n}?`,
          }
        },
        P: () => {
          const d = mezclar(NINOS)
            .slice(0, 3)
            .map((n) => [n, rnd(1, 5)])
          const c = pick(d),
            [x] = variado(1)
          return {
            pregunta: `${c[0]} juntó ${c[1]} ${c[1] === 1 ? x.s : x.p}. ¿Cuál fila es la de ${c[0]}?`,
            visual: `<table class="tabla-datos"><tbody>${d.map(([n, k]) => `<tr><th>${n}</th><td>${k}</td></tr>`).join('')}</tbody></table>`,
            correcta: x.e.repeat(c[1]),
            ops: [...new Set([c[1], c[1] + 1, Math.max(1, c[1] - 1)])].map((k) => x.e.repeat(k)),
            largas: true,
            pista: 'Mira el número de la tabla y cuenta los dibujos de cada fila.',
            hablar: `${c[0]} juntó ${c[1]} ${x.p}.`,
          }
        },
        L: () => {
          // Dueño, 10-11-2026: «cada ⚽ vale 2 niños» era ilógico y se repetía.
          // Ahora son situaciones de verdad donde algo es para 2, y cambian.
          const v = rnd(2, 10) * 2
          const [que, cosa, pista] = pick([
            [
              'Dos niños necesitan una pelota para jugar.',
              ['pelota', 'pelotas', true],
              'Haz parejas de niños: una pelota por pareja.',
            ],
            [
              'En cada banco de la escuela se sientan dos niños.',
              ['banco', 'bancos', false],
              'Cuenta de 2 en 2: un banco por cada dos niños.',
            ],
            [
              'Cada dos niños comparten un libro.',
              ['libro', 'libros', false],
              'Cuenta de 2 en 2: un libro por cada pareja.',
            ],
            [
              'En cada bicicleta van dos niños.',
              ['bicicleta', 'bicicletas', true],
              'Cuenta de 2 en 2: una bici por cada dos niños.',
            ],
            [
              'Para saltar la cuerda, la mueven dos niños.',
              ['cuerda', 'cuerdas', true],
              'Haz parejas: una cuerda por pareja.',
            ],
            [
              'En cada mesa del comedor almuerzan dos niños.',
              ['mesa', 'mesas', true],
              'Cuenta de 2 en 2: una mesa por cada dos niños.',
            ],
          ])
          const [, pl, fem] = cosa
          return {
            pregunta: `${que} ¿Cuánt${fem ? 'as' : 'os'} ${pl} necesitan ${v} niños?`,
            correcta: v / 2,
            ops: opciones(v / 2, [v, v / 2 + 1, v / 2 - 1]),
            pista,
            hablar: `${que} ¿Cuánt${fem ? 'as' : 'os'} ${pl} necesitan ${v} niños?`,
          }
        },
      },
    },
  ],
}

function picto(f, titulo) {
  return `<table class="tabla-datos picto-t"><caption>${titulo}</caption><tbody>${f
    .map(([n, e, k]) => `<tr><th>${e} ${n}</th><td class="picto">${emojis(e, k)}</td></tr>`)
    .join('')}</tbody></table>`
}

const OBJ = { círculo: '⚽', triángulo: '🍕', cuadrado: '🖼️', rectángulo: '📕' }
const forma1 = (k) =>
  `<svg class="figura" viewBox="0 0 60 58" role="img" aria-label="Figura"><g stroke="var(--fam-deep)" stroke-width="2.5">${FIG[k]('var(--sun)')}</g></svg>`

// Los juegos nuevos de 1.° (juegos1.js, 10-11-2026) se suman a los de V1.
const V1_TODO = Object.fromEntries(
  Object.entries(V1).map(([id, l]) => [id, [...l, ...(NUEVOS_1[id] ?? [])]]),
)
const BASE = { ...V1_TODO, ...VARIANTES_MAT, ...VARIANTES_LENG }
// Los juegos de la recta se SUMAN a los que ya tiene cada aprendizaje.
export const VARIANTES = Object.fromEntries(
  [
    ...new Set([
      ...Object.keys(BASE),
      ...Object.keys(VARIANTES_RECTA),
      ...Object.keys(GEOMETRIA_3D),
      ...Object.keys(VARIANTES_CARTILLA),
      ...Object.keys(VARIANTES_CARTILLA_456),
    ]),
  ].map((id) => [
    id,
    // Los de imágenes 3D (18-11-2026) van primero: se ven antes al rotar.
    [
      ...(GEOMETRIA_3D[id] ?? []),
      ...(BASE[id] ?? []),
      ...(VARIANTES_RECTA[id] ?? []),
      // Los de la cartilla (19-12-2026) cubren los temas que no tenían juego.
      ...(VARIANTES_CARTILLA[id] ?? []),
      ...(VARIANTES_CARTILLA_456[id] ?? []),
    ],
  ]),
)
export { SEP }

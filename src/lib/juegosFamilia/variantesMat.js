// Más juegos de Matemática de 2.° a 6.° (dueño, 31-10-2026: «20 juegos por
// área y curso»). Cada curso suma 14 juegos a los 6 de siempre: otras formas de
// pensar el MISMO aprendizaje del Anexo 1 (ordenar, comprar, estimar, encontrar
// la regla, leer la balanza…). Mismo formato de ejercicio que generadores.js;
// `ordena()` arma los de tocar en orden.
import { emojis, mezclar, opciones, pick, rnd, tira } from './generadores.js'
import { elegir, elegirPara, mayus, precioDe, un } from './productos.js'
import {
  angulo,
  barras,
  bs,
  coma,
  cuadri,
  cuadricula,
  cuerpo,
  ent,
  figura,
  rect,
  rectas,
  reducir,
  termometro,
  torta,
} from './generadores456.js'
import {
  ACTIVIDADES,
  BEBIDAS,
  COMIDA,
  COSAS,
  DEPORTES,
  FRUTAS,
  GRANJA,
  TALLERES,
  TRANSPORTE,
  VERDURAS,
  esFem,
  etiquetas,
  nombreDe,
  variado,
} from './cosas1.js'
import { ayudaPorcentaje, caminoDe, erroresPorcentaje } from './porcentajes.js'

import { SEP } from './sep.js'
export { SEP }

export function ordena({ pregunta, buenos, pista, hablar, visual }) {
  const items = buenos.map(String)
  let mezcla = mezclar(items)
  for (let k = 0; k < 6 && mezcla.join(SEP) === items.join(SEP); k++) mezcla = mezclar(items)
  const correcta = items.join(SEP)
  return {
    tipo: 'ordena',
    pregunta,
    visual,
    items: mezcla,
    correcta,
    ops: [correcta, [...items].reverse().join(SEP)],
    pista,
    hablar: hablar ?? pregunta,
  }
}

export function distintos(k, a, b) {
  const s = new Set()
  while (s.size < k) s.add(rnd(a, b))
  return [...s]
}

/** «¿Cuál es la regla?» de una serie que suma o resta k. */
const reglaSerie =
  (pasos, a0, a1, conResta = true) =>
  () => {
    const k = pick(pasos),
      a = rnd(a0, a1),
      sube = !conResta || Math.random() < 0.6
    const s = Array.from({ length: 5 }, (_, i) => (sube ? a + i * k : a + 4 * k - i * k))
    const otro = pasos.filter((x) => x !== k)
    return {
      tipo: 'serie',
      serie: s,
      pregunta: '¿Cuál es la regla?',
      correcta: `${sube ? 'Sumar' : 'Restar'} ${k}`,
      ops: mezclar([
        `${sube ? 'Sumar' : 'Restar'} ${k}`,
        `${sube ? 'Restar' : 'Sumar'} ${k}`,
        ...mezclar(otro)
          .slice(0, 2)
          .map((x) => `${sube ? 'Sumar' : 'Restar'} ${x}`),
      ]),
      pista: 'Resta dos números seguidos: ese es el salto. ¿Sube o baja?',
      hablar: '¿Cuál es la regla?',
    }
  }

/** Continuar una serie: el niño toca los 3 que siguen en orden. */
const continua = (pasos, a0, a1) => () => {
  const k = pick(pasos),
    a = rnd(a0, a1)
  return ordena({
    pregunta: `${a}, ${a + k}, ${a + 2 * k}, … Toca en orden los tres que siguen.`,
    buenos: [a + 3 * k, a + 4 * k, a + 5 * k],
    pista: `A cada número se le suma ${k} para llegar al siguiente.`,
  })
}

const MONEDA = (n) => `<span class="moneda">${n}</span>`

// ══ 2.° ══════════════════════════════════════════════════════════════════════
const V2 = {
  'mat-2-n-f0': [
    {
      clave: 'tienda2',
      nombre: 'La tienda del barrio',
      gen: {
        N: () => {
          const [px, py] = elegir(2, { precio: [3, 15] })
          const x = [px.e, px.s],
            y = [py.e, py.s]
          const a = precioDe(px, 3, 15),
            b = precioDe(py, 2, 15)
          return {
            pregunta: `${mayus(un(px))} a Bs ${a} y ${un(py)} a Bs ${b}. ¿Cuánto pagas?`,
            visual: `<div class="visual">${x[0]}<span>Bs ${a}</span><span>➕</span>${y[0]}<span>Bs ${b}</span></div>`,
            correcta: `Bs ${a + b}`,
            ops: opciones(a + b, [a + b + 1, a + b - 1, a + b + 10, Math.abs(a - b)]).map(
              (v) => `Bs ${v}`,
            ),
            pista: 'Suma primero las decenas y después las unidades.',
            hablar: `${x[1]} ${a} y ${y[1]} ${b}. ¿Cuánto pagas?`,
          }
        },
        P: () => {
          const tengo = pick([20, 30, 50]),
            [x] = elegir(1, { precio: [5, tengo - 3] }),
            cuesta = precioDe(x, 5, tengo - 3)
          return {
            pregunta: `Compras ${un(x)} ${x.e} de Bs ${cuesta} y pagas con Bs ${tengo}. ¿Cuánto te devuelven?`,
            correcta: `Bs ${tengo - cuesta}`,
            ops: opciones(tengo - cuesta, [
              tengo + cuesta,
              tengo - cuesta + 1,
              tengo - cuesta - 1,
              tengo - cuesta + 10,
            ]).map((v) => `Bs ${v}`),
            pista: `Cuenta desde ${cuesta} hasta ${tengo}.`,
            hablar: `Pagas con ${tengo} algo de ${cuesta}. ¿Cuánto te devuelven?`,
          }
        },
        L: () => {
          const [x, y] = elegir(2, { precio: [12, 40] })
          const a = precioDe(x, 12, 40),
            b = precioDe(y, 12, 40),
            paga = 100
          return {
            pregunta: `Compras ${un(x)} ${x.e} de Bs ${a} y ${un(y)} ${y.e} de Bs ${b}. Pagas con Bs ${paga}. ¿Cuánto te devuelven?`,
            correcta: `Bs ${paga - a - b}`,
            ops: opciones(paga - a - b, [a + b, paga - a, paga - b, paga - a - b + 10]).map(
              (v) => `Bs ${v}`,
            ),
            pista: 'Suma lo que compras y después cuenta hasta 100.',
            hablar: `${a} y ${b}. Pagas con cien. ¿Cuánto te devuelven?`,
          }
        },
      },
    },
    {
      clave: 'falta2',
      nombre: 'El número escondido',
      gen: {
        N: () => {
          const t = rnd(10, 20),
            a = rnd(2, t - 2)
          return {
            pregunta: `${a} + ? = ${t}`,
            correcta: t - a,
            ops: opciones(t - a, [t + a, t - a + 1, t - a - 1]),
            pista: `Cuenta desde ${a} hasta ${t}.`,
            hablar: `${a} más cuánto es ${t}`,
          }
        },
        P: () => {
          const t = rnd(20, 60),
            a = rnd(5, t - 5)
          const resta = Math.random() < 0.5
          return resta
            ? {
                pregunta: `${t} − ? = ${t - a}`,
                correcta: a,
                ops: opciones(a, [t, a + 1, a - 1, a + 10]),
                pista: '¿Cuánto le quitaste para llegar a ese número?',
                hablar: `${t} menos cuánto es ${t - a}`,
              }
            : {
                pregunta: `${a} + ? = ${t}`,
                correcta: t - a,
                ops: opciones(t - a, [t + a, t - a + 1, t - a - 1, t - a + 10]),
                pista: `Haz ${t} − ${a}.`,
                hablar: `${a} más cuánto es ${t}`,
              }
        },
        L: () => {
          const t = rnd(60, 99),
            a = rnd(15, t - 15)
          return {
            pregunta: `? + ${a} = ${t}`,
            correcta: t - a,
            ops: opciones(t - a, [t + a, t - a + 1, t - a - 10, t - a + 10]),
            pista: `El número escondido es ${t} − ${a}.`,
            hablar: `cuánto más ${a} es ${t}`,
          }
        },
      },
    },
    {
      clave: 'cuenta2',
      nombre: '¿Suma o resta?',
      gen: {
        N: () => {
          const c = pick([
            ['Tenía 8 canicas y gané 5.', 'Suma'],
            ['Tenía 12 globos y se reventaron 4.', 'Resta'],
            ['En el bus iban 9 y subieron 6.', 'Suma'],
            ['Había 15 mandarinas y comimos 7.', 'Resta'],
            ['Junté 6 hojas y mi hermano 8 más.', 'Suma'],
            ['Tenía Bs 20 y gasté Bs 9.', 'Resta'],
            ['En el árbol había 11 pájaros y se fueron 5.', 'Resta'],
            ['Planté 7 papas y después 7 más.', 'Suma'],
          ])
          return {
            pregunta: `${c[0]} ¿Hay que sumar o restar?`,
            correcta: c[1],
            ops: ['Suma', 'Resta'],
            pista: 'Si se junta o llega más, se suma. Si se va o se gasta, se resta.',
            hablar: `${c[0]} ¿Sumar o restar?`,
          }
        },
        P: () => {
          const a = rnd(10, 30),
            b = rnd(5, 20),
            suma = Math.random() < 0.5
          return {
            pregunta: suma
              ? `En la feria había ${a} llamas y llegaron ${b} más. ¿Cuántas hay?`
              : `En la feria había ${a + b} llamas y se fueron ${b}. ¿Cuántas quedan?`,
            correcta: suma ? a + b : a,
            ops: opciones(suma ? a + b : a, [
              suma ? a - b : a + 2 * b,
              (suma ? a + b : a) + 1,
              (suma ? a + b : a) - 10,
              b,
            ]),
            pista: suma ? 'Llegaron más: se suma.' : 'Se fueron: se resta.',
            hablar: 'Lee el problema y decide.',
          }
        },
        L: () => {
          const a = rnd(20, 40),
            b = rnd(5, 15),
            c = rnd(5, 15)
          return {
            pregunta: `Un micro lleva ${a} pasajeros. Bajan ${b} y suben ${c}. ¿Cuántos van ahora?`,
            correcta: a - b + c,
            ops: opciones(a - b + c, [a + b + c, a - b - c, a - b + c + 1, a + b - c]),
            pista: 'Primero los que bajan (resta), después los que suben (suma).',
            hablar: `Lleva ${a}, bajan ${b} y suben ${c}.`,
          }
        },
      },
    },
  ],

  'mat-2-n-f1': [
    {
      clave: 'grupos2',
      nombre: 'Grupos iguales',
      gen: {
        N: () => {
          const g = rnd(2, 4),
            c = rnd(2, 5),
            e = variado(1)[0].e
          return {
            pregunta: `${c} + ${Array(g - 1)
              .fill(c)
              .join(' + ')} es lo mismo que…`,
            visual: `<div class="grupos">${Array.from({ length: g }, () => `<span class="grupo">${emojis(e, c)}</span>`).join('')}</div>`,
            correcta: `${g} × ${c}`,
            ops: mezclar([`${g} × ${c}`, `${g} + ${c}`, `${c} × ${c}`, `${g + 1} × ${c}`]).filter(
              (x, i, a) => a.indexOf(x) === i,
            ),
            pista: 'Cuenta cuántos grupos hay: ese número va primero.',
            hablar: 'Es lo mismo que…',
          }
        },
        P: () => {
          const g = rnd(2, 5),
            c = rnd(2, 5),
            [x] = elegir(1, { contables: true })
          return {
            pregunta: `${g} bolsas con ${c} ${x.p} cada una. ¿Cuánt${x.f ? 'as' : 'os'} ${x.p}?`,
            visual: `<div class="grupos">${Array.from({ length: g }, () => `<span class="grupo">${emojis(x.e, c)}</span>`).join('')}</div>`,
            correcta: g * c,
            ops: opciones(g * c, [g + c, g * c + c, g * c - 1, g * c + 1]),
            pista: `Cuenta de ${c} en ${c}, una vez por cada bolsa.`,
            hablar: `${g} bolsas con ${c} ${x.p} cada una.`,
          }
        },
        L: () => {
          const g = rnd(2, 5),
            c = rnd(3, 10)
          return {
            pregunta: `${g} × ${c} = ?`,
            correcta: g * c,
            ops: opciones(g * c, [g + c, g * c + c, g * c - g, g * c + 1]),
            pista: `Suma ${c} ${g} veces.`,
            hablar: `${g} por ${c}`,
          }
        },
      },
    },
    {
      clave: 'reparte2',
      nombre: 'Reparte en partes iguales',
      gen: {
        N: () => {
          const p = rnd(2, 3),
            c = rnd(2, 4),
            e = variado(1, COMIDA)[0].e
          return {
            pregunta: `${p * c} ${e} para ${p} niños, en partes iguales. ¿Cuántos le toca a cada uno?`,
            visual: `<div class="visual">${emojis(e, p * c)}</div><div class="visual">${'🧒'.repeat(p)}</div>`,
            correcta: c,
            ops: opciones(c, [c + 1, c - 1, p, p * c]),
            pista: 'Da uno a cada niño, una y otra vez, hasta que no queden.',
            hablar: `Repártelos entre ${p} niños.`,
          }
        },
        P: () => {
          const p = rnd(2, 5),
            c = rnd(2, 5)
          return {
            pregunta: `${p * c} ÷ ${p} = ?`,
            visual: `<div class="visual">${emojis('🟡', p * c)}</div>`,
            correcta: c,
            ops: opciones(c, [c + 1, c - 1, p * c - p, p]),
            pista: `¿Qué número por ${p} da ${p * c}?`,
            hablar: `${p * c} entre ${p}`,
          }
        },
        L: () => {
          const p = rnd(2, 5),
            c = rnd(3, 10),
            [x] = variado(1, [...COMIDA, ...COSAS])
          return {
            pregunta: `${p * c} ${x.p} en ${p} cajas iguales. ¿Cuánt${x.f ? 'as' : 'os'} en cada caja?`,
            correcta: c,
            ops: opciones(c, [c + 1, c - 1, p * c - p, c + p]),
            pista: `Piensa en la tabla del ${p}.`,
            hablar: 'Reparte en cajas iguales.',
          }
        },
      },
    },
    {
      clave: 'dobles2',
      nombre: 'Dobles y mitades',
      gen: {
        N: () => {
          const n = rnd(1, 10)
          return {
            pregunta: `¿Cuál es el doble de ${n}?`,
            visual: `<div class="visual">${emojis('🧦', n)}<span>➕</span>${emojis('🧦', n)}</div>`,
            correcta: 2 * n,
            ops: opciones(2 * n, [n + 2, 2 * n + 1, 2 * n - 1, n]),
            pista: 'El doble es el mismo número dos veces.',
            hablar: `El doble de ${n}`,
          }
        },
        P: () => {
          const n = rnd(1, 10) * 2
          return {
            pregunta: `¿Cuál es la mitad de ${n}?`,
            correcta: n / 2,
            ops: opciones(n / 2, [n / 2 + 1, n / 2 - 1, n - 2, n * 2]),
            pista: 'Reparte en dos partes iguales.',
            hablar: `La mitad de ${n}`,
          }
        },
        L: () => {
          const n = rnd(6, 25),
            doble = Math.random() < 0.5,
            m = doble ? n : n * 2
          return {
            pregunta: doble ? `El doble de ${m}` : `La mitad de ${m}`,
            correcta: doble ? 2 * m : m / 2,
            ops: opciones(doble ? 2 * m : m / 2, [
              doble ? 2 * m + 2 : m / 2 + 2,
              doble ? 2 * m - 10 : m / 2 + 10,
              doble ? m + 2 : m - 2,
            ]),
            pista: doble
              ? 'Duplica las decenas y las unidades por separado.'
              : 'Mitad de las decenas y mitad de las unidades.',
            hablar: doble ? `El doble de ${m}` : `La mitad de ${m}`,
          }
        },
      },
    },
  ],

  'mat-2-g-f0': [
    {
      clave: 'cuerpos2',
      nombre: '¿Qué cuerpo es?',
      gen: {
        N: () => {
          const c = pick([
            ['🎲', 'Cubo'],
            ['📦', 'Cubo'],
            ['⚽', 'Esfera'],
            ['🏀', 'Esfera'],
            ['🥫', 'Cilindro'],
            ['🕯️', 'Cilindro'],
            ['🍦', 'Cono'],
            ['🎉', 'Cono'],
          ])
          return {
            pregunta: '¿A qué cuerpo se parece?',
            visual: `<div class="visual grande">${c[0]}</div>`,
            correcta: c[1],
            ops: mezclar(['Cubo', 'Esfera', 'Cilindro', 'Cono']),
            pista: '¿Rueda? ¿Tiene caras planas? ¿Tiene punta?',
            hablar: '¿A qué cuerpo se parece?',
          }
        },
        P: () => {
          const c = pick([
            ['Rueda y no tiene caras planas', 'Esfera'],
            ['Tiene 6 caras cuadradas', 'Cubo'],
            ['Rueda y tiene 2 caras redondas', 'Cilindro'],
            ['Tiene una punta y una cara redonda', 'Cono'],
            ['Se puede apilar y no rueda', 'Cubo'],
            ['No tiene esquinas ni caras planas', 'Esfera'],
          ])
          return {
            pregunta: `${c[0]}. ¿Qué cuerpo es?`,
            correcta: c[1],
            ops: mezclar(['Cubo', 'Esfera', 'Cilindro', 'Cono']),
            pista: 'Imagina una pelota, un dado, una lata y un cono de helado.',
            hablar: `${c[0]}. ¿Qué cuerpo es?`,
          }
        },
        L: () => {
          const c = pick([
            ['caras', 'cubo', 6],
            ['esquinas (vértices)', 'cubo', 8],
            ['caras planas', 'cilindro', 2],
            ['caras planas', 'cono', 1],
            ['aristas (bordes)', 'cubo', 12],
            ['esquinas (vértices)', 'cono', 1],
          ])
          return {
            pregunta: `¿Cuántas ${c[0]} tiene el ${c[1]}?`,
            visual: cuerpoSimple(c[1]),
            correcta: c[2],
            ops: opciones(c[2], [c[2] + 1, c[2] - 1, c[2] + 2, 4]),
            pista: 'Cuenta en un objeto de la casa que tenga esa forma.',
            hablar: `¿Cuántas ${c[0]} tiene el ${c[1]}?`,
          }
        },
      },
    },
    {
      clave: 'lados2',
      nombre: 'Lados y esquinas',
      gen: {
        N: () => {
          const n = rnd(3, 8)
          const que = pick(['lados', 'esquinas'])
          return {
            pregunta: `¿Cuántas ${que === 'lados' ? 'líneas (lados)' : 'esquinas'} tiene?`,
            visual: figura(n),
            correcta: n,
            ops: opciones(n, [n + 1, n - 1, n + 2]),
            pista: 'Pon el dedo en una esquina y recorre el borde contando.',
            hablar: `¿Cuántos ${que} tiene?`,
          }
        },
        P: () => {
          const n = rnd(3, 6)
          const nom = { 3: 'Triángulo', 4: 'Cuadrado', 5: 'Pentágono', 6: 'Hexágono' }
          // Mitad con dibujo, mitad sólo con palabras: así no se repite la ronda.
          const conDibujo = Math.random() < 0.5
          return {
            pregunta: conDibujo ? '¿Cómo se llama?' : `¿Cómo se llama la figura de ${n} lados?`,
            visual: conDibujo ? figura(n) : undefined,
            correcta: nom[n],
            ops: mezclar(Object.values(nom)),
            pista: 'Tri = 3, penta = 5, hexa = 6.',
            hablar: conDibujo ? '¿Cómo se llama esta figura?' : `¿Figura de ${n} lados?`,
          }
        },
        L: () => {
          const ns = distintos(3, 3, 8)
          const nom = {
            3: 'Triángulo',
            4: 'Cuadrado',
            5: 'Pentágono',
            6: 'Hexágono',
            7: 'Heptágono',
            8: 'Octágono',
          }
          return ordena({
            pregunta: 'Ordena de menos lados a más lados.',
            buenos: ns.sort((a, b) => a - b).map((n) => nom[n]),
            pista: 'Tri 3, cuadr 4, penta 5, hexa 6, hepta 7, octa 8.',
          })
        },
      },
    },
  ],

  'mat-2-g-f1': [
    {
      clave: 'unidad2',
      nombre: '¿Metro, centímetro o milímetro?',
      gen: {
        N: () => {
          const c = pick([
            ['El largo del aula', 'metros'],
            ['La altura de un árbol', 'metros'],
            ['El largo de un lápiz', 'centímetros'],
            ['El ancho de tu cuaderno', 'centímetros'],
            ['El grosor de una moneda', 'milímetros'],
            ['El largo de una hormiga', 'milímetros'],
            ['El largo de la cancha', 'metros'],
            ['Tu mano', 'centímetros'],
          ])
          return {
            pregunta: `${c[0]}: ¿en qué lo medimos?`,
            correcta: c[1],
            ops: ['metros', 'centímetros', 'milímetros'],
            pista:
              'Lo grande en metros, lo de la mano en centímetros, lo muy chiquito en milímetros.',
            hablar: `${c[0]}. ¿En qué lo medimos?`,
          }
        },
        P: () => {
          const m = rnd(1, 9)
          return {
            pregunta: `${m} metro${m > 1 ? 's' : ''} = ? centímetros`,
            correcta: m * 100,
            ops: opciones(m * 100, [m * 10, m * 1000, m + 100]),
            pista: '1 metro tiene 100 centímetros.',
            hablar: `${m} metros, ¿cuántos centímetros?`,
          }
        },
        L: () => {
          const c = rnd(1, 9)
          return {
            pregunta: `${c} centímetro${c > 1 ? 's' : ''} = ? milímetros`,
            correcta: c * 10,
            ops: opciones(c * 10, [c * 100, c, c + 10]),
            pista: 'En la regla, cada centímetro tiene 10 rayitas de milímetro.',
            hablar: `${c} centímetros, ¿cuántos milímetros?`,
          }
        },
      },
    },
    {
      clave: 'ordenamide2',
      nombre: 'Ordena por tamaño',
      gen: {
        N: () => {
          // Cuatro de tamaños distintos, de un grupo más grande (10-11-2026).
          const c = []
          for (const x of mezclar([
            ['🐜 hormiga', 1],
            ['🐞 mariquita', 1],
            ['🔑 llave', 2],
            ['✏️ lápiz', 3],
            ['🥄 cuchara', 3],
            ['👟 zapatilla', 4],
            ['🎒 mochila', 5],
            ['🪑 silla', 6],
            ['🚪 puerta', 7],
            ['🦒 jirafa', 8],
            ['🌳 árbol', 9],
            ['🚌 micro', 9],
          ])) {
            if (!c.some((y) => y[1] === x[1])) c.push(x)
            if (c.length === 4) break
          }
          return ordena({
            pregunta: 'Ordena del más corto al más largo.',
            buenos: c.sort((a, b) => a[1] - b[1]).map((x) => x[0]),
            pista: 'Piensa en el tamaño de verdad.',
          })
        },
        P: () =>
          ordena({
            pregunta: 'Ordena de la medida más chica a la más grande.',
            buenos: distintos(4, 5, 95)
              .sort((a, b) => a - b)
              .map((v) => `${v} cm`),
            pista: 'Todas están en centímetros: compara los números.',
          }),
        L: () => {
          const m = rnd(1, 2),
            c = rnd(30, 95),
            mm = rnd(20, 90)
          return ordena({
            pregunta: 'Ordena de la más corta a la más larga.',
            buenos: [`${mm} mm`, `${c} cm`, `${m} m`],
            pista: '1 m = 100 cm y 1 cm = 10 mm.',
          })
        },
      },
    },
  ],

  'mat-2-e-f0': [
    {
      clave: 'regla2',
      nombre: '¿Cuál es la regla?',
      gen: {
        N: reglaSerie([1, 2], 1, 10, false),
        P: reglaSerie([2, 5, 10], 1, 30),
        L: reglaSerie([3, 4, 5, 10], 10, 50),
      },
    },
    {
      clave: 'sigue2',
      nombre: 'Sigue contando',
      gen: {
        N: continua([1, 2], 1, 10),
        P: continua([2, 5, 10], 5, 40),
        L: continua([3, 4, 5, 10], 10, 60),
      },
    },
  ],

  'mat-2-e-f1': [
    {
      clave: 'picto2',
      nombre: 'Cada dibujo vale 2',
      gen: {
        N: () => {
          const f = datosPicto(etiquetas(FRUTAS, 3), 1, 5)
          const c = pick(f)
          return {
            pregunta: `Cada dibujo vale 2. ¿Cuántos eligieron ${c[0].split(' ').slice(1).join(' ').toLowerCase()}?`,
            visual: pictoTabla(f, 'Fruta favorita · cada dibujo son 2 niños'),
            correcta: c[1] * 2,
            ops: opciones(c[1] * 2, [c[1], c[1] * 2 + 2, c[1] * 2 - 2, c[1] + 2]),
            pista: 'Cuenta de 2 en 2, un salto por cada dibujo.',
            hablar: 'Cada dibujo vale dos.',
          }
        },
        P: () => {
          const f = datosPicto(etiquetas(DEPORTES, 3), 1, 6)
          const [x, y] = mezclar(f).slice(0, 2)
          const d = Math.abs(x[1] - y[1]) * 2
          return {
            pregunta: `Cada dibujo vale 2. ¿Cuántos más eligieron ${(x[1] > y[1] ? x : y)[0].split(' ').slice(1).join(' ').toLowerCase()} que ${(x[1] > y[1] ? y : x)[0].split(' ').slice(1).join(' ').toLowerCase()}?`,
            visual: pictoTabla(f, 'Deporte favorito · cada dibujo son 2 niños'),
            correcta: d,
            ops: opciones(d, [d / 2, d + 2, d + 1, d - 1]),
            pista: 'Cuenta los dibujos que sobran y multiplica por 2.',
            hablar: '¿Cuántos más?',
          }
        },
        L: () => {
          const f = datosPicto(etiquetas(TRANSPORTE, 4), 1, 5)
          const t = f.reduce((s, x) => s + x[1], 0) * 5
          return {
            pregunta: 'Cada dibujo vale 5. ¿Cuántos niños hay en total?',
            visual: pictoTabla(f, '¿Cómo llegamos? · cada dibujo son 5 niños'),
            correcta: t,
            ops: opciones(t, [t / 5, t + 5, t - 5, t + 10]),
            pista: 'Cuenta todos los dibujos y luego cuenta de 5 en 5.',
            hablar: 'Cada dibujo vale cinco.',
          }
        },
      },
    },
    {
      clave: 'tabla2',
      nombre: 'Lee la tabla',
      gen: {
        N: () => {
          const d = tablaDatos(['Lunes', 'Martes', 'Miércoles'], 2, 12)
          const c = pick(d)
          return {
            pregunta: `¿Cuántas botellas juntamos el ${c[0].toLowerCase()}?`,
            visual: tablaHtml(d, 'Botellas para reciclar', 'Día', 'Botellas'),
            correcta: c[1],
            ops: opciones(c[1], d.map((x) => x[1]).concat([c[1] + 1])),
            pista: 'Busca el día en la columna de la izquierda y mira a su lado.',
            hablar: `¿Cuántas el ${c[0]}?`,
          }
        },
        P: () => {
          const d = tablaDatos(['Lunes', 'Martes', 'Miércoles', 'Jueves'], 2, 15)
          const mas = Math.random() < 0.5
          const ok = [...d].sort((a, b) => (mas ? b[1] - a[1] : a[1] - b[1]))[0][0]
          return {
            pregunta: `¿Qué día juntamos ${mas ? 'más' : 'menos'}?`,
            visual: tablaHtml(d, 'Botellas para reciclar', 'Día', 'Botellas'),
            correcta: ok,
            ops: d.map((x) => x[0]),
            pista: `Busca el número ${mas ? 'más grande' : 'más chico'}.`,
            hablar: `¿Qué día juntamos ${mas ? 'más' : 'menos'}?`,
          }
        },
        L: () => {
          const d = tablaDatos(['Lunes', 'Martes', 'Miércoles', 'Jueves'], 5, 20)
          return ordena({
            pregunta: 'Ordena los días del que juntó más al que juntó menos.',
            visual: tablaHtml(d, 'Botellas para reciclar', 'Día', 'Botellas'),
            buenos: [...d].sort((a, b) => b[1] - a[1]).map((x) => x[0]),
            pista: 'Empieza por el número más grande.',
          })
        },
      },
    },
  ],
}

// ══ 3.° ══════════════════════════════════════════════════════════════════════
const V3 = {
  'mat-3-n-f0': [
    {
      clave: 'multiplos3',
      nombre: 'Salta por la tabla',
      gen: {
        N: () => {
          const t = rnd(2, 5)
          const a = rnd(1, 5)
          return ordena({
            pregunta: `Toca en orden: la tabla del ${t} desde ${t * a}.`,
            buenos: [a, a + 1, a + 2, a + 3].map((k) => t * k),
            pista: `A cada número se le suma ${t} para llegar al siguiente.`,
          })
        },
        P: () => {
          const t = rnd(6, 9),
            a = rnd(1, 6)
          return ordena({
            pregunta: `Toca en orden: la tabla del ${t} desde ${t * a}.`,
            buenos: [a, a + 1, a + 2, a + 3].map((k) => t * k),
            pista: `Suma ${t} cada vez.`,
          })
        },
        L: () => {
          const t = rnd(3, 9),
            a = rnd(4, 10)
          return ordena({
            pregunta: `Conteo hacia atrás de ${t} en ${t}, desde el ${t * a}.`,
            buenos: [a, a - 1, a - 2, a - 3].map((k) => t * k),
            pista: `Resta ${t} cada vez.`,
          })
        },
      },
    },
    {
      clave: 'falta3',
      nombre: 'El factor escondido',
      gen: {
        N: () => {
          const a = rnd(2, 5),
            b = rnd(2, 9)
          return {
            pregunta: `${a} × ? = ${a * b}`,
            correcta: b,
            ops: opciones(b, [b + 1, b - 1, a * b - a, a]),
            pista: `Cuenta de ${a} en ${a} hasta ${a * b}. ¿Cuántos saltos?`,
            hablar: `${a} por cuánto es ${a * b}`,
          }
        },
        P: () => {
          const a = rnd(6, 9),
            b = rnd(2, 9)
          return {
            pregunta: `? × ${a} = ${a * b}`,
            correcta: b,
            ops: opciones(b, [b + 1, b - 1, a, b + 2]),
            pista: `¿Qué número de la tabla del ${a} da ${a * b}?`,
            hablar: `cuánto por ${a} es ${a * b}`,
          }
        },
        L: () => {
          const a = rnd(3, 9),
            b = rnd(3, 9)
          return {
            pregunta: `${a * b} ÷ ? = ${b}`,
            correcta: a,
            ops: opciones(a, [a + 1, a - 1, b, a + 2]),
            pista: `${b} por cuánto da ${a * b}?`,
            hablar: `${a * b} entre cuánto es ${b}`,
          }
        },
      },
    },
    {
      clave: 'cosecha3',
      nombre: 'La cosecha',
      gen: {
        N: () => {
          const s = rnd(2, 5),
            c = rnd(3, 9)
          return {
            pregunta: `Se cosecharon ${s} surcos con ${c} papas cada uno. ¿Cuántas papas?`,
            // Un surco por fila: así se ve que son ${s} veces ${c}, no ${c} papas.
            visual: grupos('🥔', s, c),
            correcta: s * c,
            ops: opciones(s * c, [s + c, s * c + c, s * c - s, s * c + 1]),
            pista: `${s} veces ${c}.`,
            hablar: `${s} surcos con ${c} papas.`,
          }
        },
        P: () => {
          const b = rnd(3, 8),
            c = rnd(3, 9)
          return {
            pregunta: `${b * c} choclos en ${b} bolsas iguales. ¿Cuántos en cada bolsa?`,
            correcta: c,
            ops: opciones(c, [c + 1, c - 1, b, b * c - b]),
            pista: `Divide ${b * c} entre ${b}.`,
            hablar: `${b * c} choclos en ${b} bolsas.`,
          }
        },
        L: () => {
          const c = rnd(4, 9),
            p = rnd(2, 6),
            caj = rnd(2, 4)
          return {
            pregunta: `${caj} cajas con ${c} bolsas, y cada bolsa con ${p} mangos. ¿Cuántos mangos?`,
            correcta: caj * c * p,
            ops: opciones(caj * c * p, [caj * c + p, c * p, caj * c * p + p, caj * (c + p)]),
            pista: 'Primero las bolsas (cajas × bolsas), después los mangos.',
            hablar: 'Cajas, bolsas y mangos.',
          }
        },
      },
    },
  ],

  'mat-3-n-f1': [
    {
      clave: 'pintada3',
      nombre: '¿Qué parte está pintada?',
      gen: {
        N: () => {
          const d = rnd(2, 6),
            n = rnd(1, d - 1)
          return {
            pregunta: '¿Qué fracción está pintada?',
            visual: tira(d, n),
            correcta: `${n}/${d}`,
            ops: opciones(`${n}/${d}`, [`${d}/${n}`, `${d - n}/${d}`, `${n}/${d + 1}`]),
            pista: 'Abajo van las partes de toda la tira; arriba, las pintadas.',
            hablar: '¿Qué fracción está pintada?',
            dibujo: { tipo: 'torta', partes: d, pintadas: n, fraccion: true },
          }
        },
        P: () => {
          const d = rnd(4, 8),
            n = rnd(1, d - 1)
          return {
            pregunta: '¿Qué fracción NO está pintada?',
            visual: tira(d, n),
            correcta: `${d - n}/${d}`,
            ops: opciones(`${d - n}/${d}`, [`${n}/${d}`, `${d}/${d - n}`, `${d - n}/${d + 1}`]),
            pista: 'Cuenta las partes blancas.',
            hablar: '¿Qué fracción no está pintada?',
          }
        },
        L: () => {
          const d = pick([4, 6, 8, 10]),
            a = rnd(1, d - 2),
            b = rnd(1, d - a - 1)
          return {
            pregunta: 'Amarillo + verde, ¿qué fracción es?',
            visual: tira(d, a, b),
            correcta: `${a + b}/${d}`,
            ops: opciones(`${a + b}/${d}`, [`${a + b}/${2 * d}`, `${a}/${d}`, `${a + b + 1}/${d}`]),
            pista: 'Suma las partes de color; el total de partes no cambia.',
            hablar: 'Amarillo más verde.',
          }
        },
      },
    },
    {
      clave: 'ordenafr3',
      nombre: 'Ordena las fracciones',
      gen: {
        N: () => {
          const d = rnd(4, 8)
          return ordena({
            pregunta: 'De la más chica a la más grande.',
            buenos: distintos(3, 1, d - 1)
              .sort((a, b) => a - b)
              .map((n) => `${n}/${d}`),
            pista: 'Todas tienen el mismo número abajo: la que tiene más arriba es mayor.',
          })
        },
        P: () => {
          const d = rnd(6, 12)
          return ordena({
            pregunta: 'De la más grande a la más chica.',
            buenos: distintos(4, 1, d - 1)
              .sort((a, b) => b - a)
              .map((n) => `${n}/${d}`),
            pista: 'Mismo denominador: compara los de arriba.',
          })
        },
        L: () => {
          const d = rnd(4, 8)
          return ordena({
            pregunta: 'De la más chica a la más grande.',
            buenos: [`1/${d}`, `${Math.floor(d / 2)}/${d}`, `${d - 1}/${d}`, `${d}/${d}`],
            pista: `${d}/${d} es la tira entera, la más grande.`,
          })
        },
      },
    },
    {
      clave: 'pizza3',
      nombre: 'La pizza en familia',
      gen: {
        N: () => {
          const d = pick([4, 6, 8]),
            a = rnd(1, d - 2),
            b = rnd(1, d - a - 1)
          return {
            pregunta: `Papá comió ${a}/${d} de la pizza y yo ${b}/${d}. ¿Cuánto comimos?`,
            torta: {
              partes: d,
              comieron: [
                ['Papá', a],
                ['Yo', b],
              ],
              pregunta: 'comieron',
              cosa: 'pizza',
            },
            correcta: `${a + b}/${d}`,
            ops: opciones(`${a + b}/${d}`, [
              `${a + b}/${2 * d}`,
              `${a * b}/${d}`,
              `${a + b + 1}/${d}`,
            ]),
            pista: 'Junta los pedazos; las partes de la pizza siguen siendo las mismas.',
            hablar: 'Cuánto comimos entre los dos.',
          }
        },
        P: () => {
          const d = pick([6, 8, 10]),
            a = rnd(1, d - 1)
          return {
            pregunta: `Había una pizza entera (${d}/${d}). Comimos ${a}/${d}. ¿Cuánto queda?`,
            torta: { partes: d, comieron: [['Comimos', a]], pregunta: 'queda', cosa: 'pizza' },
            correcta: `${d - a}/${d}`,
            ops: opciones(`${d - a}/${d}`, [`${a}/${d}`, `${d - a}/${2 * d}`, `${d - a + 1}/${d}`]),
            pista: `Resta los de arriba: ${d} − ${a}.`,
            hablar: 'Cuánto queda.',
          }
        },
        L: () => {
          const d = pick([8, 10, 12]),
            a = rnd(2, d - 4),
            b = rnd(1, d - a - 1)
          const queda = d - a - b
          return {
            pregunta: `De ${d}/${d}, Ana comió ${a}/${d} y Luis ${b}/${d}. ¿Cuánto queda?`,
            torta: {
              partes: d,
              comieron: [
                ['Ana', a],
                ['Luis', b],
              ],
              pregunta: 'queda',
              cosa: 'pizza',
            },
            correcta: `${queda}/${d}`,
            ops: opciones(`${queda}/${d}`, [
              `${a + b}/${d}`,
              `${queda + 1}/${d}`,
              `${queda}/${2 * d}`,
            ]),
            pista: 'Primero suma lo que comieron, después quítalo del entero.',
            hablar: 'Cuánto queda de la pizza.',
          }
        },
      },
    },
  ],

  'mat-3-g-f0': [
    {
      clave: 'cuadri3',
      nombre: 'Detective de cuadriláteros',
      gen: {
        N: () => {
          const k = pick(['Cuadrado', 'Rectángulo', 'Rombo', 'Trapecio'])
          return {
            pregunta: '¿Cómo se llama?',
            visual: cuadri(k, pick([0, 0, 15, -15])),
            correcta: k,
            ops: mezclar(['Cuadrado', 'Rectángulo', 'Rombo', 'Trapecio']),
            pista: 'Rombo: 4 lados iguales inclinados. Trapecio: solo 2 lados paralelos.',
            hablar: '¿Cómo se llama?',
          }
        },
        P: () => {
          const c = pick([
            ['4 lados iguales y 4 ángulos rectos', 'Cuadrado'],
            ['Lados opuestos iguales y 4 ángulos rectos', 'Rectángulo'],
            ['4 lados iguales pero sin ángulos rectos', 'Rombo'],
            ['Solo 2 lados paralelos', 'Trapecio'],
            ['Es como un cuadrado estirado', 'Rectángulo'],
            ['Parece un cuadrado inclinado, como un diamante', 'Rombo'],
            ['Tiene 4 esquinas rectas y todos sus lados miden igual', 'Cuadrado'],
            ['Una base larga, una base corta y 2 lados inclinados', 'Trapecio'],
          ])
          return {
            pregunta: `${c[0]}. ¿Qué es?`,
            correcta: c[1],
            ops: mezclar(['Cuadrado', 'Rectángulo', 'Rombo', 'Trapecio']),
            largas: true,
            pista: 'Piensa en los lados y en las esquinas.',
            hablar: `${c[0]}. ¿Qué es?`,
          }
        },
        L: () => {
          const n = rnd(3, 8)
          const que = pick(['lados', 'vértices'])
          return {
            pregunta: `¿Cuántos ${que} tiene?`,
            visual: figura(n),
            correcta: n,
            ops: opciones(n, [n + 1, n - 1, n * 2]),
            pista: 'En un polígono, hay tantos vértices como lados.',
            hablar: `¿Cuántos ${que} tiene?`,
          }
        },
      },
    },
    {
      clave: 'cuerpos3',
      nombre: 'Caras, aristas y vértices',
      gen: {
        N: () => {
          const c = pick([
            ['cubo', 'caras', 6],
            ['cubo', 'vértices', 8],
            ['cubo', 'aristas', 12],
            ['prisma', 'caras', 6],
            ['pirámide', 'vértices', 5],
            ['pirámide', 'caras', 5],
          ])
          return {
            pregunta: `¿Cuántas ${c[1]} tiene ${c[0] === 'pirámide' ? 'la pirámide de base cuadrada' : `el ${c[0]}`}?`,
            visual: cuerpoSimple(c[0] === 'pirámide' ? 'piramide' : c[0]),
            correcta: c[2],
            ops: opciones(c[2], [c[2] + 1, c[2] - 1, c[2] + 2, c[2] - 2]),
            pista: 'Caras: las partes planas. Aristas: los bordes. Vértices: las puntas.',
            hablar: `¿Cuántas ${c[1]}?`,
          }
        },
        P: () => {
          const c = pick([
            ['Tiene 6 caras cuadradas iguales', 'Cubo'],
            ['Tiene una base y termina en punta', 'Pirámide'],
            ['Tiene 2 bases redondas', 'Cilindro'],
            ['No tiene caras planas', 'Esfera'],
            ['Tiene 6 caras rectangulares', 'Prisma'],
            ['Es como una pelota', 'Esfera'],
            ['Es como una lata de leche', 'Cilindro'],
            ['Es como un dado', 'Cubo'],
            ['Tiene 4 caras triangulares que se juntan en una punta', 'Pirámide'],
          ])
          return {
            pregunta: `${c[0]}. ¿Qué cuerpo es?`,
            correcta: c[1],
            ops: mezclar(
              mezclar(
                ['Cubo', 'Pirámide', 'Cilindro', 'Esfera', 'Prisma'].filter((x) => x !== c[1]),
              )
                .slice(0, 3)
                .concat(c[1]),
            ),
            pista: 'Imagina el objeto y tócalo con la mente.',
            hablar: `${c[0]}. ¿Qué cuerpo es?`,
          }
        },
        L: () => {
          const c = pick([
            ['🥫 lata', 'Rueda'],
            ['🎲 dado', 'No rueda'],
            ['⚽ pelota', 'Rueda'],
            ['📦 caja', 'No rueda'],
            ['🍦 cono', 'Rueda'],
            ['🔺 pirámide', 'No rueda'],
          ])
          return {
            pregunta: `${c[0]}: ¿rueda o no rueda?`,
            correcta: c[1],
            ops: ['Rueda', 'No rueda'],
            pista: 'Los cuerpos con partes curvas ruedan.',
            hablar: `${c[0]}, ¿rueda?`,
          }
        },
      },
    },
  ],

  'mat-3-g-f1': [
    {
      clave: 'estima3',
      nombre: '¿Cuánto mide más o menos?',
      gen: {
        N: () => {
          const c = pick([
            ['Un lápiz', '15 cm', ['15 m', '1 cm', '150 cm'], '✏️'],
            ['Una puerta', '2 m', ['2 cm', '20 m', '200 m'], '🚪'],
            ['Tu cuaderno', '30 cm', ['3 m', '3 cm', '300 cm'], '📓'],
            ['Una cancha de fútbol', '100 m', ['100 cm', '10 m', '1000 m'], '⚽'],
            ['Una hormiga', '5 mm', ['5 cm', '5 m', '50 cm'], '🐜'],
            ['Una cama', '2 m', ['20 cm', '20 m', '2 cm'], '🛏️'],
          ])
          return {
            pregunta: `${c[0]} mide más o menos…`,
            // Una imagen de referencia de lo que se mide (dueño, 15-11-2026).
            visual: c[3] ? `<div class="visual grande">${c[3]}</div>` : undefined,
            correcta: c[1],
            ops: mezclar([c[1], ...c[2]]),
            pista: 'Compáralo con tu mano: un palmo mide unos 15 cm.',
            hablar: `${c[0]} mide más o menos…`,
          }
        },
        P: () => {
          const pasos = rnd(4, 12)
          return {
            pregunta: `Un paso tuyo mide más o menos 50 cm. Del aula a la puerta hay ${pasos} pasos. ¿Cuánto mide más o menos?`,
            correcta: `${pasos * 50} cm`,
            ops: mezclar([
              `${pasos * 50} cm`,
              `${pasos} cm`,
              `${pasos * 5} cm`,
              `${pasos * 500} cm`,
            ]),
            pista: `${pasos} veces 50.`,
            hablar: 'Mide con pasos.',
          }
        },
        L: () => {
          const pasos = rnd(4, 18) * 2
          return {
            pregunta: `Dos pasos tuyos son más o menos 1 metro. Diste ${pasos} pasos. ¿Cuántos metros caminaste?`,
            correcta: pasos / 2,
            ops: opciones(pasos / 2, [pasos, pasos * 2, pasos / 2 + 1]),
            pista: 'Cada dos pasos, un metro.',
            hablar: `Diste ${pasos} pasos.`,
          }
        },
      },
    },
    {
      clave: 'ordenalong3',
      nombre: 'Ordena las medidas',
      gen: {
        N: () =>
          ordena({
            pregunta: 'De la más corta a la más larga.',
            buenos: distintos(4, 10, 99)
              .sort((a, b) => a - b)
              .map((v) => `${v} cm`),
            pista: 'Compara las decenas.',
          }),
        P: () => {
          const m = rnd(1, 3)
          const cs = distintos(2, 20, 90).sort((a, b) => a - b)
          return ordena({
            pregunta: 'De la más corta a la más larga.',
            buenos: [`${cs[0]} cm`, `${cs[1]} cm`, `${m} m`, `${m} m ${rnd(10, 90)} cm`],
            pista: '1 m = 100 cm: un metro es más largo que cualquier medida de menos de 100 cm.',
          })
        },
        L: () => {
          const a = rnd(1, 4)
          return ordena({
            pregunta: 'De la más larga a la más corta.',
            buenos: [`${a + 1} m`, `${a * 100 + 50} cm`, `${a} m`, `${rnd(50, 99)} cm`],
            pista: 'Pasa todo a centímetros: 1 m = 100 cm.',
          })
        },
      },
    },
  ],

  'mat-3-e-f0': [
    {
      clave: 'regla3',
      nombre: '¿Cuál es la regla?',
      gen: {
        N: reglaSerie([2, 3, 5], 1, 20),
        P: reglaSerie([4, 6, 10, 25], 10, 60),
        L: reglaSerie([7, 9, 15, 50], 20, 100),
      },
    },
    {
      clave: 'sigue3',
      nombre: 'Sigue la serie',
      gen: {
        N: continua([2, 3, 5], 1, 20),
        P: continua([4, 6, 10, 25], 10, 60),
        L: continua([7, 9, 15, 50], 20, 200),
      },
    },
  ],

  'mat-3-e-f1': [
    {
      clave: 'barras3',
      nombre: 'Barras de la feria',
      gen: {
        N: () => {
          const d = datosBarras(etiquetas(VERDURAS, 3), 2, 10)
          const c = pick(d)
          return {
            pregunta: `¿Cuántas bolsas de ${c[0].split(' ').slice(1).join(' ').toLowerCase()} se vendieron?`,
            visual: barras(d, 10, 2, 'Bolsas vendidas'),
            correcta: c[1],
            ops: opciones(c[1], d.map((x) => x[1]).concat([c[1] + 1, c[1] - 1])),
            pista: 'Mira hasta dónde llega la barra y lee el número de la izquierda.',
            hablar: '¿Cuántas bolsas?',
          }
        },
        P: () => {
          const d = datosBarras(etiquetas(VERDURAS, 4), 2, 10)
          const [x, y] = mezclar(d).slice(0, 2)
          const dif = Math.abs(x[1] - y[1])
          return {
            pregunta: `¿Cuántas más de ${(x[1] > y[1] ? x : y)[0].split(' ').slice(1).join(' ').toLowerCase()} que de ${(x[1] > y[1] ? y : x)[0].split(' ').slice(1).join(' ').toLowerCase()}?`,
            visual: barras(d, 10, 2, 'Bolsas vendidas'),
            correcta: dif,
            ops: opciones(dif, [dif + 1, dif + 2, x[1] + y[1], Math.max(dif - 1, 0)]),
            pista: 'Resta la barra baja de la barra alta.',
            hablar: '¿Cuántas más?',
          }
        },
        L: () => {
          const d = datosBarras(etiquetas(VERDURAS, 4), 2, 10)
          return ordena({
            pregunta: 'Ordena de la que más se vendió a la que menos.',
            visual: barras(d, 10, 2, 'Bolsas vendidas'),
            buenos: [...d].sort((a, b) => b[1] - a[1]).map((x) => x[0]),
            pista: 'Empieza por la barra más alta.',
          })
        },
      },
    },
    {
      clave: 'total3',
      nombre: 'Suma el gráfico',
      gen: {
        N: () => {
          const d = datosBarras(etiquetas(GRANJA, 3), 1, 6)
          const t = d.reduce((s, x) => s + x[1], 0)
          return {
            pregunta: '¿Cuántos animales hay en total?',
            visual: barras(d, 6, 1, 'Animales de la granja'),
            correcta: t,
            ops: opciones(t, [t + 1, t - 1, t + 2, d[0][1]]),
            pista: 'Lee cada barra y suma las tres.',
            hablar: '¿Cuántos animales en total?',
          }
        },
        P: () => {
          const d = datosBarras(etiquetas(GRANJA, 4), 2, 20).map((x) => [x[0], x[1] - (x[1] % 2)])
          if (new Set(d.map((x) => x[1])).size < 4) return V3['mat-3-e-f1'][1].gen.P()
          const t = d.reduce((s, x) => s + x[1], 0)
          return {
            pregunta: '¿Cuántos animales en total?',
            visual: barras(d, 20, 4, 'Animales de la granja'),
            correcta: t,
            ops: opciones(t, [t + 2, t - 2, t + 10, t - 10]),
            pista: 'Las rayitas van de 4 en 4: algunas barras quedan en el medio.',
            hablar: '¿Cuántos en total?',
          }
        },
        L: () => {
          const d = datosBarras(etiquetas(GRANJA, 3), 2, 10)
          const c = pick(d)
          return {
            pregunta: `Si vendieran la mitad de ${esFem(c[0]) ? 'las' : 'los'} ${nombreDe(c[0])}, ¿${esFem(c[0]) ? 'cuántas' : 'cuántos'} quedarían?`,
            visual: barras(d, 10, 2, 'Animales de la granja'),
            correcta: Math.floor(c[1] / 2) + (c[1] % 2),
            ops: opciones(Math.floor(c[1] / 2) + (c[1] % 2), [c[1], c[1] * 2, c[1] + 1, 1]),
            pista: 'Lee la barra y busca la mitad (si es impar, queda una más).',
            hablar: '¿Cuántas quedarían?',
          }
        },
      },
    },
  ],
}

// ══ 4.° ══════════════════════════════════════════════════════════════════════
const V4 = {
  'mat-4-n-f0': [
    {
      clave: 'por10',
      nombre: 'Por 10, por 100',
      gen: {
        N: () => {
          const n = rnd(2, 99),
            k = pick([10, 100])
          return {
            pregunta: `${n} × ${k} = ?`,
            correcta: n * k,
            ops: opciones(n * k, [n * k * 10, n + k, (n * k) / 10]),
            pista: `Multiplicar por ${k} es agregar ${k === 10 ? 'un cero' : 'dos ceros'}.`,
            hablar: `${n} por ${k}`,
          }
        },
        P: () => {
          const n = rnd(2, 99),
            k = pick([10, 100])
          return {
            pregunta: `${n * k} ÷ ${k} = ?`,
            correcta: n,
            ops: opciones(n, [n * 10, n + 1, n * k]),
            pista: `Dividir entre ${k} es quitar ${k === 10 ? 'un cero' : 'dos ceros'}.`,
            hablar: `${n * k} entre ${k}`,
          }
        },
        L: () => {
          const a = rnd(2, 9),
            b = rnd(2, 9),
            k = pick([10, 100])
          return {
            pregunta: `${a} × ${b * k} = ?`,
            correcta: a * b * k,
            ops: opciones(a * b * k, [a * b, a * b * k * 10, a + b * k, a * b * k + k]),
            pista: `Primero ${a} × ${b} y después agrega los ceros.`,
            hablar: `${a} por ${b * k}`,
          }
        },
      },
    },
    {
      clave: 'estima4',
      nombre: 'Calcula de cabeza',
      gen: {
        N: () => {
          const a = rnd(11, 49),
            b = rnd(2, 5)
          const ok = a * b
          return {
            pregunta: `${a} × ${b}: ¿cuál es el resultado?`,
            correcta: ok,
            ops: opciones(ok, [ok + 10, ok - 10, ok + b, a + b]),
            pista: `${a} = ${Math.floor(a / 10) * 10} + ${a % 10}. Multiplica cada parte por ${b} y suma.`,
            hablar: `${a} por ${b}`,
          }
        },
        P: () => {
          const a = rnd(21, 99),
            b = rnd(3, 9)
          const r = Math.round(a / 10) * 10 * b
          return {
            pregunta: `${a} × ${b} es más o menos…`,
            correcta: r,
            ops: opciones(r, [r * 10, r / 10, r + 100, a + b]),
            pista: `Redondea ${a} a ${Math.round(a / 10) * 10} y multiplica.`,
            hablar: `${a} por ${b}, más o menos`,
          }
        },
        L: () => {
          const a = rnd(101, 299),
            b = rnd(2, 4)
          return {
            pregunta: `${a} × ${b} = ?`,
            correcta: a * b,
            ops: opciones(a * b, [a * b + 100, a * b - 10, a + b, a * b + b]),
            pista: 'Centenas, decenas y unidades por separado; después suma.',
            hablar: `${a} por ${b}`,
          }
        },
      },
    },
    {
      clave: 'reparto4',
      nombre: 'Repartos justos',
      gen: {
        N: () => {
          const p = rnd(2, 9),
            c = rnd(11, 30)
          return {
            pregunta: `${p * c} cuadernos para ${p} cursos, igual para todos. ¿Cuántos a cada curso?`,
            correcta: c,
            ops: opciones(c, [c + 1, c - 1, c + 10, p]),
            pista: `${p * c} ÷ ${p}.`,
            hablar: 'Reparto de cuadernos.',
          }
        },
        P: () => {
          const p = rnd(3, 9),
            c = rnd(12, 60)
          return {
            pregunta: `${p * c} ÷ ${p} = ?`,
            correcta: c,
            ops: opciones(c, [c + 10, c - 1, c + 1, p * c - p]),
            pista: 'Divide primero las decenas y después las unidades.',
            hablar: `${p * c} entre ${p}`,
          }
        },
        L: () => {
          const p = rnd(3, 8),
            c = rnd(15, 40),
            [x] = elegir(1, { contables: true, precio: [1, 5] }),
            precio = precioDe(x, 2, 5)
          return {
            pregunta: `Una familia pagó Bs ${p * c * precio} por ${p * c} ${x.p}, a Bs ${precio} cada ${x.f ? 'una' : 'uno'}, y ${x.f ? 'las' : 'los'} repartió en ${p} bolsas iguales. ¿Cuánt${x.f ? 'as' : 'os'} ${x.p} por bolsa?`,
            correcta: c,
            ops: opciones(c, [c * precio, c + p, p * c, c - 1]),
            pista: `El precio no hace falta: reparte ${x.f ? 'las' : 'los'} ${x.p} en las bolsas.`,
            hablar: `${x.p} por bolsa.`,
          }
        },
      },
    },
  ],

  'mat-4-n-f1': [
    {
      clave: 'fracde4',
      nombre: 'La fracción de una cantidad',
      gen: {
        N: () => {
          const d = rnd(2, 5),
            k = rnd(2, 6)
          return {
            pregunta: `1/${d} de ${d * k} = ?`,
            // Repartidos en ${d} grupos iguales: una parte es un grupo.
            visual: grupos('🍬', d, k),
            correcta: k,
            ops: opciones(k, [d * k, k + 1, d, k * 2]),
            pista: `Reparte ${d * k} en ${d} partes iguales y toma una.`,
            hablar: `Un ${d}º de ${d * k}`,
          }
        },
        P: () => {
          const d = rnd(3, 6),
            n = rnd(2, d - 1),
            k = rnd(2, 8)
          return {
            pregunta: `${n}/${d} de ${d * k} = ?`,
            correcta: n * k,
            ops: opciones(n * k, [k, d * k, n * k + k, n + k]),
            pista: `Primero 1/${d} de ${d * k} = ${k}; después por ${n}.`,
            hablar: `${n} sobre ${d} de ${d * k}`,
          }
        },
        L: () => {
          const d = pick([3, 4, 5]),
            n = rnd(1, d - 1),
            k = rnd(4, 20)
          return {
            pregunta: `En un curso de ${d * k} estudiantes, ${n}/${d} son mujeres. ¿Cuántas mujeres hay?`,
            correcta: n * k,
            ops: opciones(n * k, [k, d * k - n * k, n * k + n, n * d]),
            pista: 'Divide entre el de abajo y multiplica por el de arriba.',
            hablar: 'Cuántas mujeres hay.',
          }
        },
      },
    },
    {
      clave: 'mulfr4',
      nombre: 'Multiplica fracciones',
      gen: {
        N: () => {
          const a = rnd(2, 5),
            d = rnd(3, 9),
            n = rnd(1, d - 1)
          return {
            pregunta: `${a} × ${n}/${d} = ?`,
            correcta: `${a * n}/${d}`,
            ops: opciones(`${a * n}/${d}`, [`${a * n}/${a * d}`, `${n}/${a * d}`, `${a + n}/${d}`]),
            pista: 'Multiplica solo el de arriba; el de abajo queda igual.',
            hablar: `${a} por ${n} sobre ${d}`,
          }
        },
        P: () => {
          const [a, b] = [rnd(1, 4), rnd(1, 4)],
            [c, d] = [rnd(a + 1, 7), rnd(b + 1, 7)]
          return {
            pregunta: `${a}/${c} × ${b}/${d} = ?`,
            correcta: `${a * b}/${c * d}`,
            ops: opciones(`${a * b}/${c * d}`, [
              `${a + b}/${c + d}`,
              `${a * d}/${c * b}`,
              `${a * b}/${c + d}`,
            ]),
            pista: 'Arriba por arriba, abajo por abajo.',
            hablar: `${a} sobre ${c} por ${b} sobre ${d}`,
          }
        },
        L: () => {
          const [a, b] = [rnd(1, 5), rnd(1, 5)],
            [c, d] = [rnd(a + 1, 8), rnd(b + 1, 8)]
          const ok = reducir(a * b, c * d)
          return {
            pregunta: `${a}/${c} × ${b}/${d} = ? (simplificada)`,
            correcta: ok,
            ops: opciones(
              ok,
              [`${a + b}/${c + d}`, `${a * d}/${c * b}`, `${a * b + 1}/${c * d}`].filter(
                (x) => x !== ok,
              ),
            ),
            pista: 'Multiplica y después divide arriba y abajo por el mismo número.',
            hablar: 'Multiplica y simplifica.',
          }
        },
      },
    },
    {
      clave: 'equi4',
      nombre: 'Fracciones gemelas',
      gen: {
        N: () => {
          const d = rnd(2, 5),
            n = rnd(1, d - 1),
            k = rnd(2, 4)
          return {
            pregunta: `${n}/${d} es lo mismo que…`,
            correcta: `${n * k}/${d * k}`,
            ops: opciones(`${n * k}/${d * k}`, [
              `${n + k}/${d + k}`,
              `${n * k}/${d}`,
              `${n}/${d * k}`,
            ]),
            pista: 'Multiplica arriba y abajo por el mismo número.',
            hablar: `${n} sobre ${d} es lo mismo que`,
          }
        },
        P: () => {
          const d = rnd(2, 6),
            n = rnd(1, d - 1),
            k = rnd(2, 5)
          return {
            pregunta: `${n}/${d} = ?/${d * k}`,
            correcta: n * k,
            ops: opciones(n * k, [n + k, n * k + 1, d * k - n, n]),
            pista: `¿Por cuánto se multiplicó el ${d}? Haz lo mismo arriba.`,
            hablar: 'Completa la fracción.',
          }
        },
        L: () => {
          const d = rnd(3, 6),
            n = rnd(1, d - 1),
            k = rnd(2, 5)
          return {
            pregunta: `Simplifica ${n * k}/${d * k}`,
            correcta: reducir(n * k, d * k),
            ops: opciones(reducir(n * k, d * k), [
              `${n * k}/${d}`,
              `${n}/${d * k}`,
              `${n + 1}/${d}`,
            ]),
            pista: 'Busca un número que divida arriba y abajo.',
            hablar: 'Simplifica.',
          }
        },
      },
    },
  ],

  'mat-4-g-f0': [
    {
      clave: 'triang4',
      nombre: 'Clasifica triángulos',
      gen: {
        N: () => {
          const c = pick([
            ['3 lados iguales', 'Equilátero'],
            ['2 lados iguales', 'Isósceles'],
            ['ningún lado igual', 'Escaleno'],
            ['todos sus lados de distinto largo', 'Escaleno'],
            ['solo dos lados del mismo largo', 'Isósceles'],
            ['los tres lados del mismo largo', 'Equilátero'],
          ])
          return {
            pregunta: `Un triángulo con ${c[0]} es…`,
            correcta: c[1],
            ops: mezclar(['Equilátero', 'Isósceles', 'Escaleno']),
            pista: 'Equi = igual: todos iguales. Isósceles: dos. Escaleno: ninguno.',
            hablar: `Un triángulo con ${c[0]}`,
          }
        },
        P: () => {
          const [a, b, c] = pick([
            [5, 5, 5],
            [6, 6, 4],
            [3, 4, 5],
            [7, 7, 7],
            [8, 5, 5],
            [6, 7, 9],
          ])
          const ok =
            a === b && b === c
              ? 'Equilátero'
              : a === b || b === c || a === c
                ? 'Isósceles'
                : 'Escaleno'
          return {
            pregunta: `Lados de ${a} cm, ${b} cm y ${c} cm. ¿Qué triángulo es?`,
            correcta: ok,
            ops: mezclar(['Equilátero', 'Isósceles', 'Escaleno']),
            pista: 'Mira cuántos lados se repiten.',
            hablar: `Lados ${a}, ${b} y ${c}`,
          }
        },
        L: () => {
          const c = pick([
            ['un ángulo recto', 'Rectángulo'],
            ['un ángulo de más de 90°', 'Obtusángulo'],
            ['los tres ángulos de menos de 90°', 'Acutángulo'],
            ['ángulos de 90°, 50° y 40°', 'Rectángulo'],
            ['ángulos de 120°, 30° y 30°', 'Obtusángulo'],
            ['ángulos de 60°, 60° y 60°', 'Acutángulo'],
            ['una esquina recta, como la de un cuaderno', 'Rectángulo'],
          ])
          return {
            pregunta: `Un triángulo con ${c[0]} es…`,
            correcta: c[1],
            ops: mezclar(['Rectángulo', 'Obtusángulo', 'Acutángulo']),
            pista: 'Recto = 90°, obtuso = más de 90°, agudo = menos de 90°.',
            hablar: `Un triángulo con ${c[0]}`,
          }
        },
      },
    },
    {
      clave: 'intruso4',
      nombre: 'El intruso',
      gen: {
        N: () => {
          const c = pick([
            [['Cuadrado', 'Rectángulo', 'Rombo'], 'Triángulo', 'los demás tienen 4 lados'],
            [['Cubo', 'Prisma', 'Pirámide'], 'Esfera', 'los demás tienen caras planas'],
            [['Triángulo', 'Pentágono', 'Hexágono'], 'Círculo', 'los demás tienen lados rectos'],
            [['Cilindro', 'Cono', 'Esfera'], 'Cubo', 'los demás tienen partes curvas'],
            [['Cuadrado', 'Triángulo', 'Círculo'], 'Cubo', 'los demás son planos'],
            [['Cubo', 'Cilindro', 'Cono'], 'Rombo', 'los demás son cuerpos que se pueden agarrar'],
            [['Pentágono', 'Hexágono', 'Octágono'], 'Esfera', 'los demás son polígonos'],
            [['Rectángulo', 'Cuadrado', 'Trapecio'], 'Cono', 'los demás son figuras planas'],
            [['Esfera', 'Cubo', 'Cilindro'], 'Hexágono', 'los demás son cuerpos'],
          ])
          return {
            pregunta: '¿Cuál no es de la misma familia?',
            correcta: c[1],
            ops: mezclar([...c[0], c[1]]),
            pista: `Pista: ${c[2]}.`,
            hablar: '¿Cuál no va?',
          }
        },
        P: () => {
          const c = pick([
            [['Equilátero', 'Isósceles', 'Escaleno'], 'Trapecio'],
            [['Rombo', 'Trapecio', 'Romboide'], 'Pentágono'],
            [['Pirámide', 'Cono'], 'Cubo'],
            [['Cubo', 'Prisma'], 'Cilindro'],
            [['Cuadrado', 'Rombo', 'Rectángulo'], 'Triángulo'],
            [['Cono', 'Cilindro', 'Esfera'], 'Prisma'],
            [['Rectángulo', 'Obtusángulo', 'Acutángulo'], 'Hexágono'],
          ])
          return {
            pregunta: '¿Cuál no va con los demás?',
            correcta: c[1],
            ops: mezclar([...c[0], c[1]]),
            pista: 'Piensa qué tienen en común los demás.',
            hablar: '¿Cuál no va?',
          }
        },
        L: () => {
          const ns = mezclar([3, 4, 5, 6, 7, 8]).slice(0, 4)
          const par = ns.filter((n) => n % 2 === 0)
          const ok = par.length === 1 ? par[0] : ns.filter((n) => n % 2)[0]
          if (par.length !== 1 && ns.filter((n) => n % 2).length !== 1)
            return V4['mat-4-g-f0'][1].gen.L()
          const nom = {
            3: 'Triángulo',
            4: 'Cuadrado',
            5: 'Pentágono',
            6: 'Hexágono',
            7: 'Heptágono',
            8: 'Octágono',
          }
          return {
            pregunta: '¿Cuál tiene un número de lados distinto (par o impar) a los demás?',
            correcta: nom[ok],
            ops: ns.map((n) => nom[n]),
            largas: true,
            pista: 'Cuenta los lados de cada uno: ¿par o impar?',
            hablar: '¿Cuál es distinto?',
          }
        },
      },
    },
  ],

  'mat-4-g-f1': [
    {
      clave: 'unidad4',
      nombre: '¿Con qué lo medimos?',
      gen: {
        N: () => {
          const c = pick([
            ['El agua de un balde', 'litros'],
            ['El peso de una bolsa de arroz', 'kilogramos'],
            ['El largo de una calle', 'metros'],
            ['El jarabe de una cucharita', 'mililitros'],
            ['El peso de una carta', 'gramos'],
            ['El viaje de La Paz a Oruro', 'kilómetros'],
          ])
          return {
            pregunta: `${c[0]}: ¿en qué lo medimos?`,
            correcta: c[1],
            ops: mezclar(
              mezclar(
                ['litros', 'kilogramos', 'metros', 'mililitros', 'gramos', 'kilómetros'].filter(
                  (x) => x !== c[1],
                ),
              )
                .slice(0, 3)
                .concat(c[1]),
            ),
            pista: 'Líquidos: litros. Peso: kilos o gramos. Largo: metros o kilómetros.',
            hablar: `${c[0]}, ¿en qué lo medimos?`,
          }
        },
        P: () => {
          const c = pick([
            ['Una bolsa de azúcar', '1 kg', ['1 g', '100 kg', '10 g'], '🛍️'],
            ['Una botella de refresco', '2 litros', ['2 ml', '20 litros', '200 litros'], '🍾'],
            ['Un elefante', '5000 kg', ['50 kg', '5 kg', '500 g'], '🐘'],
            ['Una manzana', '200 g', ['200 kg', '2 g', '20 kg'], '🍎'],
            ['Una taza de leche', '250 ml', ['250 litros', '25 litros', '2 ml'], '🥛'],
            ['Un perro mediano', '15 kg', ['15 g', '150 kg', '1 kg'], '🐕'],
            ['Un tanque de agua de casa', '500 litros', ['5 litros', '50 ml', '5 ml'], '🛢️'],
            ['Un pan', '60 g', ['60 kg', '6 kg', '600 kg'], '🥖'],
          ])
          return {
            pregunta: `${c[0]}, más o menos…`,
            visual: c[3] ? `<div class="visual grande">${c[3]}</div>` : undefined,
            correcta: c[1],
            ops: mezclar([c[1], ...c[2]]),
            pista: 'Imagina tenerlo en las manos.',
            hablar: `${c[0]}, más o menos`,
          }
        },
        L: () => {
          const kg = rnd(1, 9),
            g = rnd(1, 9) * 100
          return {
            pregunta: `${kg} kg y ${g} g, ¿cuántos gramos son?`,
            correcta: kg * 1000 + g,
            ops: opciones(kg * 1000 + g, [kg * 100 + g, kg + g, kg * 1000 + g * 10]),
            pista: '1 kg = 1000 g.',
            hablar: `${kg} kilos y ${g} gramos`,
          }
        },
      },
    },
    {
      clave: 'reloj4',
      nombre: 'El tiempo que pasa',
      gen: {
        N: () => {
          const h = rnd(7, 11),
            d = rnd(1, 4)
          return {
            pregunta: `La clase empieza a las ${h}:00 y dura ${d} hora${d > 1 ? 's' : ''}. ¿A qué hora termina?`,
            correcta: `${h + d}:00`,
            ops: mezclar([`${h + d}:00`, `${h + d + 1}:00`, `${h}:${d}0`, `${h + d - 1}:00`]),
            pista: `Cuenta ${d} horas desde las ${h}.`,
            hablar: '¿A qué hora termina?',
          }
        },
        P: () => {
          const h = rnd(8, 15),
            m = pick([15, 30, 45])
          return {
            pregunta: `Salimos a las ${h}:00 y llegamos ${m} minutos después. ¿A qué hora llegamos?`,
            correcta: `${h}:${m}`,
            ops: mezclar([`${h}:${m}`, `${h + 1}:${m}`, `${h}:${m + 10}`, `${h + 1}:00`]),
            pista: 'Los minutos se suman a las :00.',
            hablar: '¿A qué hora llegamos?',
          }
        },
        L: () => {
          const h = rnd(8, 14),
            m = pick([30, 45]),
            d = pick([30, 45])
          const tot = h * 60 + m + d
          const ok = `${Math.floor(tot / 60)}:${String(tot % 60).padStart(2, '0')}`
          return {
            pregunta: `Empieza a las ${h}:${m} y dura ${d} minutos. ¿A qué hora termina?`,
            correcta: ok,
            ops: opciones(ok, [
              `${h}:${m + d}`,
              `${h + 1}:${m}`,
              `${h + 1}:${String(((m + d) % 60) + 5).padStart(2, '0')}`,
            ]),
            pista: '60 minutos hacen una hora: lo que pasa de 60 es de la hora siguiente.',
            hablar: '¿A qué hora termina?',
          }
        },
      },
    },
  ],

  'mat-4-e-f0': [
    {
      clave: 'regla4',
      nombre: '¿Cuál es la regla?',
      gen: {
        N: reglaSerie([5, 10, 25], 10, 100),
        P: reglaSerie([12, 15, 20, 50], 20, 200),
        L: reglaSerie([25, 50, 100, 125], 100, 500),
      },
    },
    {
      clave: 'termino4',
      nombre: 'El que va en el lugar 10',
      gen: {
        N: () => {
          const k = rnd(2, 5),
            n = rnd(6, 10)
          return {
            tipo: 'serie',
            serie: [k, 2 * k, 3 * k, 4 * k, '…'],
            pregunta: `¿Qué número va en el lugar ${n}?`,
            correcta: n * k,
            ops: opciones(n * k, [(n + 1) * k, n + k, (n - 1) * k]),
            pista: `Es la tabla del ${k}: el lugar ${n} es ${n} × ${k}.`,
            hablar: `¿Qué número va en el lugar ${n}?`,
          }
        },
        P: () => {
          const k = rnd(2, 6),
            a = rnd(1, 9),
            n = rnd(8, 12)
          const t = a + (n - 1) * k
          return {
            tipo: 'serie',
            serie: [a, a + k, a + 2 * k, a + 3 * k, '…'],
            pregunta: `¿Qué número va en el lugar ${n}?`,
            correcta: t,
            ops: opciones(t, [t + k, t - k, a + n * k + 1, n * k]),
            pista: `Del primero al lugar ${n} hay ${n - 1} saltos de ${k}.`,
            hablar: `¿Lugar ${n}?`,
          }
        },
        L: () => {
          const k = rnd(3, 9),
            a = rnd(2, 20),
            n = rnd(15, 25)
          const t = a + (n - 1) * k
          return {
            tipo: 'serie',
            serie: [a, a + k, a + 2 * k, '…'],
            pregunta: `¿Qué número va en el lugar ${n}?`,
            correcta: t,
            ops: opciones(t, [t + k, t - k, a + n * k, n * k]),
            pista: `Primero + ${n - 1} veces ${k}.`,
            hablar: `¿Lugar ${n}?`,
          }
        },
      },
    },
  ],

  'mat-4-e-f1': [
    {
      clave: 'tabladoble4',
      nombre: 'La tabla de doble entrada',
      gen: {
        N: () => {
          const f = ['4.° A', '4.° B'],
            c = ['Mujeres', 'Varones']
          const v = [
            [rnd(8, 18), rnd(8, 18)],
            [rnd(8, 18), rnd(8, 18)],
          ]
          const i = rnd(0, 1),
            j = rnd(0, 1)
          return {
            pregunta: `¿Cuántos ${c[j].toLowerCase()} hay en ${f[i]}?`,
            visual: tablaDoble(f, c, v, 'Estudiantes'),
            correcta: v[i][j],
            ops: opciones(v[i][j], [v[1 - i][j], v[i][1 - j], v[i][j] + 1]),
            pista: 'Busca la fila del curso y baja por la columna.',
            hablar: 'Lee la tabla.',
          }
        },
        P: () => {
          const f = ['4.° A', '4.° B'],
            c = ['Mujeres', 'Varones']
          const v = [
            [rnd(8, 18), rnd(8, 18)],
            [rnd(8, 18), rnd(8, 18)],
          ]
          const i = rnd(0, 1)
          const t = v[i][0] + v[i][1]
          return {
            pregunta: `¿Cuántos estudiantes tiene ${f[i]}?`,
            visual: tablaDoble(f, c, v, 'Estudiantes'),
            correcta: t,
            ops: opciones(t, [v[1 - i][0] + v[1 - i][1], t + 1, v[i][0], t + 10]),
            pista: 'Suma las dos columnas de esa fila.',
            hablar: 'Total del curso.',
          }
        },
        L: () => {
          const f = ['4.° A', '4.° B', '4.° C'],
            c = ['Mujeres', 'Varones']
          const v = f.map(() => [rnd(8, 18), rnd(8, 18)])
          const j = rnd(0, 1)
          const t = v.reduce((s, x) => s + x[j], 0)
          return {
            pregunta: `¿Cuántos ${c[j].toLowerCase()} hay en total?`,
            visual: tablaDoble(f, c, v, 'Estudiantes'),
            correcta: t,
            ops: opciones(t, [t + 1, t - 1, t + 10, v[0][j] + v[1][j]]),
            pista: 'Suma toda la columna.',
            hablar: 'Total de la columna.',
          }
        },
      },
    },
    {
      clave: 'barras4',
      nombre: 'Barras de la escuela',
      gen: {
        N: () => {
          const d = datosBarras(etiquetas(TALLERES, 4), 2, 20).map((x) => [x[0], x[1] - (x[1] % 2)])
          if (new Set(d.map((x) => x[1])).size < 4) return V4['mat-4-e-f1'][1].gen.N()
          const mas = Math.random() < 0.5
          const ok = [...d].sort((a, b) => (mas ? b[1] - a[1] : a[1] - b[1]))[0][0]
          return {
            pregunta: `¿Qué taller tiene ${mas ? 'más' : 'menos'} inscritos?`,
            visual: barras(d, 20, 4, 'Inscritos por taller'),
            correcta: ok,
            ops: d.map((x) => x[0]),
            largas: true,
            pista: `La barra más ${mas ? 'alta' : 'baja'}.`,
            hablar: '¿Qué taller?',
          }
        },
        P: () => {
          const d = datosBarras(etiquetas(TALLERES, 3), 1, 10).map((x) => [x[0], x[1] * 2])
          const c = pick(d)
          return {
            pregunta: `¿Cuántos inscritos hay en ${c[0].split(' ').slice(1).join(' ').toLowerCase()}?`,
            visual: barras(d, 20, 4, 'Inscritos por taller'),
            correcta: c[1],
            ops: opciones(c[1], [c[1] + 2, c[1] - 2, c[1] + 4, c[1] / 2]),
            pista: 'Las rayitas van de 4 en 4: si queda en el medio, suma 2.',
            hablar: '¿Cuántos inscritos?',
          }
        },
        L: () => {
          const d = datosBarras(etiquetas(TALLERES, 4), 1, 10).map((x) => [x[0], x[1] * 2])
          const t = d.reduce((s, x) => s + x[1], 0)
          return {
            pregunta: '¿Cuántos inscritos hay en total?',
            visual: barras(d, 20, 4, 'Inscritos por taller'),
            correcta: t,
            ops: opciones(t, [t + 2, t - 2, t + 10, t / 2]),
            pista: 'Lee las cuatro barras y súmalas.',
            hablar: '¿Cuántos en total?',
          }
        },
      },
    },
  ],
}

// ══ 5.° ══════════════════════════════════════════════════════════════════════
const V5 = {
  'mat-5-n-f0': [
    {
      clave: 'jerarquia5',
      nombre: 'Primero lo primero',
      gen: {
        N: () => {
          const a = rnd(2, 20),
            b = rnd(2, 9),
            c = rnd(2, 9)
          return {
            pregunta: `${a} + ${b} × ${c} = ?`,
            correcta: a + b * c,
            ops: opciones(a + b * c, [(a + b) * c, a + b + c, a * b + c]),
            pista: 'Primero la multiplicación, después la suma.',
            hablar: `${a} más ${b} por ${c}`,
          }
        },
        P: () => {
          const a = rnd(2, 9),
            b = rnd(2, 9),
            c = rnd(2, 9)
          return {
            pregunta: `(${a} + ${b}) × ${c} = ?`,
            correcta: (a + b) * c,
            ops: opciones((a + b) * c, [a + b * c, a * c + b, a + b + c]),
            pista: 'Lo de los paréntesis va primero.',
            hablar: `${a} más ${b}, todo por ${c}`,
          }
        },
        L: () => {
          const b = rnd(2, 9),
            c = rnd(2, 6),
            d = rnd(2, 9),
            a = b * c + rnd(5, 30)
          return {
            pregunta: `${a} − ${b} × ${c} + ${d} = ?`,
            correcta: a - b * c + d,
            ops: opciones(a - b * c + d, [(a - b) * c + d, a - b * c - d, a - b * (c + d)]),
            pista: 'Multiplicación primero; después suma y resta de izquierda a derecha.',
            hablar: 'Respeta el orden.',
          }
        },
      },
    },
    {
      clave: 'pasos5',
      nombre: 'Ordena los pasos',
      gen: {
        N: () => {
          const a = rnd(2, 9),
            b = rnd(2, 9),
            c = rnd(2, 20),
            d = rnd(1, 9)
          return ordena({
            pregunta: `Para resolver ${c} + ${a} × ${b} + ${d}, toca los pasos en orden.`,
            buenos: [
              `${a} × ${b} = ${a * b}`,
              `${c} + ${a * b} = ${c + a * b}`,
              `${c + a * b} + ${d} = ${c + a * b + d}`,
            ],
            pista: 'Primero la multiplicación; después sumas de izquierda a derecha.',
          })
        },
        P: () => {
          const a = rnd(2, 9),
            b = rnd(2, 9),
            c = rnd(2, 6),
            d = rnd(1, 9)
          return ordena({
            pregunta: `Para resolver (${a} + ${b}) × ${c} − ${d}, toca los pasos en orden.`,
            buenos: [
              `${a} + ${b} = ${a + b}`,
              `${a + b} × ${c} = ${(a + b) * c}`,
              `${(a + b) * c} − ${d} = ${(a + b) * c - d}`,
            ],
            pista: 'Primero los paréntesis, después la multiplicación y al final la resta.',
          })
        },
        L: () => {
          const a = rnd(2, 9),
            b = rnd(2, 9),
            c = rnd(2, 5),
            d = rnd(2, 5)
          if (a * b === c * d) return V5['mat-5-n-f0'][1].gen.L()
          return ordena({
            pregunta: `Para resolver ${a} × ${b} + ${c} × ${d} − ${c}, toca los pasos en orden.`,
            buenos: [
              `${a} × ${b} = ${a * b}`,
              `${c} × ${d} = ${c * d}`,
              `${a * b} + ${c * d} = ${a * b + c * d}`,
              `${a * b + c * d} − ${c} = ${a * b + c * d - c}`,
            ],
            pista: 'Las multiplicaciones de izquierda a derecha; luego suma y resta en orden.',
          })
        },
      },
    },
    {
      clave: 'compras5',
      nombre: 'La lista del mercado',
      gen: {
        N: () => {
          const p = rnd(3, 9),
            k = rnd(2, 5),
            q = rnd(2, 9)
          return {
            pregunta: `${k} kilos de papa a Bs ${p} y un queso de Bs ${q}. ¿Cuánto pagas?`,
            correcta: `Bs ${k * p + q}`,
            ops: opciones(k * p + q, [k * (p + q), k + p + q, k * p]).map((v) => `Bs ${v}`),
            pista: `${k} × ${p} + ${q}.`,
            hablar: 'Cuánto pagas.',
          }
        },
        P: () => {
          const p = rnd(3, 9),
            k = rnd(2, 6),
            pago = 50
          if (k * p >= pago) return V5['mat-5-n-f0'][2].gen.P()
          return {
            pregunta: `Compras ${k} kilos de tomate a Bs ${p}. Pagas con Bs ${pago}. ¿Cuánto te devuelven?`,
            correcta: `Bs ${pago - k * p}`,
            ops: opciones(pago - k * p, [k * p, pago - p, pago - k - p]).map((v) => `Bs ${v}`),
            pista: `${pago} − ${k} × ${p}.`,
            hablar: 'El cambio.',
          }
        },
        L: () => {
          const a = rnd(2, 5),
            pa = rnd(4, 9),
            b = rnd(2, 4),
            pb = rnd(5, 12),
            pago = 100
          return {
            pregunta: `${a} kg de arroz a Bs ${pa} y ${b} litros de aceite a Bs ${pb}. Pagas con Bs ${pago}. ¿Cambio?`,
            correcta: `Bs ${pago - a * pa - b * pb}`,
            ops: opciones(pago - a * pa - b * pb, [
              a * pa + b * pb,
              pago - (a + b) * (pa + pb),
              pago - a * pa,
            ]).map((v) => `Bs ${v}`),
            pista: `${pago} − (${a} × ${pa} + ${b} × ${pb}).`,
            hablar: 'El cambio.',
          }
        },
      },
    },
  ],

  'mat-5-n-f1': [
    {
      clave: 'equi5',
      nombre: 'El mismo denominador',
      gen: {
        N: () => {
          const d1 = pick([2, 3, 4, 5, 6]),
            d2 = d1 * pick([2, 3, 4]),
            n1 = rnd(1, d1 - 1),
            n2 = rnd(1, d2 - 1)
          return {
            pregunta: `Para sumar ${n1}/${d1} + ${n2}/${d2}, ¿qué denominador común usas?`,
            correcta: d2,
            ops: opciones(d2, [d1 + d2, d1, d2 * 2, d1 * d2]),
            pista: `${d2} se puede dividir entre ${d1}.`,
            hablar: '¿Qué denominador común?',
          }
        },
        P: () => {
          const d1 = rnd(2, 5),
            d2 = rnd(2, 6)
          if (d1 === d2) return V5['mat-5-n-f1'][0].gen.P()
          const m = mcm(d1, d2)
          return {
            pregunta: `¿El denominador común más chico de ${d1} y ${d2}?`,
            correcta: m,
            ops: opciones(m, [d1 + d2, d1 * d2 === m ? m * 2 : d1 * d2, m + d1]),
            pista: `Busca el primer número que esté en la tabla del ${d1} y en la del ${d2}.`,
            hablar: 'El denominador común.',
          }
        },
        L: () => {
          const d1 = rnd(2, 5),
            d2 = rnd(2, 6),
            n1 = rnd(1, d1 - 1) || 1
          if (d1 === d2) return V5['mat-5-n-f1'][0].gen.L()
          const m = mcm(d1, d2)
          return {
            pregunta: `${n1}/${d1} = ?/${m}`,
            correcta: (n1 * m) / d1,
            ops: opciones((n1 * m) / d1, [n1 + m - d1, n1 * m, (n1 * m) / d1 + 1]),
            pista: `¿Por cuánto multiplicas ${d1} para llegar a ${m}? Lo mismo arriba.`,
            hablar: 'Completa.',
          }
        },
      },
    },
    {
      clave: 'sumafr5',
      nombre: 'Suma de tiras',
      gen: {
        N: () => {
          const d = pick([2, 3, 4]),
            k = pick([2, 3])
          const D = d * k
          const a = 1,
            b = rnd(1, D - k - 1)
          const ok = reducir(a * k + b, D)
          return {
            pregunta: `1/${d} + ${b}/${D} = ?`,
            visual: tira(D, k, b),
            correcta: ok,
            ops: opciones(
              ok,
              [`${1 + b}/${d + D}`, `${1 + b}/${D}`, `${k + b + 1}/${D}`].filter((x) => x !== ok),
            ),
            pista: `1/${d} es lo mismo que ${k}/${D}.`,
            hablar: 'Suma las fracciones.',
          }
        },
        P: () => {
          const d1 = rnd(2, 5),
            d2 = rnd(3, 8)
          if (d1 === d2 || mcm(d1, d2) > 24) return V5['mat-5-n-f1'][1].gen.P()
          const m = mcm(d1, d2)
          const a = rnd(1, d1 - 1),
            b = rnd(1, d2 - 1)
          const n = (a * m) / d1 + (b * m) / d2
          const ok = reducir(n, m)
          return {
            pregunta: `${a}/${d1} + ${b}/${d2} = ?`,
            correcta: ok,
            ops: opciones(
              ok,
              [`${a + b}/${d1 + d2}`, `${a + b}/${m}`, `${n + 1}/${m}`].filter((x) => x !== ok),
            ),
            pista: `Pasa las dos a ${m}-avos y suma.`,
            hablar: 'Suma.',
          }
        },
        L: () => {
          const d1 = rnd(2, 5),
            d2 = rnd(3, 8)
          if (d1 === d2 || mcm(d1, d2) > 24) return V5['mat-5-n-f1'][1].gen.L()
          const m = mcm(d1, d2)
          const resta = Math.random() < 0.5
          const a = m / d1,
            b = m / d2
          const n = resta ? Math.abs(a - b) : a + b
          if (n === 0) return V5['mat-5-n-f1'][1].gen.L()
          const [p, q] = a >= b ? [d1, d2] : [d2, d1]
          const ok = reducir(n, m)
          return {
            pregunta: resta ? `1/${p} − 1/${q} = ?` : `1/${d1} + 1/${d2} = ?`,
            correcta: ok,
            ops: opciones(
              ok,
              [`0/${m}`, `${n + 1}/${m}`, `1/${Math.abs(d1 - d2) || 1}`, `2/${d1 + d2}`].filter(
                (x) => x !== ok && x !== '0/' + m,
              ),
            ),
            pista: 'Mismo denominador primero; después suma o resta los de arriba.',
            hablar: 'Calcula.',
          }
        },
      },
    },
    {
      clave: 'compara5',
      nombre: '¿Cuál es más grande?',
      gen: {
        N: () => {
          const d1 = rnd(2, 8),
            d2 = rnd(2, 8)
          if (d1 === d2) return V5['mat-5-n-f1'][2].gen.N()
          return {
            pregunta: `¿Cuál es más grande: 1/${d1} o 1/${d2}?`,
            correcta: `1/${Math.min(d1, d2)}`,
            ops: [`1/${d1}`, `1/${d2}`],
            pista: 'Si repartes en menos partes, cada parte es más grande.',
            hablar: '¿Cuál es más grande?',
          }
        },
        P: () => {
          const fr = mezclar([
            [1, 2],
            [1, 3],
            [2, 3],
            [1, 4],
            [3, 4],
            [2, 5],
            [5, 6],
          ]).slice(0, 3)
          return ordena({
            pregunta: 'Ordena de la más chica a la más grande.',
            buenos: fr.sort((a, b) => a[0] / a[1] - b[0] / b[1]).map((x) => `${x[0]}/${x[1]}`),
            pista: 'Imagina cada fracción como un pedazo de torta.',
          })
        },
        L: () => {
          const fr = mezclar([
            [1, 2],
            [3, 8],
            [2, 3],
            [3, 4],
            [5, 6],
            [1, 5],
            [7, 10],
          ]).slice(0, 4)
          return ordena({
            pregunta: 'Ordena de la más grande a la más chica.',
            buenos: fr.sort((a, b) => b[0] / b[1] - a[0] / a[1]).map((x) => `${x[0]}/${x[1]}`),
            pista: 'Compara cada una con 1/2: ¿es más o menos que la mitad?',
          })
        },
      },
    },
  ],

  'mat-5-g-f0': [
    {
      clave: 'angulo5',
      nombre: 'Agudo, recto u obtuso',
      gen: {
        N: () => {
          // Cualquier abertura de 10° a 170° (antes 7 fijas); el recto sale más.
          const g = Math.random() < 0.25 ? 90 : rnd(2, 34) * 5
          const ok = g < 90 ? 'Agudo' : g === 90 ? 'Recto' : 'Obtuso'
          return {
            pregunta: '¿Qué ángulo es?',
            visual: angulo(g),
            correcta: ok,
            ops: ['Agudo', 'Recto', 'Obtuso'],
            pista: 'Compáralo con la esquina de un cuaderno (recto).',
            hablar: '¿Qué ángulo es?',
          }
        },
        P: () => {
          const g = Math.random() < 0.3 ? pick([90, 180]) : rnd(1, 35) * 5
          const ok = g < 90 ? 'Agudo' : g === 90 ? 'Recto' : g === 180 ? 'Llano' : 'Obtuso'
          return {
            pregunta: `Un ángulo de ${g}° es…`,
            correcta: ok,
            ops: ['Agudo', 'Recto', 'Obtuso', 'Llano'],
            pista: 'Menos de 90 agudo, 90 recto, entre 90 y 180 obtuso, 180 llano.',
            hablar: `${g} grados es`,
          }
        },
        L: () => {
          const a = rnd(2, 17) * 5
          const r = Math.random() < 0.5
          const ok = (r ? 90 : 180) - a
          return {
            pregunta: `Dos ángulos juntos forman uno ${r ? 'recto (90°)' : 'llano (180°)'}. Uno mide ${a}°. ¿Cuánto mide el otro?`,
            correcta: `${ok}°`,
            ops: opciones(`${ok}°`, [`${(r ? 180 : 90) - a}°`, `${a}°`, `${ok + 10}°`]),
            pista: `${r ? 90 : 180} − ${a}.`,
            hablar: '¿Cuánto mide el otro?',
          }
        },
      },
    },
    {
      clave: 'ciudad5',
      nombre: 'Rectas en la ciudad',
      gen: {
        N: () => {
          const t = pick(['paralelas', 'perpendiculares', 'secantes'])
          return {
            pregunta: '¿Cómo son estas rectas?',
            visual: rectas(t, rnd(-30, 30)),
            correcta: t[0].toUpperCase() + t.slice(1),
            ops: ['Paralelas', 'Perpendiculares', 'Secantes'],
            pista: 'Paralelas nunca se cruzan; perpendiculares forman una esquina recta.',
            hablar: '¿Cómo son estas rectas?',
          }
        },
        P: () => {
          const c = pick([
            ['Los rieles del tren', 'Paralelas'],
            ['Las líneas de un cuaderno', 'Paralelas'],
            ['La esquina de una puerta', 'Perpendiculares'],
            ['Los bordes de una hoja que se juntan', 'Perpendiculares'],
            ['Las agujas de una tijera abierta', 'Secantes'],
            ['Dos calles que se cruzan en diagonal', 'Secantes'],
            ['Los dos cables del teleférico', 'Paralelas'],
            ['Las cuerdas de una guitarra o un charango', 'Paralelas'],
            ['La pata de la mesa y el piso', 'Perpendiculares'],
            ['Las líneas de la cancha a los lados del arco', 'Paralelas'],
            ['Las dos agujas del reloj a las 3 en punto', 'Perpendiculares'],
            ['Las dos agujas del reloj a la 1 en punto', 'Secantes'],
            ['Los escalones de una escalera', 'Paralelas'],
            ['El borde de la pizarra y la pared del costado', 'Perpendiculares'],
            ['Las dos ramas de la letra V', 'Secantes'],
            ['Las dos rayas del signo =', 'Paralelas'],
            ['Las dos rayas del signo +', 'Perpendiculares'],
            ['Las dos rayas de la letra X', 'Secantes'],
          ])
          return {
            pregunta: `${c[0]}: ¿qué rectas forman?`,
            correcta: c[1],
            ops: ['Paralelas', 'Perpendiculares', 'Secantes'],
            pista: 'Imagina que las líneas siguen y siguen.',
            hablar: `${c[0]}. ¿Qué rectas forman?`,
          }
        },
        L: () => {
          const c = pick([
            ['Dos rectas se cortan formando un ángulo de 90°.', 'Perpendiculares'],
            ['Dos rectas nunca se cortan y siempre están a la misma distancia.', 'Paralelas'],
            ['Dos rectas se cortan formando un ángulo de 40°.', 'Secantes'],
            ['Una calle forma una L perfecta con otra.', 'Perpendiculares'],
            ['Las dos orillas de una carretera recta.', 'Paralelas'],
            ['Dos caminos se cruzan formando una X inclinada.', 'Secantes'],
            ['Un poste parado sobre el piso plano.', 'Perpendiculares'],
          ])
          return {
            pregunta: c[0],
            correcta: c[1],
            ops: ['Paralelas', 'Perpendiculares', 'Secantes'],
            pista: 'Las perpendiculares también son secantes, pero con 90° exactos.',
            hablar: c[0],
          }
        },
      },
    },
  ],

  'mat-5-g-f1': [
    {
      clave: 'convierte5',
      nombre: 'La escalera de unidades',
      gen: {
        N: () => {
          const c = pick([
            ['m', 'cm', 100],
            ['kg', 'g', 1000],
            ['l', 'ml', 1000],
            ['km', 'm', 1000],
            ['cm', 'mm', 10],
          ])
          const n = rnd(2, 9)
          return {
            pregunta: `${n} ${c[0]} = ? ${c[1]}`,
            correcta: n * c[2],
            ops: opciones(n * c[2], [n * c[2] * 10, (n * c[2]) / 10, n + c[2]]),
            pista: `1 ${c[0]} = ${c[2]} ${c[1]}.`,
            hablar: `${n} ${c[0]} a ${c[1]}`,
          }
        },
        P: () => {
          const c = pick([
            ['cm', 'm', 100],
            ['g', 'kg', 1000],
            ['ml', 'l', 1000],
            ['m', 'km', 1000],
          ])
          const n = rnd(2, 9) * c[2]
          return {
            pregunta: `${n} ${c[0]} = ? ${c[1]}`,
            correcta: coma(n / c[2]),
            ops: opciones(n / c[2], [n / c[2] / 10, (n / c[2]) * 10, n]).map(coma),
            pista: `${c[2]} ${c[0]} hacen 1 ${c[1]}.`,
            hablar: `${n} ${c[0]} a ${c[1]}`,
          }
        },
        L: () => {
          const c = pick([
            ['m', 'cm', 100],
            ['kg', 'g', 1000],
            ['l', 'ml', 1000],
          ])
          const n = rnd(1, 9) + pick([0.5, 0.25])
          return {
            pregunta: `${coma(n)} ${c[0]} = ? ${c[1]}`,
            correcta: n * c[2],
            ops: opciones(n * c[2], [Math.floor(n) * c[2], n * c[2] * 10, n * c[2] + c[2]]),
            pista: `Medio ${c[0]} son ${c[2] / 2} ${c[1]}.`,
            hablar: `${coma(n)} ${c[0]} a ${c[1]}`,
          }
        },
      },
    },
    {
      clave: 'ordenaunid5',
      nombre: 'Ordena con distintas unidades',
      gen: {
        N: () => {
          const a = rnd(1, 3)
          return ordena({
            pregunta: 'De la más liviana a la más pesada.',
            buenos: [`${rnd(100, 400)} g`, `${rnd(500, 900)} g`, `${a} kg`, `${a + 1} kg`],
            pista: '1 kg = 1000 g.',
          })
        },
        P: () => {
          const a = rnd(1, 4)
          return ordena({
            pregunta: 'De la que tiene menos a la que tiene más.',
            buenos: [
              `${rnd(100, 400)} ml`,
              `${rnd(500, 950)} ml`,
              `${a} l`,
              `${a * 1000 + 500} ml`,
            ],
            pista: '1 litro = 1000 ml.',
          })
        },
        L: () => {
          const a = rnd(1, 3)
          return ordena({
            pregunta: 'De la más corta a la más larga.',
            buenos: [
              `${rnd(20, 90)} cm`,
              `${a} m`,
              `${a * 100 + 50} cm`,
              `${a + 1} m`,
              `${(a + 2) * 1000} mm`,
            ],
            pista: 'Pasa todo a centímetros.',
          })
        },
      },
    },
  ],

  'mat-5-e-f0': [
    {
      clave: 'regla5',
      nombre: '¿Cuál es la regla?',
      gen: {
        N: reglaSerie([5, 25, 50], 10, 100),
        P: reglaSerie([11, 15, 75, 125], 50, 300),
        L: reglaSerie([99, 101, 250, 500], 100, 1000),
      },
    },
    {
      clave: 'doble5',
      nombre: 'Series que se multiplican',
      gen: {
        N: () => {
          const a = rnd(1, 9),
            k = pick([2, 2, 3]),
            h = rnd(1, 4)
          const s = [a, a * k, a * k * k, a * k ** 3, a * k ** 4]
          return {
            tipo: 'serie',
            serie: s.map((v, i) => (i === h ? '?' : v)),
            pregunta: '¿Qué número falta?',
            correcta: s[h],
            ops: opciones(s[h], [s[h] + a, s[h - 1] + s[h - 1] / 2, s[h] * k]),
            pista:
              k === 2
                ? 'Cada número es el doble del anterior.'
                : 'Cada número es el triple del anterior.',
            hablar: '¿Qué sigue?',
          }
        },
        P: () => {
          const a = rnd(1, 6),
            k = pick([2, 3, 4, 5])
          const s = [a, a * k, a * k * k, a * k ** 3]
          return {
            tipo: 'serie',
            serie: s,
            pregunta: '¿Cuál es la regla?',
            correcta: `Multiplicar por ${k}`,
            ops: [
              `Multiplicar por ${k}`,
              `Sumar ${a * k - a}`,
              `Multiplicar por ${k + 1}`,
              'Sumar 2',
            ].filter((x, i, arr) => arr.indexOf(x) === i),
            pista: 'Divide un número entre el anterior.',
            hablar: '¿Cuál es la regla?',
          }
        },
        L: () => {
          const a = rnd(4, 40) * 32,
            s = [a, a / 2, a / 4]
          return ordena({
            pregunta: `${s.join(', ')}… Toca en orden los tres que siguen.`,
            buenos: [a / 8, a / 16, a / 32].map(String),
            pista: 'Cada número es la mitad del anterior.',
          })
        },
      },
    },
  ],

  'mat-5-e-f1': [
    {
      clave: 'barras5',
      nombre: 'Compara las barras',
      gen: {
        N: () => {
          const d = datosBarras(etiquetas(FRUTAS, 4), 2, 10).map((x) => [x[0], x[1] * 5])
          const [x, y] = mezclar(d).slice(0, 2)
          const dif = Math.abs(x[1] - y[1])
          return {
            pregunta: `¿Cuántos kilos más de ${(x[1] > y[1] ? x : y)[0].split(' ').slice(1).join(' ').toLowerCase()} que de ${(x[1] > y[1] ? y : x)[0].split(' ').slice(1).join(' ').toLowerCase()}?`,
            visual: barras(d, 50, 10, 'Kilos vendidos'),
            correcta: dif,
            ops: opciones(dif, [dif + 5, dif + 10, x[1] + y[1], dif - 5]),
            pista: 'Resta las dos barras.',
            hablar: '¿Cuántos kilos más?',
          }
        },
        P: () => {
          const d = datosBarras(etiquetas(FRUTAS, 3), 2, 10).map((x) => [x[0], x[1] * 5])
          const c = pick(d)
          return {
            pregunta: `Si el kilo de ${c[0].split(' ').slice(1).join(' ').toLowerCase()} cuesta Bs 6, ¿cuánto se ganó?`,
            visual: barras(d, 50, 10, 'Kilos vendidos'),
            correcta: `Bs ${c[1] * 6}`,
            ops: opciones(c[1] * 6, [c[1] + 6, c[1] * 5, c[1] * 6 + 6]).map((v) => `Bs ${v}`),
            pista: 'Lee la barra y multiplica por 6.',
            hablar: '¿Cuánto se ganó?',
          }
        },
        L: () => {
          const d = datosBarras(etiquetas(FRUTAS, 4), 2, 10).map((x) => [x[0], x[1] * 5])
          const t = d.reduce((s, x) => s + x[1], 0)
          if (t % 4) return V5['mat-5-e-f1'][0].gen.L()
          return {
            pregunta: '¿Cuál es el promedio de kilos por fruta?',
            visual: barras(d, 50, 10, 'Kilos vendidos'),
            correcta: t / 4,
            ops: opciones(t / 4, [t, t / 2, t / 4 + 5, t / 4 - 5]),
            pista: 'Suma todas las barras y divide entre 4.',
            hablar: '¿Cuál es el promedio?',
          }
        },
      },
    },
    {
      clave: 'tabla5',
      nombre: 'Tabla de la tienda',
      gen: {
        N: () => {
          const d = tablaDatos(['Enero', 'Febrero', 'Marzo', 'Abril'], 20, 90)
          const mas = Math.random() < 0.5
          const ok = [...d].sort((a, b) => (mas ? b[1] - a[1] : a[1] - b[1]))[0][0]
          return {
            pregunta: `¿En qué mes se vendió ${mas ? 'más' : 'menos'}?`,
            visual: tablaHtml(d, 'Ventas de la tienda', 'Mes', 'Bs'),
            correcta: ok,
            ops: d.map((x) => x[0]),
            pista: `Busca el número ${mas ? 'más grande' : 'más chico'}.`,
            hablar: '¿En qué mes?',
          }
        },
        P: () => {
          const d = tablaDatos(['Enero', 'Febrero', 'Marzo'], 20, 90)
          const t = d.reduce((s, x) => s + x[1], 0)
          return {
            pregunta: '¿Cuánto se vendió en los tres meses?',
            visual: tablaHtml(d, 'Ventas de la tienda', 'Mes', 'Bs'),
            correcta: `Bs ${t}`,
            ops: opciones(t, [t + 10, t - 10, t + 1, d[0][1] + d[1][1]]).map((v) => `Bs ${v}`),
            pista: 'Suma la columna de Bs.',
            hablar: '¿Cuánto en total?',
          }
        },
        L: () => {
          const d = tablaDatos(['Enero', 'Febrero', 'Marzo', 'Abril'], 20, 90)
          return ordena({
            pregunta: 'Ordena los meses de más venta a menos venta.',
            visual: tablaHtml(d, 'Ventas de la tienda', 'Mes', 'Bs'),
            buenos: [...d].sort((a, b) => b[1] - a[1]).map((x) => x[0]),
            pista: 'Del número más grande al más chico.',
          })
        },
      },
    },
  ],
}

// ══ 6.° ══════════════════════════════════════════════════════════════════════
const V6 = {
  'mat-6-n-f0': [
    {
      clave: 'decimales6',
      nombre: 'Decimales en la tienda',
      gen: {
        N: () => {
          const a = rnd(10, 90) / 10,
            b = rnd(10, 90) / 10
          return {
            pregunta: `Un cuaderno a ${bs(a)} y un lápiz a ${bs(b)}. ¿Cuánto pagas?`,
            correcta: bs(a + b),
            ops: opciones(bs(a + b), [bs(a + b + 1), bs(a + b - 0.1), bs(a + b + 0.1)]),
            pista: 'Suma los centavos con los centavos y los bolivianos con los bolivianos.',
            hablar: 'Cuánto pagas.',
          }
        },
        P: () => {
          const p = rnd(15, 45) / 10,
            k = rnd(2, 5),
            [x] = elegirPara([p], { contables: true })
          return {
            pregunta: `${k} ${x.p} a ${bs(p)} cada ${x.f ? 'una' : 'uno'}. ¿Cuánto pagas?`,
            correcta: bs(p * k),
            ops: opciones(bs(p * k), [bs(p * k + p), bs(p + k), bs(p * k - 0.5)]),
            pista: `${coma(p)} × ${k}.`,
            hablar: 'Cuánto pagas.',
          }
        },
        L: () => {
          const p = rnd(15, 45) / 10,
            k = rnd(2, 6),
            // Se paga con un billete que alcance: el cambio nunca sale negativo.
            pago = pick([20, 50].filter((v) => v > p * k)),
            [x] = elegirPara([p])
          return {
            pregunta: `${k} ${x.p} a ${bs(p)}. Pagas con Bs ${pago}. ¿Cambio?`,
            correcta: bs(pago - p * k),
            ops: opciones(bs(pago - p * k), [bs(p * k), bs(pago - p), bs(pago - p * k + 1)]),
            pista: `${pago} − ${coma(p)} × ${k}.`,
            hablar: 'El cambio.',
          }
        },
      },
    },
    {
      clave: 'fracdec6',
      nombre: 'Fracción, decimal y porcentaje',
      gen: {
        N: () => {
          // 18-11-2026: antes eran 6 fracciones fijas; ahora cualquiera con
          // denominador que da decimal exacto (2, 4, 5, 10, 20, 25, 50).
          const d = pick([2, 4, 5, 10, 20, 25, 50])
          const n = rnd(1, d - 1)
          const ok = coma(n / d)
          return {
            pregunta: `${n}/${d} es igual a…`,
            correcta: ok,
            ops: opciones(ok, [
              coma((n * 10) / d),
              coma(n / d / 10),
              `${n},${d}`,
              coma(Math.round((n / d + 0.1) * 100) / 100),
            ]),
            pista: `Divide ${n} entre ${d}. Truco: busca una fracción igual con 10 o 100 abajo.`,
            hablar: `${n} sobre ${d} es igual a`,
          }
        },
        P: () => {
          const c = rnd(1, 99)
          const dec = coma(c / 100)
          const desde = pick(['dec', 'frac'])
          const pregunta = desde === 'dec' ? `${dec} es igual a…` : `${c}/100 es igual a…`
          return {
            pregunta,
            correcta: `${c} %`,
            ops: opciones(`${c} %`, [coma(c / 10) + ' %', `${c * 10} %`, dec + ' %']),
            pista: 'Porcentaje es «de cada 100»: multiplica el decimal por 100.',
            hablar: pregunta,
          }
        },
        L: () => {
          const p = pick([10, 20, 25, 50, 75]),
            n = rnd(1, 9) * 20
          return {
            pregunta: `El ${p} % de ${n} = ?`,
            correcta: (p * n) / 100,
            ops: opciones((p * n) / 100, [p + n, (p * n) / 10, (p * n) / 100 + 10, n - p]),
            pista: caminoDe(p, n),
            ...ayudaPorcentaje(p, n),
            errores: erroresPorcentaje(p, n, 'parte'),
            hablar: `El ${p} por ciento de ${n}`,
          }
        },
      },
    },
    {
      // 19-11-2026 (dueño: «un apoyo coherente para solucionar porcentajes»):
      // un camino de a poco. 🌱 mitad, cuarta y 10 %; 🌿 de 10 en 10 y 75 %;
      // ⭐ descuentos, donde además hay que restar. Siempre con la cuadrícula.
      clave: 'porc6',
      nombre: 'Ofertas y porcentajes',
      gen: {
        N: () => {
          const p = pick([50, 25, 10]),
            n = rnd(2, 12) * 20
          const pregunta = `En la tienda había ${n} cuadernos y se vendió el ${p} %. ¿Cuántos cuadernos se vendieron?`
          return {
            pregunta,
            visual: `<div class="visual grande">📒</div>`,
            correcta: (p * n) / 100,
            ops: opciones((p * n) / 100, [n - p, p, (p * n) / 10, (p * n) / 100 + 10]),
            pista: caminoDe(p, n),
            ...ayudaPorcentaje(p, n),
            errores: erroresPorcentaje(p, n, 'parte'),
            hablar: `Había ${n} cuadernos y se vendió el ${p} por ciento. ¿Cuántos se vendieron?`,
          }
        },
        P: () => {
          const p = pick([20, 30, 40, 60, 75, 5]),
            n = rnd(2, 10) * 20
          const r = (p * n) / 100
          return {
            pregunta: `De ${n} estudiantes, el ${p} % vino en micro. ¿Cuántos vinieron en micro?`,
            visual: `<div class="visual grande">🚌</div>`,
            correcta: r,
            ops: opciones(r, [n - p, (p * n) / 10, r + n / 10, p]),
            pista: caminoDe(p, n),
            ...ayudaPorcentaje(p, n),
            errores: erroresPorcentaje(p, n, 'parte'),
            hablar: `De ${n} estudiantes, el ${p} por ciento vino en micro. ¿Cuántos son?`,
          }
        },
        L: () => {
          const p = pick([10, 20, 25, 30, 50]),
            precio = rnd(4, 20) * 10,
            cosa = pick(['Una chompa', 'Un par de zapatillas', 'Una mochila', 'Una pelota'])
          const pago = precio - (precio * p) / 100
          return {
            pregunta: `${cosa} cuesta ${bs(precio)} y tiene ${p} % de descuento. ¿Cuánto pagas?`,
            visual: `<div class="visual grande">🏷️</div>`,
            correcta: bs(pago),
            ops: opciones(bs(pago), [
              bs((precio * p) / 100),
              bs(precio > p ? precio - p : precio + p),
              bs(precio),
            ]),
            pista: `${caminoDe(p, precio)} Ese es el descuento: réstalo del precio.`,
            ...ayudaPorcentaje(p, precio, 'descuento'),
            errores: erroresPorcentaje(p, precio, 'descuento', bs),
            hablar: `${cosa} cuesta ${precio} bolivianos con ${p} por ciento de descuento. ¿Cuánto pagas?`,
          }
        },
      },
    },
    {
      clave: 'ordenadec6',
      nombre: 'Ordena decimales',
      gen: {
        N: () =>
          ordena({
            pregunta: 'De menor a mayor.',
            buenos: distintos(4, 10, 99)
              .sort((a, b) => a - b)
              .map((v) => coma(v / 10)),
            pista: 'Compara primero la parte entera y después los décimos.',
          }),
        P: () => {
          const e = rnd(1, 5)
          return ordena({
            pregunta: 'De menor a mayor.',
            buenos: [`${e},05`, `${e},2`, `${e},35`, `${e},5`],
            pista: '0,5 es lo mismo que 0,50: es más que 0,35.',
          })
        },
        L: () => {
          const e = rnd(1, 5)
          return ordena({
            pregunta: 'De mayor a menor.',
            buenos: [`${e + 1}`, `${e},9`, `${e},75`, `${e},125`, `${e}`],
            pista: 'Iguala la cantidad de decimales con ceros y compara.',
          })
        },
      },
    },
  ],

  'mat-6-n-f1': [
    {
      clave: 'termo6',
      nombre: 'Sube y baja el termómetro',
      gen: {
        N: () => {
          const t = rnd(-8, 20)
          return {
            pregunta: '¿Qué temperatura marca?',
            visual: termometro(t),
            correcta: `${ent(t)} °C`,
            ops: opciones(
              `${ent(t)} °C`,
              [`${ent(-t)} °C`, `${ent(t + 1)} °C`, `${ent(t - 1)} °C`].filter(
                (x) => x !== `${ent(t)} °C`,
              ),
            ),
            pista: 'Debajo del 0 los números llevan signo menos.',
            hablar: '¿Qué temperatura marca?',
          }
        },
        P: () => {
          const t = rnd(-5, 10),
            c = rnd(3, 9),
            baja = Math.random() < 0.5
          const f = baja ? t - c : t + c
          return {
            pregunta: `Hacía ${ent(t)} °C y ${baja ? 'bajó' : 'subió'} ${c} grados. ¿Cuánto hace ahora?`,
            visual: termometro(t, [f]),
            correcta: `${ent(f)} °C`,
            ops: opciones(
              `${ent(f)} °C`,
              [`${ent(baja ? t + c : t - c)} °C`, `${ent(-f)} °C`, `${ent(f + 1)} °C`].filter(
                (x) => x !== `${ent(f)} °C`,
              ),
            ),
            pista: baja
              ? 'Bajar es ir hacia abajo, hacia los negativos.'
              : 'Subir es ir hacia arriba.',
            hablar: '¿Cuánto hace ahora?',
          }
        },
        L: () => {
          const a = rnd(-9, -1),
            b = rnd(1, 15)
          return {
            pregunta: `En Potosí la mínima fue ${ent(a)} °C y la máxima ${ent(b)} °C. ¿Cuántos grados de diferencia?`,
            correcta: b - a,
            ops: opciones(b - a, [b + a, b - a + 1, b, -a]),
            pista: `De ${ent(a)} a 0 hay ${-a} grados; de 0 a ${b}, ${b}.`,
            hablar: '¿Cuántos grados de diferencia?',
          }
        },
      },
    },
    {
      clave: 'ordenaent6',
      nombre: 'Ordena los enteros',
      gen: {
        N: () =>
          ordena({
            pregunta: 'De menor a mayor.',
            buenos: distintos(4, -9, 9)
              .sort((a, b) => a - b)
              .map(ent),
            pista: 'Los negativos son menores que el cero; −8 es menor que −2.',
          }),
        P: () =>
          ordena({
            pregunta: 'De mayor a menor.',
            buenos: distintos(4, -20, 20)
              .sort((a, b) => b - a)
              .map(ent),
            pista: 'Imagina la recta numérica: más a la derecha, más grande.',
          }),
        L: () =>
          ordena({
            pregunta: 'De menor a mayor.',
            buenos: distintos(5, -30, 30)
              .sort((a, b) => a - b)
              .map(ent),
            pista: 'Entre dos negativos, es menor el que está más lejos del cero.',
          }),
      },
    },
    {
      clave: 'cuenta6',
      nombre: 'Ganancias y deudas',
      gen: {
        N: () => {
          const a = rnd(2, 15),
            b = rnd(2, 15)
          return {
            pregunta: `Tenía Bs ${a} y gasté Bs ${a + b}. ¿Cómo quedo?`,
            correcta: ent(-b),
            ops: opciones(ent(-b), [ent(b), ent(-(a + b)), ent(-b + 1)]),
            pista: 'Si gastas más de lo que tienes, quedas debiendo: número negativo.',
            hablar: '¿Cómo quedo?',
          }
        },
        P: () => {
          const a = rnd(-15, 15),
            b = rnd(-15, 15)
          const ok = a + b
          return {
            pregunta: `(${ent(a)}) + (${ent(b)}) = ?`,
            correcta: ent(ok),
            ops: opciones(
              ent(ok),
              [ent(-ok), ent(a - b), ent(ok + 1)].filter((x) => x !== ent(ok)),
            ),
            pista:
              'Mismo signo: se suman. Distinto signo: se restan y gana el signo del más grande.',
            hablar: 'Suma de enteros.',
          }
        },
        L: () => {
          const a = rnd(-15, 15),
            b = rnd(-15, 15)
          const ok = a - b
          return {
            pregunta: `(${ent(a)}) − (${ent(b)}) = ?`,
            correcta: ent(ok),
            ops: opciones(
              ent(ok),
              [ent(a + b), ent(-ok), ent(ok - 1)].filter((x) => x !== ent(ok)),
            ),
            pista: 'Restar un número es sumar su opuesto.',
            hablar: 'Resta de enteros.',
          }
        },
      },
    },
  ],

  'mat-6-g-f0': [
    {
      clave: 'perimetro6',
      nombre: 'La cerca del huerto',
      gen: {
        N: () => {
          const w = rnd(2, 9),
            h = rnd(2, 6)
          return {
            pregunta: `¿Cuánta cerca hace falta? (perímetro)`,
            visual: cuadricula(rect(w, h), w, h),
            correcta: `${2 * (w + h)} cm`,
            ops: opciones(
              `${2 * (w + h)} cm`,
              [`${w * h} cm`, `${w + h} cm`, `${2 * (w + h) + 2} cm`].filter(
                (x) => x !== `${2 * (w + h)} cm`,
              ),
            ),
            pista: 'Suma los cuatro lados.',
            hablar: '¿Cuál es el perímetro?',
          }
        },
        P: () => {
          const l = rnd(3, 15)
          const n = pick([3, 4, 5, 6])
          return {
            pregunta: `Un polígono regular de ${n} lados de ${l} m. ¿Perímetro?`,
            visual: figura(n),
            correcta: `${n * l} m`,
            ops: opciones(`${n * l} m`, [`${l * l} m`, `${(n + 1) * l} m`, `${n + l} m`]),
            pista: `${n} lados iguales: ${n} × ${l}.`,
            hablar: 'Perímetro.',
          }
        },
        L: () => {
          if (Math.random() < 0.5) {
            const a = rnd(6, 20),
              b = rnd(2, a - 1),
              P2 = 2 * (a + b)
            return {
              pregunta: `Un terreno rectangular tiene ${P2} m de perímetro y mide ${a} m de largo. ¿Cuánto mide de ancho?`,
              correcta: `${b} m`,
              ops: opciones(`${b} m`, [`${P2 - a} m`, `${P2 / 2} m`, `${b + 2} m`]),
              pista: `La mitad del perímetro (${P2 / 2}) es largo + ancho. Quítale el largo.`,
              hablar: '¿Cuánto mide de ancho?',
            }
          }
          const P = rnd(5, 25) * 4
          return {
            pregunta: `Un cuadrado tiene ${P} m de perímetro. ¿Cuánto mide cada lado?`,
            correcta: `${P / 4} m`,
            ops: opciones(`${P / 4} m`, [`${P / 2} m`, `${P} m`, `${P / 4 + 1} m`]),
            pista: 'El cuadrado tiene 4 lados iguales.',
            hablar: 'Cada lado.',
          }
        },
      },
    },
    {
      clave: 'area6',
      nombre: 'Baldosas y áreas',
      gen: {
        N: () => {
          const w = rnd(2, 8),
            h = rnd(2, 5)
          return {
            pregunta: '¿Cuántos cuadraditos de 1 cm² cubre? (área)',
            visual: cuadricula(rect(w, h), w, h),
            correcta: `${w * h} cm²`,
            ops: opciones(
              `${w * h} cm²`,
              [`${2 * (w + h)} cm²`, `${w + h} cm²`, `${w * h + w} cm²`].filter(
                (x) => x !== `${w * h} cm²`,
              ),
            ),
            pista: 'Filas por columnas.',
            hablar: '¿Cuál es el área?',
          }
        },
        P: () => {
          const b = rnd(2, 12) * 2,
            h = rnd(2, 10)
          return {
            pregunta: `Un triángulo de base ${b} cm y altura ${h} cm. ¿Área?`,
            correcta: `${(b * h) / 2} cm²`,
            ops: opciones(`${(b * h) / 2} cm²`, [
              `${b * h} cm²`,
              `${b + h} cm²`,
              `${(b * h) / 2 + h} cm²`,
            ]),
            pista: 'Base por altura, dividido entre 2.',
            hablar: 'Área del triángulo.',
          }
        },
        L: () => {
          const w = rnd(3, 8),
            h = rnd(3, 8),
            p = rnd(2, 5)
          return {
            pregunta: `Un piso de ${w} m × ${h} m. Cada m² de cerámica cuesta Bs ${p * 10}. ¿Cuánto cuesta?`,
            correcta: `Bs ${w * h * p * 10}`,
            ops: opciones(w * h * p * 10, [2 * (w + h) * p * 10, w * h * p, (w + h) * p * 10]).map(
              (v) => `Bs ${v}`,
            ),
            pista: 'Primero el área (m²) y después por el precio.',
            hablar: 'Cuánto cuesta el piso.',
          }
        },
      },
    },
  ],

  'mat-6-g-f1': [
    {
      clave: 'convierte6',
      nombre: 'Convierte en la ferretería',
      gen: {
        N: () => {
          const [cosa, de, a, f] = pick([
            ['cable', 'm', 'cm', 100],
            ['manguera', 'm', 'cm', 100],
            ['tornillo', 'cm', 'mm', 10],
            ['camino', 'km', 'm', 1000],
            ['tubo', 'm', 'mm', 1000],
          ])
          const n = rnd(2, 30) / 2
          return {
            pregunta: `${coma(n)} ${de} de ${cosa} = ? ${a}`,
            correcta: n * f,
            ops: opciones(n * f, [n * (f / 10 || 1), n * f * 10, n * f + f / 2]),
            pista: `1 ${de} = ${f} ${a}: multiplica por ${f}.`,
            hablar: `${de} a ${a}.`,
          }
        },
        P: () => {
          const g = rnd(1, 79) * 125
          return {
            pregunta: `${g} g de clavos = ? kg`,
            correcta: coma(g / 1000),
            ops: opciones(coma(g / 1000), [coma(g / 100), coma(g / 10), coma(g / 1000 + 1)]),
            pista: 'Divide entre 1000.',
            hablar: 'Gramos a kilos.',
          }
        },
        L: () => {
          const ml = rnd(1, 59) * 125
          return {
            pregunta: `${ml} ml de pintura = ? litros`,
            correcta: coma(ml / 1000),
            ops: opciones(coma(ml / 1000), [
              coma(ml / 100),
              coma(ml / 10000),
              coma(ml / 1000 + 0.5),
            ]),
            pista: '1000 ml hacen 1 litro.',
            hablar: 'Mililitros a litros.',
          }
        },
      },
    },
    {
      clave: 'compara6',
      nombre: '¿Qué conviene?',
      gen: {
        N: () => {
          const [q, gr, ch, f] = pick([
            ['pesa más', 'kg', 'g', 1000],
            ['es más largo', 'm', 'cm', 100],
            ['tiene más', 'litros', 'ml', 1000],
            ['es más lejos', 'km', 'm', 1000],
          ])
          const a = rnd(1, 9),
            b = a * f + pick([-1, 1]) * pick([f / 10, f / 5, f / 4, f / 2])
          return {
            pregunta: `¿Qué ${q}: ${a} ${gr} o ${b} ${ch}?`,
            correcta: b > a * f ? `${b} ${ch}` : `${a} ${gr}`,
            ops: [`${a} ${gr}`, `${b} ${ch}`],
            pista: `${a} ${gr} = ${a * f} ${ch}.`,
            hablar: `¿Qué ${q}?`,
          }
        },
        P: () => {
          const p1 = rnd(6, 12),
            p2 = rnd(13, 22)
          const ok =
            p1 * 2 < p2 ? 'Dos de 1 litro' : p1 * 2 > p2 ? 'Una de 2 litros' : 'Cuestan igual'
          return {
            pregunta: `Una botella de 1 litro cuesta Bs ${p1} y una de 2 litros Bs ${p2}. ¿Qué conviene para tener 2 litros?`,
            correcta: ok,
            ops: ['Dos de 1 litro', 'Una de 2 litros', 'Cuestan igual'],
            pista: `Dos de 1 litro cuestan ${p1} × 2.`,
            hablar: '¿Qué conviene?',
          }
        },
        L: () => {
          const km = rnd(2, 9),
            m = km * 1000 + pick([-300, 300, 700])
          return ordena({
            pregunta: 'De la distancia más corta a la más larga.',
            buenos: [
              km * 1000 - 500 + ' m',
              `${km} km`,
              `${m > km * 1000 ? m : km * 1000 + 250} m`,
              `${km + 1} km`,
            ].map(String),
            pista: '1 km = 1000 m.',
          })
        },
      },
    },
  ],

  'mat-6-e-f0': [
    {
      clave: 'regla6',
      nombre: '¿Cuál es la regla?',
      gen: {
        N: reglaSerie([6, 12, 15], 10, 100),
        P: reglaSerie([25, 75, 150], 100, 500),
        L: reglaSerie([125, 250, 375], 500, 2000),
      },
    },
    {
      clave: 'figurada6',
      nombre: 'Patrones con fósforos',
      gen: {
        N: () => {
          const n = rnd(4, 25)
          const [fig, l] = pick([
            ['cuadrados', 4],
            ['pentágonos', 5],
            ['hexágonos', 6],
          ])
          const ok = (l - 1) * n + 1
          return {
            pregunta: `${mayus(fig)} de fósforos en fila: 1 usa ${l}, 2 usan ${2 * l - 1}, 3 usan ${3 * l - 2}. ¿Cuántos fósforos para ${n}?`,
            correcta: ok,
            ops: opciones(ok, [l * n, (l - 1) * n, ok + l - 1]),
            pista: `Cada figura nueva comparte un fósforo con la anterior: suma ${l - 1}.`,
            hablar: `¿Cuántos para ${n} ${fig}?`,
          }
        },
        P: () => {
          const n = rnd(5, 30)
          return {
            pregunta: `Triángulos en fila: 1 usa 3, 2 usan 5, 3 usan 7. ¿Cuántos fósforos para ${n}?`,
            correcta: 2 * n + 1,
            ops: opciones(2 * n + 1, [3 * n, 2 * n, 2 * n + 3]),
            pista: 'Cada triángulo nuevo suma 2.',
            hablar: `¿Para ${n} triángulos?`,
          }
        },
        L: () => {
          const k = rnd(2, 5),
            b = rnd(1, 6),
            n = rnd(10, 30)
          return {
            tipo: 'serie',
            serie: [k + b, 2 * k + b, 3 * k + b, 4 * k + b, '…'],
            pregunta: `¿Qué número va en el lugar ${n}?`,
            correcta: n * k + b,
            ops: opciones(n * k + b, [n * k, (n + 1) * k + b, n + k + b]),
            pista: `La regla es lugar × ${k} + ${b}.`,
            hablar: `¿Lugar ${n}?`,
          }
        },
      },
    },
  ],

  'mat-6-e-f1': [
    {
      clave: 'torta6',
      nombre: 'Lee la torta',
      gen: {
        N: () => {
          const d = repartoTorta6()
          const c = pick(d)
          const porc = { 1: '12,5 %', 2: '25 %', 3: '37,5 %', 4: '50 %', 5: '62,5 %', 6: '75 %' }
          return {
            pregunta: `¿Qué porcentaje eligió ${c[0].split(' ').slice(1).join(' ')}?`,
            visual: torta(d),
            correcta: porc[c[1]],
            ops: opciones(porc[c[1]], Object.values(porc)),
            pista: 'La torta entera es 100 %, la mitad 50 %, un cuarto 25 %.',
            hablar: '¿Qué porcentaje?',
          }
        },
        P: () => {
          const d = repartoTorta6()
          const c = pick(d),
            total = pick([40, 80, 200])
          return {
            pregunta: `Respondieron ${total} personas. ¿Cuántas eligieron ${c[0].split(' ').slice(1).join(' ')}?`,
            visual: torta(d),
            correcta: (total * c[1]) / 8,
            ops: opciones((total * c[1]) / 8, [
              c[1],
              (total * c[1]) / 4,
              total / 8,
              (total * c[1]) / 8 + 5,
            ]),
            pista: 'Cada octavo de la torta es total ÷ 8.',
            hablar: '¿Cuántas personas?',
          }
        },
        L: () => {
          const d = repartoTorta6()
          return ordena({
            pregunta: 'Ordena del más elegido al menos elegido.',
            visual: torta(d),
            buenos: [...d].sort((a, b) => b[1] - a[1]).map((x) => x[0]),
            pista: 'El pedazo más grande primero.',
          })
        },
      },
    },
    {
      clave: 'grafico6',
      nombre: '¿Barras o torta?',
      gen: {
        N: () => {
          const c = pick([
            ['Las notas de 5 estudiantes', 'Barras'],
            ['Qué parte del sueldo se gasta en cada cosa', 'Torta'],
            ['Cuántos libros leyó cada curso', 'Barras'],
            ['El porcentaje de votos de cada candidato', 'Torta'],
            ['La lluvia de cada mes', 'Barras'],
            ['Qué parte del día dedicas a cada actividad', 'Torta'],
            ['Cuántos goles metió cada equipo del campeonato', 'Barras'],
            ['Qué parte de la torta comió cada hermano', 'Torta'],
            ['Cuántos estudiantes hay en cada curso', 'Barras'],
            ['El porcentaje de la clase que prefiere cada fruta', 'Torta'],
            ['La temperatura máxima de cada día de la semana', 'Barras'],
            ['Qué parte del terreno se siembra con papa, maíz y haba', 'Torta'],
            ['Cuántos panes vendió la panadería cada día', 'Barras'],
            ['De qué está hecha la basura de la casa (en porcentajes)', 'Torta'],
            ['La altura de cada estudiante del grupo', 'Barras'],
            ['Qué parte del presupuesto de la fiesta va a comida, música y adornos', 'Torta'],
          ])
          return {
            pregunta: `${c[0]}: ¿qué gráfico conviene?`,
            correcta: c[1],
            ops: ['Barras', 'Torta'],
            pista: 'Torta para partes de un todo; barras para comparar cantidades.',
            hablar: '¿Qué gráfico conviene?',
          }
        },
        P: () => {
          const d = datosBarras(etiquetas(ACTIVIDADES, 4), 1, 8).map((x) => [x[0], x[1]])
          const t = d.reduce((s, x) => s + x[1], 0)
          const c = pick(d)
          return {
            pregunta: `Horas a la semana. ¿Qué fracción del tiempo es ${c[0].split(' ').slice(1).join(' ').toLowerCase()}?`,
            visual: barras(d, 8, 2, 'Horas por semana'),
            correcta: reducir(c[1], t),
            ops: opciones(
              reducir(c[1], t),
              [`${c[1]}/${t + 1}`, `1/${c[1]}`, `${c[1]}/10`].filter((x) => x !== reducir(c[1], t)),
            ),
            pista: 'Esa barra sobre el total de horas.',
            hablar: '¿Qué fracción?',
          }
        },
        L: () => {
          const d = datosBarras(etiquetas(BEBIDAS, 4), 1, 10).map((x) => [x[0], x[1] * 5])
          const t = d.reduce((s, x) => s + x[1], 0)
          const c = pick(d)
          const pct = Math.round((c[1] * 100) / t)
          return {
            pregunta: `¿Más o menos qué porcentaje eligió ${c[0].split(' ').slice(1).join(' ').toLowerCase()}?`,
            visual: barras(d, 50, 10, 'Bebida preferida'),
            correcta: `${pct} %`,
            ops: opciones(
              `${pct} %`,
              [`${c[1]} %`, `${Math.min(99, pct + 15)} %`, `${Math.max(1, pct - 12)} %`].filter(
                (x) => x !== `${pct} %`,
              ),
            ),
            pista: `${c[1]} de ${t} es…: divide y multiplica por 100.`,
            hablar: '¿Qué porcentaje?',
          }
        },
      },
    },
  ],
}

// ── ayudas ────────────────────────────────────────────────────────────────────
function mcm(a, b) {
  const g = (x, y) => (y ? g(y, x % y) : x)
  return (a * b) / g(a, b)
}

function datosPicto(cosas, a, b) {
  const d = cosas.map((c) => [c, rnd(a, b)])
  while (new Set(d.map((x) => x[1])).size < d.length) d.forEach((x) => (x[1] = rnd(a, b)))
  return d
}
const datosBarras = datosPicto

function pictoTabla(d, titulo) {
  return `<table class="tabla-datos picto-t"><caption>${titulo}</caption><tbody>${d
    .map(([c, k]) => `<tr><th>${c}</th><td class="picto">${emojis(c.split(' ')[0], k)}</td></tr>`)
    .join('')}</tbody></table>`
}

function tablaDatos(filas, a, b) {
  const d = filas.map((f) => [f, rnd(a, b)])
  while (new Set(d.map((x) => x[1])).size < d.length) d.forEach((x) => (x[1] = rnd(a, b)))
  return d
}
function tablaHtml(d, titulo, c1, c2) {
  return `<table class="tabla-datos"><caption>${titulo}</caption><thead><tr><th>${c1}</th><th>${c2}</th></tr></thead><tbody>${d
    .map(([f, v]) => `<tr><th>${f}</th><td>${v}</td></tr>`)
    .join('')}</tbody></table>`
}
function tablaDoble(filas, cols, v, titulo) {
  return `<table class="tabla-datos"><caption>${titulo}</caption><thead><tr><th></th>${cols
    .map((c) => `<th>${c}</th>`)
    .join('')}</tr></thead><tbody>${filas
    .map((f, i) => `<tr><th>${f}</th>${v[i].map((x) => `<td>${x}</td>`).join('')}</tr>`)
    .join('')}</tbody></table>`
}

// El cuerpo dibujado con sus caras, bordes y puntas (antes un emoji chiquito:
// en un 🔺 no se pueden contar las caras de la pirámide).
const cuerpoSimple = (k) => cuerpo(k)

/** Filas iguales de cosas («5 surcos de 8 papas»), como los grupos de 2.°. */
const grupos = (cosa, filas, cada) =>
  `<div class="grupos">${Array.from({ length: filas }, () => `<span class="grupo">${emojis(cosa, cada)}</span>`).join('')}</div>`

function repartoTorta6() {
  const formas = [
    [4, 2, 1, 1],
    [4, 2, 2],
    [2, 2, 2, 2],
    [6, 1, 1],
    [4, 3, 1],
    [3, 3, 2],
    [5, 2, 1],
  ]
  const f = pick(formas)
  const cosas = etiquetas(DEPORTES, f.length, { minus: true })
  return f.map((o, i) => [cosas[i], o])
}

export const VARIANTES_MAT = { ...V2, ...V3, ...V4, ...V5, ...V6 }
// Para que nadie importe MONEDA sin usarla: los billetes llegan en otra entrega.
void MONEDA

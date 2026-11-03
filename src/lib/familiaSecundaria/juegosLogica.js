/**
 * Más juegos de Pensamiento lógico-matemático para Secundaria (dueño,
 * 31-10-2026: «20 juegos por área y curso»). Se suman al de siempre
 * («Problemas de la vida real»).
 *
 * La Estrategia de Secundaria no trae contenidos por año, así que no se inventa
 * una lista por curso. Hay dos tramos: 1.° a 3.° ('a') y 4.° a 6.° ('b'). Lo
 * que cambia entre tramos es la dificultad (números, pasos, temas como
 * Pitágoras o el interés compuesto), siguiendo los mismos criterios del punto
 * 5.1: comprender la situación, aplicar una estrategia y verificar.
 *
 * Cada generador arma UN problema con números al azar: `correcta` es el texto
 * de la buena, `ops` cuatro opciones distintas, `pista` ayuda a empezar y
 * `como` muestra el camino si se equivoca dos veces.
 */

const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))
const pick = (xs) => xs[rnd(0, xs.length - 1)]
const mezclar = (xs) => {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}
/** Número con coma decimal y sin ceros de más: 12,5 · 7 · 0,25 */
export const num = (x) => String(Math.round(x * 100) / 100).replace('.', ',')
// La plata con centavos va con dos decimales: Bs 244,80.
const bs = (x) =>
  `Bs ${Number.isInteger(Math.round(x * 100) / 100) ? num(x) : (Math.round(x * 100) / 100).toFixed(2).replace('.', ',')}`
const cap = (s) => s[0].toUpperCase() + s.slice(1)
const miles = (n) => String(n).replace(/\B(?=(\d{3})+(?!\d))/g, ' ')
const mcd = (a, b) => (b ? mcd(b, a % b) : Math.abs(a))
const frac = (a, b) => {
  const g = mcd(a, b)
  return b / g === 1 ? String(a / g) : `${a / g}/${b / g}`
}

/**
 * Cuatro opciones distintas: la buena y las trampas de siempre. Si las trampas
 * no alcanzan, se completan con vecinos de la buena.
 */
function opciones(buena, trampas, fmt = num) {
  const b = fmt(buena)
  const vistos = new Set([b])
  const ops = [b]
  for (const t of trampas) {
    if (ops.length === 4) break
    if (typeof t === 'number' && (!Number.isFinite(t) || t < 0)) continue
    const s = typeof t === 'number' ? fmt(t) : t
    if (vistos.has(s)) continue
    vistos.add(s)
    ops.push(s)
  }
  // Si la buena no es un número (una fracción, un texto), no hay vecinos.
  for (let k = 1; ops.length < 4 && k < 20; k++) {
    for (const d of [k, -k]) {
      const v = typeof buena === 'number' ? buena + d * (Number.isInteger(buena) ? 1 : 0.5) : null
      if (v == null || v < 0 || ops.length === 4) continue
      const s = fmt(v)
      if (!vistos.has(s)) {
        vistos.add(s)
        ops.push(s)
      }
    }
  }
  return { correcta: b, ops: mezclar(ops) }
}
const P = (pregunta, buena, trampas, pista, como, fmt) => ({
  pregunta,
  ...opciones(buena, trampas, fmt),
  pista,
  como,
})

const TERNAS = [
  [3, 4, 5],
  [6, 8, 10],
  [5, 12, 13],
  [9, 12, 15],
  [8, 15, 17],
  [12, 16, 20],
  [15, 20, 25],
  [7, 24, 25],
  [10, 24, 26],
  [20, 21, 29],
]
const COSAS = [
  'una chompa',
  'un par de zapatillas',
  'una mochila',
  'un celular',
  'una casaca',
  'un reloj',
  'una radio',
]
const PRODUCTOS = [
  ['kilos de papa', 'kilo'],
  ['kilos de arroz', 'kilo'],
  ['litros de leche', 'litro'],
  ['cuadernos', 'cuaderno'],
  ['panes', 'pan'],
  ['metros de tela', 'metro'],
]

const LOGICA = [
  {
    clave: 'log-rebaja',
    nombre: 'Rebajas en la feria',
    gen: {
      N: () => {
        const p = rnd(4, 30) * 10,
          d = pick([10, 20, 50]),
          f = (p * (100 - d)) / 100
        return P(
          `${cap(pick(COSAS))} cuesta ${bs(p)} y tiene ${d} % de descuento. ¿Cuánto pagas?`,
          f,
          [(p * d) / 100, p - d, (p * (100 - d - 10)) / 100],
          `Primero calcula cuánto es el ${d} % de ${p}.`,
          `${d} % de ${p} = ${num((p * d) / 100)}. ${p} − ${num((p * d) / 100)} = ${num(f)}.`,
          bs,
        )
      },
      P: () => {
        const p = rnd(4, 40) * 20,
          d = pick([15, 25, 30, 35])
        const a = (p * d) / 100
        return P(
          `${cap(pick(COSAS))} de ${bs(p)} tiene ${d} % de descuento. ¿Cuánto ahorras?`,
          a,
          [p - a, a / 10, d],
          '«Ahorrar» es lo que te descuentan, no lo que pagas.',
          `${d} % de ${p} = ${p} × ${d} ÷ 100 = ${num(a)}.`,
          bs,
        )
      },
      L: (t) => {
        const p = rnd(5, 30) * 20
        if (t === 'a') {
          const d = pick([10, 20, 25]),
            f = (p * (100 - d)) / 100,
            pago = Math.ceil(f / 100) * 100 + (f % 100 === 0 ? 100 : 0)
          return P(
            `${cap(pick(COSAS))} de ${bs(p)} tiene ${d} % de descuento. Pagas con ${bs(pago)}. ¿Cuánto te devuelven?`,
            pago - f,
            [pago - p, (p * d) / 100, pago - f + 10],
            'Primero el precio con descuento; después, el cambio.',
            `Precio: ${p} − ${num((p * d) / 100)} = ${num(f)}. Cambio: ${pago} − ${num(f)} = ${num(pago - f)}.`,
            bs,
          )
        }
        const f = p * 0.8 * 0.9
        return P(
          `Una tienda rebaja ${bs(p)} un 20 % y, sobre ese precio, otro 10 %. ¿Cuánto pagas?`,
          f,
          [p * 0.7, p * 0.8, p * 0.9],
          'El segundo descuento se calcula sobre el precio ya rebajado, no sobre el original.',
          `${p} × 0,8 = ${num(p * 0.8)}. ${num(p * 0.8)} × 0,9 = ${num(f)}. No es lo mismo que 30 %.`,
          bs,
        )
      },
    },
  },
  {
    clave: 'log-regla3',
    nombre: 'Regla de tres',
    gen: {
      N: () => {
        const [pr, uno] = pick(PRODUCTOS),
          u = rnd(2, 12),
          a = rnd(2, 5),
          b = rnd(a + 1, 10)
        return P(
          `Si ${a} ${pr} cuestan ${bs(a * u)}, ¿cuánto cuestan ${b}?`,
          b * u,
          [a * u + (b - a), b * u + u, a * b],
          `¿Cuánto cuesta 1 ${uno}?`,
          `1 ${uno} = ${a * u} ÷ ${a} = ${u}. ${b} × ${u} = ${b * u}.`,
          bs,
        )
      },
      P: () => {
        const g = pick([50, 100, 150, 200]),
          a = pick([2, 4]),
          b = pick([6, 8, 10, 12].filter((x) => x !== a))
        return P(
          `Una receta para ${a} personas usa ${g} g de quinua. ¿Cuántos gramos para ${b} personas?`,
          (g * b) / a,
          [g + (b - a) * 10, g * b, (g * a) / b],
          `¿Cuántos gramos le tocan a cada persona?`,
          `${g} ÷ ${a} = ${num(g / a)} g por persona. × ${b} = ${num((g * b) / a)} g.`,
          (x) => `${num(x)} g`,
        )
      },
      L: (t) => {
        const l = t === 'a' ? rnd(2, 6) * 5 : rnd(4, 9) * 5,
          k = pick([8, 10, 12]),
          km = l * k,
          km2 = rnd(2, 5) * km
        return P(
          `Un auto recorre ${km} km con ${l} litros de gasolina. ¿Cuántos litros necesita para ${km2} km?`,
          (km2 / km) * l,
          [km2 / k + l, km2 / l, (km2 - km) / k],
          '¿Cuántos km hace con un litro?',
          `${km} ÷ ${l} = ${k} km por litro. ${km2} ÷ ${k} = ${num(km2 / k)} litros.`,
          (x) => `${num(x)} litros`,
        )
      },
    },
  },
  {
    clave: 'log-inversa',
    nombre: 'Más manos, menos tiempo',
    gen: {
      N: () => {
        const w = pick([2, 3, 4]),
          k = pick([2, 3]),
          d = rnd(2, 6) * k
        return P(
          `${w} albañiles pintan un muro en ${d} horas. ¿Cuántas horas tardan ${w * k} albañiles?`,
          d / k,
          [d * k, d + k, d - w],
          'Con más personas, ¿se tarda más o menos?',
          `Son ${k} veces más albañiles: tardan ${k} veces menos. ${d} ÷ ${k} = ${num(d / k)}.`,
          (x) => `${num(x)} horas`,
        )
      },
      P: () => {
        const w = pick([3, 4, 6]),
          w2 = pick([2, 8, 12].filter((x) => x !== w)),
          d = rnd(2, 8) * w2
        const r = (w * d) / w2
        return P(
          `${w} grifos llenan un tanque en ${d} minutos. ¿Cuánto tardan ${w2} grifos iguales?`,
          r,
          [(d * w2) / w, d + w2 - w, Math.abs(d - (w2 - w))],
          'Primero piensa cuánto tardaría UN solo grifo.',
          `1 grifo tardaría ${w} × ${d} = ${w * d} min. ${w2} grifos: ${w * d} ÷ ${w2} = ${num(r)} min.`,
          (x) => `${num(x)} minutos`,
        )
      },
      L: (t) => {
        const p = t === 'a' ? rnd(3, 6) : rnd(6, 12),
          d = rnd(4, 10),
          tot = p * d,
          p2 = pick([2, 3, 4, 6, 8, 12].filter((x) => tot % (p + x) === 0 && x !== 0))
        if (!p2) return LOGICA[2].gen.L(t)
        return P(
          `En un campamento hay comida para ${p} personas durante ${d} días. Si llegan ${p2} personas más, ¿para cuántos días alcanza?`,
          tot / (p + p2),
          [d - p2, (d * (p + p2)) / p, tot / p2],
          '¿Cuántas «raciones de un día» hay en total?',
          `${p} × ${d} = ${tot} raciones. Ahora son ${p + p2} personas: ${tot} ÷ ${p + p2} = ${tot / (p + p2)} días.`,
          (x) => (x === 1 ? '1 día' : `${num(x)} días`),
        )
      },
    },
  },
  {
    clave: 'log-ecuacion',
    nombre: 'Encuentra x',
    gen: {
      N: () => {
        const x = rnd(2, 15),
          a = rnd(2, 9)
        if (Math.random() < 0.5)
          return P(
            `x + ${a} = ${x + a}. ¿Cuánto vale x?`,
            x,
            [x + a + a, x + 1, a],
            'Lo que suma de un lado, pasa restando al otro.',
            `x = ${x + a} − ${a} = ${x}.`,
          )
        return P(
          `${a}x = ${a * x}. ¿Cuánto vale x?`,
          x,
          [a * x - a, a * x * a, x + 1],
          '«' + a + 'x» es ' + a + ' por x: pasa dividiendo.',
          `x = ${a * x} ÷ ${a} = ${x}.`,
        )
      },
      P: () => {
        const x = rnd(2, 12),
          a = rnd(2, 7),
          b = rnd(1, 15)
        return P(
          `${a}x + ${b} = ${a * x + b}. ¿Cuánto vale x?`,
          x,
          [(a * x + b) / a, a * x, x + 2],
          'Primero quita el número que suma; después divide.',
          `${a}x = ${a * x + b} − ${b} = ${a * x}. x = ${a * x} ÷ ${a} = ${x}.`,
        )
      },
      L: (t) => {
        const x = rnd(2, 10)
        if (t === 'a') {
          const a = rnd(2, 5),
            b = rnd(1, 6)
          return P(
            `${a}(x + ${b}) = ${a * (x + b)}. ¿Cuánto vale x?`,
            x,
            [x + b, a * (x + b) - b, x - 1],
            'Primero divide entre el número de afuera del paréntesis.',
            `x + ${b} = ${a * (x + b)} ÷ ${a} = ${x + b}. x = ${x + b} − ${b} = ${x}.`,
          )
        }
        const a = rnd(4, 8),
          c = rnd(1, a - 1),
          b = rnd(1, 9),
          d = (a - c) * x + b
        return P(
          `${a}x + ${b} = ${c === 1 ? '' : c}x + ${d}. ¿Cuánto vale x?`,
          x,
          [(d - b) / a, (d + b) / (a - c), x + 1],
          'Junta las x de un lado y los números del otro.',
          `${a}x − ${c === 1 ? '' : c}x = ${d} − ${b} → ${a - c}x = ${d - b} → x = ${x}.`,
        )
      },
    },
  },
  {
    clave: 'log-plantea',
    nombre: 'Plantea y resuelve',
    gen: {
      N: () => {
        const m = rnd(10, 60)
        return P(
          `La suma de dos números consecutivos es ${2 * m + 1}. ¿Cuál es el mayor?`,
          m + 1,
          [m, (2 * m + 1) / 2, m + 2],
          'Si el menor es x, el mayor es x + 1.',
          `x + (x + 1) = ${2 * m + 1} → 2x = ${2 * m} → x = ${m}. El mayor es ${m + 1}.`,
        )
      },
      P: () => {
        const h = rnd(4, 15),
          k = pick([2, 3, 4])
        return P(
          `Tengo ${k} veces la edad de mi hermano y juntos sumamos ${h * (k + 1)} años. ¿Cuántos años tengo?`,
          h * k,
          [h, (h * (k + 1)) / 2, h * (k + 1) - k],
          `Si mi hermano tiene x, yo tengo ${k}x.`,
          `x + ${k}x = ${h * (k + 1)} → ${k + 1}x = ${h * (k + 1)} → x = ${h}. Yo: ${k} × ${h} = ${h * k}.`,
          (x) => `${num(x)} años`,
        )
      },
      L: (t) => {
        if (t === 'a') {
          const an = rnd(4, 15)
          return P(
            `El largo de un terreno es el doble de su ancho y su perímetro es ${6 * an} m. ¿Cuánto mide el ancho?`,
            an,
            [2 * an, 3 * an, (6 * an) / 4],
            'Perímetro = 2 × largo + 2 × ancho. Si el ancho es x, el largo es 2x.',
            `2(2x) + 2x = 6x = ${6 * an} → x = ${an} m.`,
            (x) => `${num(x)} m`,
          )
        }
        const n = rnd(12, 30),
          c = rnd(3, n - 3)
        const tot = 5 * c + 2 * (n - c)
        return P(
          `En una alcancía hay ${n} monedas de Bs 2 y de Bs 5 que suman Bs ${tot}. ¿Cuántas son de Bs 5?`,
          c,
          [n - c, Math.round(tot / 5), Math.round(tot / 7)],
          'Si x son de Bs 5, las de Bs 2 son ' + n + ' − x.',
          `5x + 2(${n} − x) = ${tot} → 3x = ${tot - 2 * n} → x = ${c}.`,
          (x) => `${num(x)} monedas`,
        )
      },
    },
  },
  {
    clave: 'log-fraccion',
    nombre: 'Fracciones de la vida',
    gen: {
      N: () => {
        const b = pick([3, 4, 5, 6, 8]),
          a = pick([1, 2, 3, 4, 5, 6, 7].filter((x) => x < b && mcd(x, b) === 1)),
          k = rnd(2, 12),
          n = b * k
        return P(
          `¿Cuánto es ${a}/${b} de ${n}?`,
          a * k,
          [n / a, n - a * k, k],
          `Divide ${n} entre ${b} y multiplica por ${a}.`,
          `${n} ÷ ${b} = ${k}. ${k} × ${a} = ${a * k}.`,
        )
      },
      P: () => {
        const b = pick([4, 5, 8, 10]),
          a = pick([1, 2, 3, 4, 5, 6, 7].filter((x) => x < b - 1 && mcd(x, b) === 1)),
          s = b * rnd(150, 400)
        return P(
          `Una familia gana ${bs(s)} al mes y gasta ${a}/${b} en alquiler. ¿Cuánto le queda?`,
          s - (s * a) / b,
          [(s * a) / b, s - a * b, s / b],
          'Primero calcula cuánto es el alquiler y después réstalo.',
          `${a}/${b} de ${s} = ${num((s * a) / b)}. ${s} − ${num((s * a) / b)} = ${num(s - (s * a) / b)}.`,
          bs,
        )
      },
      L: (t) => {
        const [a, b] =
          t === 'a'
            ? pick([
                [2, 4],
                [2, 6],
                [2, 3],
                [3, 6],
                [2, 5],
                [3, 4],
              ])
            : pick([
                [3, 4],
                [4, 5],
                [3, 5],
                [4, 6],
                [5, 6],
                [3, 8],
              ])
        const [x, y] = pick([
          ['comida', 'pasajes'],
          ['ropa', 'útiles'],
          ['alquiler', 'luz y agua'],
          ['un regalo', 'la cuota del curso'],
        ])
        // Gastó 1/a en una cosa y 1/b en otra: ¿qué fracción le queda?
        const quedaN = a * b - b - a,
          quedaD = a * b
        return P(
          `Gastó 1/${a} de su dinero en ${x} y 1/${b} en ${y}. ¿Qué fracción le queda?`,
          0,
          [`${2}/${a + b}`, frac(a + b, a * b), frac(1, a * b)],
          `Suma lo que gastó con un denominador común (${a * b}) y réstalo del entero.`,
          `1/${a} + 1/${b} = ${frac(a + b, a * b)}. Queda 1 − ${frac(a + b, a * b)} = ${frac(quedaN, quedaD)}.`,
          () => frac(quedaN, quedaD),
        )
      },
    },
  },
  {
    clave: 'log-promedio',
    nombre: 'Promedio de notas',
    gen: {
      N: () => {
        const m = rnd(55, 85),
          d = rnd(2, 9),
          ns = [m - d, m, m + d]
        return P(
          `Tus notas: ${mezclar(ns).join(', ')}. ¿Cuál es tu promedio?`,
          m,
          [m + d, 3 * m, m - 1],
          'Suma las notas y divide entre cuántas son.',
          `${ns.join(' + ')} = ${3 * m}. ${3 * m} ÷ 3 = ${m}.`,
        )
      },
      P: () => {
        const m = rnd(55, 85),
          a = rnd(1, 8),
          b = rnd(1, 8),
          ns = [m - a, m + a, m - b, m + b, m]
        return P(
          `Cinco notas de un trimestre: ${mezclar(ns).join(', ')}. ¿Promedio?`,
          m,
          [m + 2, Math.max(...ns), 5 * m],
          'Suma las cinco y divide entre 5.',
          `Suman ${5 * m}. ${5 * m} ÷ 5 = ${m}.`,
        )
      },
      L: (t) => {
        const k = t === 'a' ? 3 : 4,
          meta = pick([60, 65, 70, 75]),
          ns = Array.from({ length: k - 1 }, () => rnd(meta - 15, meta + 10)),
          falta = meta * k - ns.reduce((s, x) => s + x, 0)
        if (falta < 30 || falta > 100) return LOGICA[6].gen.L(t)
        return P(
          `Llevas ${ns.join(', ')}. ¿Qué nota necesitas en la ${k}.ª evaluación para que tu promedio sea ${meta}?`,
          falta,
          [meta, falta + 5, Math.round(ns.reduce((s, x) => s + x, 0) / ns.length)],
          `Para promediar ${meta} en ${k} notas, todas deben sumar ${meta} × ${k}.`,
          `${meta} × ${k} = ${meta * k}. Ya sumas ${meta * k - falta}. Falta ${falta}.`,
        )
      },
    },
  },
  {
    clave: 'log-moda',
    nombre: 'Moda y mediana',
    gen: {
      N: () => {
        const m = rnd(30, 40),
          otros = [m - 3, m + 2, m + 4, m - 1]
        const xs = mezclar([m, m, m, ...otros.slice(0, 3)])
        return P(
          `Tallas de zapatos vendidas hoy: ${xs.join(', ')}. ¿Cuál es la moda?`,
          m,
          [Math.max(...xs), Math.min(...xs), otros[0]],
          'La moda es el dato que más se repite.',
          `${m} aparece 3 veces: es la moda.`,
        )
      },
      P: () => {
        const xs = Array.from({ length: 7 }, () => rnd(10, 60))
        if (new Set(xs).size < 7) return LOGICA[7].gen.P()
        const o = [...xs].sort((a, b) => a - b)
        return P(
          `Minutos que cada estudiante tarda en llegar al colegio: ${xs.join(', ')}. ¿Cuál es la mediana?`,
          o[3],
          [xs[3], Math.round(xs.reduce((s, x) => s + x, 0) / 7), o[2]],
          'Ordena de menor a mayor y busca el del medio.',
          `Ordenados: ${o.join(', ')}. El del medio (4.º) es ${o[3]}.`,
        )
      },
      L: (t) => {
        const xs = Array.from({ length: t === 'a' ? 5 : 6 }, () => rnd(10, 90))
        if (new Set(xs).size < xs.length) return LOGICA[7].gen.L(t)
        const o = [...xs].sort((a, b) => a - b)
        if (t === 'a')
          return P(
            `Temperaturas máximas de la semana en Cobija: ${xs.map((x) => (x % 15) + 24).join(', ')} °C. ¿Cuál es el rango?`,
            Math.max(...xs.map((x) => (x % 15) + 24)) - Math.min(...xs.map((x) => (x % 15) + 24)),
            [Math.max(...xs.map((x) => (x % 15) + 24)), Math.min(...xs.map((x) => (x % 15) + 24))],
            'Rango = el mayor menos el menor.',
            'Busca el más alto y el más bajo, y réstalos.',
          )
        const med = (o[2] + o[3]) / 2
        return P(
          `Puntajes: ${xs.join(', ')}. ¿Cuál es la mediana?`,
          med,
          [o[2], o[3], xs.reduce((s, x) => s + x, 0) / 6],
          'Con una cantidad par de datos, la mediana es el promedio de los dos del medio.',
          `Ordenados: ${o.join(', ')}. (${o[2]} + ${o[3]}) ÷ 2 = ${num(med)}.`,
        )
      },
    },
  },
  {
    clave: 'log-probabilidad',
    nombre: 'Probabilidad',
    gen: {
      N: () => {
        const r = rnd(1, 8),
          a = rnd(1, 8)
        return P(
          `En una bolsa hay ${r} bolitas rojas y ${a} azules. Sacas una sin mirar. ¿Qué probabilidad hay de que sea roja?`,
          0,
          [frac(r, a), frac(a, r + a), `${r}/${r + a + 1}`],
          'Probabilidad = casos que sirven ÷ casos posibles.',
          `Sirven ${r}; en total hay ${r + a}. Probabilidad = ${frac(r, r + a)}.`,
          () => frac(r, r + a),
        )
      },
      P: () => {
        const c = pick([
          ['salga un número par', 3],
          ['salga más de 4', 2],
          ['salga un múltiplo de 3', 2],
          ['salga menos de 3', 2],
          ['salga 6', 1],
          ['salga un número primo', 3],
          ['salga un número impar', 3],
          ['salga más de 2', 4],
        ])
        return P(
          `Lanzas un dado. ¿Qué probabilidad hay de que ${c[0]}?`,
          0,
          [frac(c[1] + 1, 6), `${c[1]}/5`, frac(6 - c[1], 6)],
          'Escribe los resultados del 1 al 6 y cuenta cuáles sirven.',
          `Sirven ${c[1]} de 6: ${frac(c[1], 6)}.`,
          () => frac(c[1], 6),
        )
      },
      L: (t) => {
        if (t === 'a') {
          const [q, ok, como] = pick([
            ['salgan dos caras', '1/4', 'Hay 4 casos (CC, CS, SC, SS) y solo 1 sirve: 1/4.'],
            ['salgan dos sellos', '1/4', 'Hay 4 casos (CC, CS, SC, SS) y solo 1 sirve: 1/4.'],
            ['salga una cara y un sello', '1/2', 'Hay 4 casos y sirven 2 (CS y SC): 2/4 = 1/2.'],
            ['salga al menos una cara', '3/4', 'Hay 4 casos y solo SS no sirve: 3/4.'],
          ])
          const otra = pick([
            [
              'Lanzas un dado y una moneda. ¿Qué probabilidad hay de que salga cara y 6?',
              '1/12',
              'Hay 6 × 2 = 12 casos y solo 1 sirve: 1/12.',
            ],
            [
              'Lanzas un dado y una moneda. ¿Qué probabilidad hay de que salga sello y un número par?',
              '1/4',
              'Hay 12 casos y sirven 3 (sello con 2, 4 o 6): 3/12 = 1/4.',
            ],
          ])
          const [preg, buena, explica] =
            Math.random() < 0.6
              ? [`Lanzas dos monedas. ¿Qué probabilidad hay de que ${q}?`, ok, como]
              : otra
          return P(
            preg,
            0,
            ['1/2', '1/3', '1/4', '3/4', '1/12', '1/6'].filter((x) => x !== buena),
            'Escribe todos los resultados posibles y cuenta los que sirven.',
            explica,
            () => buena,
          )
        }
        const s = pick([2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12])
        const casos = 6 - Math.abs(7 - s)
        return P(
          `Lanzas dos dados. ¿Qué probabilidad hay de que sumen ${s}?`,
          0,
          [frac(1, 6) === frac(casos, 36) ? '1/12' : '1/6', `${casos}/12`, '1/11'],
          'Hay 6 × 6 = 36 parejas posibles. Cuenta las que suman ' + s + '.',
          `${casos} parejas de 36: ${frac(casos, 36)}.`,
          () => frac(casos, 36),
        )
      },
    },
  },
  {
    clave: 'log-area',
    nombre: 'Terrenos y paredes',
    gen: {
      N: () => {
        const l = rnd(6, 30),
          a = rnd(4, 20)
        return P(
          `Un terreno rectangular mide ${l} m de largo y ${a} m de ancho. ¿Cuál es su área?`,
          l * a,
          [2 * (l + a), l + a, l * a * 2],
          'Área del rectángulo = largo × ancho.',
          `${l} × ${a} = ${l * a} m².`,
          (x) => `${num(x)} m²`,
        )
      },
      P: () => {
        const b = rnd(3, 20) * 2,
          h = rnd(3, 20)
        return P(
          `Un terreno triangular tiene ${b} m de base y ${h} m de altura. ¿Cuál es su área?`,
          (b * h) / 2,
          [b * h, b + h, b * h * 2],
          'Área del triángulo = base × altura ÷ 2.',
          `${b} × ${h} ÷ 2 = ${(b * h) / 2} m².`,
          (x) => `${num(x)} m²`,
        )
      },
      L: (t) => {
        if (t === 'a') {
          const l = rnd(3, 8),
            a = rnd(3, 6),
            pr = pick([40, 50, 60, 80])
          return P(
            `Un cuarto mide ${l} m × ${a} m. El metro cuadrado de cerámica cuesta ${bs(pr)}. ¿Cuánto cuesta cubrir el piso?`,
            l * a * pr,
            [2 * (l + a) * pr, l * a, (l + a) * pr],
            'Primero el área; después, por el precio de cada m².',
            `${l} × ${a} = ${l * a} m². ${l * a} × ${pr} = ${l * a * pr}.`,
            bs,
          )
        }
        const r = rnd(2, 10)
        return P(
          `Una fuente circular tiene ${r} m de radio. ¿Cuál es su área? (usa π ≈ 3,14)`,
          3.14 * r * r,
          [2 * 3.14 * r, 3.14 * r, 3.14 * 2 * r * 2 * r],
          'Área del círculo = π × radio × radio.',
          `3,14 × ${r} × ${r} = ${num(3.14 * r * r)} m².`,
          (x) => `${num(x)} m²`,
        )
      },
    },
  },
  {
    clave: 'log-volumen',
    nombre: 'Tanques y cajas',
    gen: {
      N: () => {
        const a = rnd(2, 10),
          b = rnd(2, 10),
          c = rnd(2, 10)
        return P(
          `Una caja mide ${a} cm × ${b} cm × ${c} cm. ¿Cuál es su volumen?`,
          a * b * c,
          [a + b + c, a * b + c, 2 * (a * b + b * c + a * c)],
          'Volumen = largo × ancho × alto.',
          `${a} × ${b} × ${c} = ${a * b * c} cm³.`,
          (x) => `${num(x)} cm³`,
        )
      },
      P: () => {
        const a = rnd(1, 3),
          b = rnd(1, 3),
          c = pick([1, 2])
        return P(
          `Un tanque mide ${a} m × ${b} m × ${c} m. ¿Cuántos litros entran? (1 m³ = 1000 litros)`,
          a * b * c * 1000,
          [a * b * c * 100, a * b * c, (a + b + c) * 1000],
          'Calcula los m³ y conviértelos a litros.',
          `${a} × ${b} × ${c} = ${a * b * c} m³ = ${a * b * c * 1000} litros.`,
          (x) => `${num(x)} litros`,
        )
      },
      L: (t) => {
        const q = t === 'a' ? pick([10, 20, 25]) : pick([15, 30, 40]),
          min = rnd(4, 20),
          v = q * min
        return P(
          `Un tanque de ${v} litros se llena con un grifo que echa ${q} litros por minuto. ¿Cuántos minutos tarda?`,
          min,
          [v - q, v * q, min * 2],
          '¿Cuántas veces entra lo que echa en un minuto en el total?',
          `${v} ÷ ${q} = ${min} minutos.`,
          (x) => `${num(x)} minutos`,
        )
      },
    },
  },
  {
    clave: 'log-triangulo',
    nombre: 'Triángulos',
    gen: {
      N: (t) => {
        if (t === 'a') {
          const a = rnd(30, 80),
            b = rnd(20, 150 - a)
          return P(
            `Un triángulo tiene ángulos de ${a}° y ${b}°. ¿Cuánto mide el tercero?`,
            180 - a - b,
            [360 - a - b, a + b, 90 - a + b],
            'Los tres ángulos de un triángulo suman 180°.',
            `180 − ${a} − ${b} = ${180 - a - b}°.`,
            (x) => `${num(x)}°`,
          )
        }
        const [x, y, z] = pick(TERNAS)
        return P(
          `Los catetos de un triángulo rectángulo miden ${x} cm y ${y} cm. ¿Cuánto mide la hipotenusa?`,
          z,
          [x + y, Math.round(z * 1.4), y + 1],
          'Hipotenusa² = cateto² + cateto².',
          `${x}² + ${y}² = ${x * x + y * y}. √${x * x + y * y} = ${z} cm.`,
          (v) => `${num(v)} cm`,
        )
      },
      P: (t) => {
        if (t === 'a') {
          const d = rnd(20, 80) * 2
          return P(
            `En un triángulo isósceles, el ángulo distinto mide ${d}°. ¿Cuánto mide cada uno de los otros dos?`,
            (180 - d) / 2,
            [180 - d, d / 2, 90 - d / 2 + 10],
            'Los otros dos son iguales y entre los tres suman 180°.',
            `(180 − ${d}) ÷ 2 = ${(180 - d) / 2}°.`,
            (x) => `${num(x)}°`,
          )
        }
        const [x, y, z] = pick(TERNAS)
        return P(
          `La hipotenusa de un triángulo rectángulo mide ${z} cm y un cateto ${x} cm. ¿Cuánto mide el otro cateto?`,
          y,
          [z - x, z + x, Math.round((z + x) / 2)],
          'Cateto² = hipotenusa² − cateto².',
          `${z}² − ${x}² = ${z * z - x * x}. √${z * z - x * x} = ${y} cm.`,
          (v) => `${num(v)} cm`,
        )
      },
      L: (t) => {
        if (t === 'a') {
          const a = rnd(30, 70),
            b = rnd(30, 70)
          return P(
            `Dos ángulos interiores de un triángulo miden ${a}° y ${b}°. ¿Cuánto mide el ángulo exterior del tercer vértice?`,
            a + b,
            [180 - a - b, 360 - a - b, 90],
            'Un ángulo exterior es igual a la suma de los dos interiores que no están a su lado.',
            `${a} + ${b} = ${a + b}°.`,
            (x) => `${num(x)}°`,
          )
        }
        const [x, y, z] = pick(TERNAS)
        return P(
          `Una escalera de ${z} m está apoyada en una pared. Su pie está a ${x} m de la pared. ¿A qué altura llega?`,
          y,
          [z - x, z, z + x],
          'La escalera, la pared y el piso forman un triángulo rectángulo: la escalera es la hipotenusa.',
          `${z}² − ${x}² = ${z * z - x * x}. √${z * z - x * x} = ${y} m.`,
          (v) => `${num(v)} m`,
        )
      },
    },
  },
  {
    clave: 'log-potencia',
    nombre: 'Potencias y raíces',
    gen: {
      N: () => {
        const b = rnd(2, 12),
          e = b <= 5 ? pick([2, 3]) : 2
        return P(
          `¿Cuánto es ${b}${e === 2 ? '²' : '³'}?`,
          b ** e,
          [b * e, b + e, b ** e + b],
          `${b}${e === 2 ? '²' : '³'} es ${b} multiplicado por sí mismo ${e} veces.`,
          `${Array(e).fill(b).join(' × ')} = ${b ** e}.`,
        )
      },
      P: () => {
        const r = rnd(4, 20)
        return P(
          `¿Cuánto es √${r * r}?`,
          r,
          [(r * r) / 2, r + 1, r * 2],
          '¿Qué número multiplicado por sí mismo da ' + r * r + '?',
          `${r} × ${r} = ${r * r}, entonces √${r * r} = ${r}.`,
        )
      },
      L: (t) => {
        if (t === 'a') {
          const h = rnd(3, 10)
          return P(
            `Unas bacterias se duplican cada hora. Si empiezas con 1, ¿cuántas hay después de ${h} horas?`,
            2 ** h,
            [2 * h, h * h, 2 ** (h - 1)],
            'Cada hora se multiplica por 2: 1, 2, 4, 8…',
            `2 elevado a ${h} = ${2 ** h}.`,
          )
        }
        const a = rnd(2, 9),
          m = rnd(2, 6),
          n = rnd(2, 6)
        return P(
          `${a}^${m} × ${a}^${n} = ${a}^?`,
          m + n,
          [m * n, Math.abs(m - n) || m + n + 1, m + n + 1],
          'Al multiplicar potencias de la misma base, los exponentes se suman.',
          `${a}^${m} × ${a}^${n} = ${a}^(${m} + ${n}) = ${a}^${m + n}.`,
        )
      },
    },
  },
  {
    clave: 'log-sucesion',
    nombre: 'Sucesiones',
    gen: {
      N: () => {
        const a = rnd(1, 20),
          d = rnd(2, 9),
          s = [a, a + d, a + 2 * d, a + 3 * d]
        return P(
          `¿Qué número sigue? ${s.join(', ')}, …`,
          a + 4 * d,
          [a + 3 * d + 1, a + 5 * d, a + 4 * d + d - 1],
          '¿Cuánto aumenta de un número al siguiente?',
          `Aumenta de ${d} en ${d}: ${a + 3 * d} + ${d} = ${a + 4 * d}.`,
        )
      },
      P: () => {
        const a = rnd(1, 10),
          d = rnd(2, 7),
          n = rnd(10, 30)
        return P(
          `En la sucesión ${a}, ${a + d}, ${a + 2 * d}, ${a + 3 * d}, … ¿qué número está en el lugar ${n}?`,
          a + (n - 1) * d,
          [a + n * d, n * d, a + (n - 2) * d],
          `El primero es ${a} y a partir de ahí se suma ${d} cada vez: ¿cuántas veces hasta el lugar ${n}?`,
          `${a} + (${n} − 1) × ${d} = ${a + (n - 1) * d}.`,
        )
      },
      L: (t) => {
        if (t === 'a') {
          const a = rnd(1, 5),
            r = pick([2, 3])
          return P(
            `¿Qué número sigue? ${a}, ${a * r}, ${a * r * r}, ${a * r ** 3}, …`,
            a * r ** 4,
            [a * r ** 3 + a * r, a * r ** 3 + (a * r ** 3 - a * r * r), a * r ** 3 * 2 + 1],
            '¿Se suma o se multiplica? Divide un número entre el anterior.',
            `Cada número se multiplica por ${r}: ${a * r ** 3} × ${r} = ${a * r ** 4}.`,
          )
        }
        const d = rnd(2, 7),
          b = pick([-3, -2, -1, 1, 2, 3, 4, 5, 6]),
          s = [1, 2, 3, 4].map((n) => d * n + b)
        const f = (k, c) => `${k}n ${c < 0 ? '−' : '+'} ${Math.abs(c)}`
        return P(
          `¿Cuál es la regla de la sucesión ${s.join(', ')}, …? (n es el lugar)`,
          0,
          [f(d, b + d), f(b + d, 0).replace(' + 0', ''), f(d + 1, b - 1)],
          'Lo que aumenta cada vez va delante de la n. Después prueba con n = 1.',
          `Aumenta ${d}: ${d}n. Para n = 1 da ${d}; hay que ${b < 0 ? 'restar' : 'sumar'} ${Math.abs(b)} para llegar a ${s[0]}.`,
          () => f(d, b),
        )
      },
    },
  },
  {
    clave: 'log-ahorro',
    nombre: 'Ahorro e interés',
    gen: {
      N: () => {
        const s = rnd(5, 30),
          w = rnd(4, 20)
        return P(
          `Ahorras ${bs(s)} cada semana. ¿Cuánto juntas en ${w} semanas?`,
          s * w,
          [s + w, s * w - s, s * (w + 1)],
          'Es la misma cantidad muchas veces: multiplica.',
          `${s} × ${w} = ${s * w}.`,
          bs,
        )
      },
      P: () => {
        const c = rnd(5, 50) * 100,
          r = pick([4, 5, 6, 8, 10])
        return P(
          `Depositas ${bs(c)} en un banco que paga ${r} % de interés al año. ¿Cuánto interés ganas en un año?`,
          (c * r) / 100,
          [c + (c * r) / 100, (c * r) / 10, c / r],
          'El interés es el porcentaje del dinero depositado.',
          `${r} % de ${c} = ${num((c * r) / 100)}.`,
          bs,
        )
      },
      L: (t) => {
        const c = rnd(10, 50) * 100,
          r = pick([5, 10])
        if (t === 'a') {
          const a = rnd(2, 4)
          return P(
            `Prestas ${bs(c)} al ${r} % de interés simple por año. ¿Cuánto te devuelven en total después de ${a} años?`,
            c + (c * r * a) / 100,
            [(c * r * a) / 100, c + (c * r) / 100, c * (1 + r / 100) ** a],
            'Interés simple: cada año ganas lo mismo. Al final, súmalo al capital.',
            `Interés por año: ${num((c * r) / 100)}. × ${a} = ${num((c * r * a) / 100)}. Total: ${num(c + (c * r * a) / 100)}.`,
            bs,
          )
        }
        const f = c * (1 + r / 100) ** 2
        return P(
          `Depositas ${bs(c)} al ${r} % de interés COMPUESTO anual. ¿Cuánto tienes después de 2 años?`,
          f,
          [c + (2 * c * r) / 100, c * (1 + r / 100), (2 * c * r) / 100],
          'En el interés compuesto, el segundo año se gana interés sobre lo del primer año.',
          `Año 1: ${c} × ${num(1 + r / 100)} = ${num(c * (1 + r / 100))}. Año 2: × ${num(1 + r / 100)} = ${num(f)}.`,
          bs,
        )
      },
    },
  },
  {
    clave: 'log-viaje',
    nombre: 'Viajes y velocidad',
    gen: {
      N: () => {
        const v = rnd(4, 9) * 10,
          h = rnd(2, 6)
        return P(
          `Un bus va a ${v} km/h durante ${h} horas. ¿Cuántos km recorre?`,
          v * h,
          [v + h, v * h + v, v / h],
          'Distancia = velocidad × tiempo.',
          `${v} × ${h} = ${v * h} km.`,
          (x) => `${num(x)} km`,
        )
      },
      P: () => {
        const v = rnd(4, 9) * 10,
          h = rnd(2, 8)
        return P(
          `De una ciudad a otra hay ${v * h} km. Un bus va a ${v} km/h. ¿Cuántas horas tarda?`,
          h,
          [v * h - v, h + 1, (v * h) / 100],
          'Tiempo = distancia ÷ velocidad.',
          `${v * h} ÷ ${v} = ${h} horas.`,
          (x) => `${num(x)} horas`,
        )
      },
      L: (t) => {
        if (t === 'a') {
          const v = pick([40, 60, 80]),
            m = pick([15, 30, 45]),
            h = rnd(1, 4),
            d = v * h + (v * m) / 60
          const txt = (hh, mm) => `${hh} h ${mm} min`
          return P(
            `Un auto va a ${v} km/h y debe recorrer ${num(d)} km. ¿Cuánto tarda?`,
            0,
            [
              txt(h, m * 2 > 59 ? 50 : m * 2),
              txt(h + 1, 0),
              `${num(d / v).replace(',', ' h ')} min`,
            ],
            'Divide la distancia entre la velocidad y convierte la parte decimal a minutos.',
            `${num(d)} ÷ ${v} = ${num(d / v)} horas = ${txt(h, m)}.`,
            () => txt(h, m),
          )
        }
        const v1 = rnd(4, 8) * 10,
          v2 = rnd(4, 8) * 10,
          h = rnd(2, 5)
        return P(
          `Dos buses salen a la vez de dos ciudades separadas por ${(v1 + v2) * h} km, uno hacia el otro, a ${v1} y ${v2} km/h. ¿En cuántas horas se cruzan?`,
          h,
          [((v1 + v2) * h) / v1, ((v1 + v2) * h) / Math.abs(v1 - v2 || 10), h * 2],
          'Se acercan sumando sus velocidades.',
          `Se acercan ${v1 + v2} km cada hora. ${(v1 + v2) * h} ÷ ${v1 + v2} = ${h} horas.`,
          (x) => `${num(x)} horas`,
        )
      },
    },
  },
  {
    clave: 'log-escala',
    nombre: 'Mapas y escalas',
    gen: {
      N: () => {
        const cm = rnd(2, 15)
        return P(
          `En un mapa a escala 1 : 100 000, dos pueblos están a ${cm} cm. ¿Cuántos km hay en realidad? (1 km = 100 000 cm)`,
          cm,
          [cm * 10, cm * 100, cm / 10],
          'En esta escala, 1 cm del mapa son 100 000 cm reales.',
          `${cm} cm × 100 000 = ${cm * 100000} cm = ${cm} km.`,
          (x) => `${num(x)} km`,
        )
      },
      P: () => {
        const cm = rnd(2, 12) * 2
        return P(
          `En un mapa a escala 1 : 50 000, un río mide ${cm} cm. ¿Cuántos km mide en realidad?`,
          cm / 2,
          [cm, cm * 5, cm * 2],
          '50 000 cm son medio kilómetro.',
          `${cm} × 50 000 = ${cm * 50000} cm = ${num(cm / 2)} km.`,
          (x) => `${num(x)} km`,
        )
      },
      L: (t) => {
        const esc = t === 'a' ? 100000 : pick([200000, 250000]),
          kmPorCm = esc / 100000,
          km = kmPorCm * rnd(3, 12)
        return P(
          `Dos ciudades están a ${km} km. ¿A cuántos cm estarán en un mapa a escala 1 : ${miles(esc)}?`,
          km / kmPorCm,
          [km, km * kmPorCm, km / 10],
          `Primero averigua cuántos km representa 1 cm del mapa.`,
          `1 cm = ${num(kmPorCm)} km. ${km} ÷ ${num(kmPorCm)} = ${num(km / kmPorCm)} cm.`,
          (x) => `${num(x)} cm`,
        )
      },
    },
  },
  {
    clave: 'log-cambio',
    nombre: 'Monedas y medidas',
    gen: {
      N: () => {
        const tc = pick([6, 7, 8]),
          d = rnd(5, 40)
        return P(
          `Si 1 dólar equivale a Bs ${tc}, ¿cuántos bolivianos son ${d} dólares?`,
          d * tc,
          [d + tc, d / tc, d * tc + tc],
          'Cada dólar vale ' + tc + ' bolivianos.',
          `${d} × ${tc} = ${d * tc}.`,
          bs,
        )
      },
      P: () => {
        const tc = pick([6, 7, 8]),
          d = rnd(5, 40)
        return P(
          `Si 1 dólar equivale a Bs ${tc}, ¿cuántos dólares son ${bs(d * tc)}?`,
          d,
          [d * tc * tc, d * tc - tc, d + tc],
          'Ahora es al revés: divide.',
          `${d * tc} ÷ ${tc} = ${d} dólares.`,
          (x) => `${num(x)} dólares`,
        )
      },
      L: (t) => {
        if (t === 'a') {
          const p = pick([6, 7, 8, 10, 12]),
            ml = pick([250, 500, 750])
          return P(
            `Un litro de leche cuesta ${bs(p)}. ¿Cuánto cuestan ${ml} ml al mismo precio?`,
            (p * ml) / 1000,
            [(p * ml) / 100, p - ml / 100, p / 4],
            '1 litro = 1000 ml. ¿Qué parte del litro son ' + ml + ' ml?',
            `${ml} ml = ${num(ml / 1000)} litros. ${num(ml / 1000)} × ${p} = ${num((p * ml) / 1000)}.`,
            bs,
          )
        }
        const v = pick([18, 36, 54, 72, 90, 108, 126, 144, 162])
        return P(
          `Un auto va a ${v} km/h. ¿Cuántos metros recorre por segundo?`,
          v / 3.6,
          [v * 3.6, v / 60, (v * 1000) / 60],
          '1 km = 1000 m y 1 hora = 3600 segundos.',
          `${v} × 1000 ÷ 3600 = ${num(v / 3.6)} m/s.`,
          (x) => `${num(x)} m/s`,
        )
      },
    },
  },
  {
    clave: 'log-enteros',
    nombre: 'Enteros y tarifas',
    gen: {
      N: (t) => {
        if (t === 'a') {
          const min = rnd(-12, -1),
            max = rnd(5, 22)
          return P(
            `En Uyuni la mínima fue −${-min} °C y la máxima ${max} °C. ¿Cuántos grados subió la temperatura?`,
            max - min,
            [max + min, max, Math.abs(min)],
            'Cuenta desde la mínima hasta el 0 y luego hasta la máxima.',
            `De −${-min} a 0 son ${-min}; de 0 a ${max} son ${max}. ${-min} + ${max} = ${max - min}.`,
            (x) => `${num(x)} °C`,
          )
        }
        const f = rnd(10, 40),
          k = pick([0.5, 1, 1.5, 2]),
          m = rnd(10, 60)
        return P(
          `Un plan de celular cobra ${bs(f)} fijos más ${bs(k)} por minuto. ¿Cuánto pagas si hablas ${m} minutos?`,
          f + k * m,
          [k * m, f * m, f + m],
          'Costo = lo fijo + precio por minuto × minutos.',
          `${f} + ${num(k)} × ${m} = ${num(f + k * m)}.`,
          bs,
        )
      },
      P: (t) => {
        if (t === 'a') {
          const g = rnd(20, 90),
            p = rnd(30, 120),
            g2 = rnd(10, 60)
          if (g - p + g2 === 0) return LOGICA[18].gen.P(t)
          return P(
            `Una tienda ganó Bs ${g} el lunes, perdió Bs ${p} el martes y ganó Bs ${g2} el miércoles. ¿Cuál es el resultado de los tres días?`,
            0,
            [
              `Bs ${g + p + g2}`,
              `Bs ${num(Math.abs(g - p + g2) + 10)}`,
              `Bs ${num(Math.abs(g - p + g2))} ${g - p + g2 >= 0 ? 'de pérdida' : 'de ganancia'}`,
            ],
            'Ganar suma; perder resta.',
            `${g} − ${p} + ${g2} = ${g - p + g2}.`,
            () =>
              `Bs ${num(Math.abs(g - p + g2))} ${g - p + g2 >= 0 ? 'de ganancia' : 'de pérdida'}`,
          )
        }
        const f = rnd(10, 40),
          k = pick([1, 2]),
          m = rnd(10, 50)
        return P(
          `Un plan cobra ${bs(f)} fijos más ${bs(k)} por minuto. Pagaste ${bs(f + k * m)}. ¿Cuántos minutos hablaste?`,
          m,
          [(f + k * m) / k, m + f, (f + k * m) / (k + 1)],
          'Quita primero lo fijo.',
          `${f + k * m} − ${f} = ${k * m}. ${k * m} ÷ ${k} = ${m} minutos.`,
          (x) => `${num(x)} minutos`,
        )
      },
      L: (t) => {
        if (t === 'a') {
          const b = rnd(5, 40),
            g = rnd(20, 300)
          return P(
            `Un buzo está a ${b} m bajo el nivel del lago y un ave vuela a ${g} m sobre el agua. ¿Qué distancia vertical los separa?`,
            b + g,
            [g - b, g, b],
            'Uno está en −' + b + ' y el otro en +' + g + '.',
            `${g} − (−${b}) = ${g} + ${b} = ${b + g} m.`,
            (x) => `${num(x)} m`,
          )
        }
        const fa = rnd(10, 30),
          ka = 2,
          fb = fa + rnd(2, 6) * 5,
          kb = 1,
          m = fb - fa
        return P(
          `Plan A: ${bs(fa)} fijos + Bs ${ka} por minuto. Plan B: ${bs(fb)} fijos + Bs ${kb} por minuto. ¿Desde cuántos minutos cuestan lo mismo?`,
          m,
          [fb - fa + 1, fa + fb, (fb - fa) / 2],
          'Iguala los dos costos: ' + fa + ' + 2m = ' + fb + ' + m.',
          `${fa} + 2m = ${fb} + m → m = ${m} minutos. Después de eso conviene el B.`,
          (x) => `${num(x)} minutos`,
        )
      },
    },
  },
]

export const JUEGOS_LOGICA = LOGICA

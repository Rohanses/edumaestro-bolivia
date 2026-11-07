/**
 * «La tiendita de doña Rosa» (dueño, 07-11-2026): la estrategia del Pack
 * «La tiendita del curso» hecha juego para el Espacio familia. El niño compra
 * (doña Rosa atiende), atiende la tienda (cobra y da el cambio) o compra con
 * un monto fijo sin pasarse. Todo pasa dentro de la tienda: vitrina, mostrador,
 * caja registradora, monedero y cajón (components/familia/Tiendita.jsx).
 *
 * Aquí vive sólo la lógica, para poder probarla: precios creíbles por nivel,
 * que el monedero siempre alcance, que el cambio nunca salga negativo (las
 * restas van del mayor al menor) y la ayuda de «contar hacia arriba».
 */

// rnd y mezclar propios: este archivo no depende de los generadores.
export const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))
export const mezclar = (xs) => {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}
export const r2 = (v) => Math.round(v * 100) / 100
export const num = (v) =>
  Number.isInteger(r2(v)) ? String(r2(v)) : r2(v).toFixed(2).replace('.', ',')
export const bs = (v) => `Bs ${num(v)}`

/** En qué aprendizaje de cada grado entra la tiendita (Anexo 1, Matemática). */
export const APRENDIZAJE_TIENDITA = {
  1: 'mat-1-n-f1', // adiciones y sustracciones
  2: 'mat-2-n-f0', // problemas de adición y sustracción
  3: 'mat-3-n-f0', // multiplicación y división (cantidades × precio)
  4: 'mat-4-n-f0',
  5: 'mat-5-n-f0', // operaciones combinadas
  6: 'mat-6-n-f0', // problemas con decimales: los centavos
}
export const tieneTiendita = (id) => Object.values(APRENDIZAJE_TIENDITA).includes(id)
const gradoDe = (id) => Number(String(id).split('-')[1])

/**
 * Las reglas de cada nivel de la tienda. `cartera` es lo que trae el niño al
 * comprar; `caja`, los compartimentos del cajón al atender (se toma sin límite).
 */
export const NIVELES_TIENDA = {
  N: { items: 2, cant: 1, cartera: [1, 1, 1, 2, 2, 5, 5], caja: [1, 2, 5], presu: 10 },
  P: { items: 2, cant: 2, cartera: [1, 2, 5, 10, 10, 20, 20], caja: [1, 2, 5, 10, 20], presu: 50 },
  L: {
    items: 3,
    cant: 1,
    cartera: [10, 20, 50, 50, 100, 100, 200],
    caja: [1, 2, 5, 10, 20, 50, 100],
    presu: 300,
  },
  C: {
    items: 2,
    cant: 2,
    cartera: [0.5, 0.5, 1, 1, 2, 5, 10, 20],
    caja: [0.5, 1, 2, 5, 10],
    presu: 20,
  },
}

/**
 * El nivel de la tienda según el grado y el escalón del niño en ese
 * aprendizaje: en 1.° no hay billetes de 100, y en 6.° entran los centavos.
 */
export function nivelTienda(id, escalon) {
  const k = { N: 0, P: 1, L: 2, OK: 2 }[escalon] ?? 0
  const tabla = {
    1: ['N', 'N', 'P'],
    2: ['N', 'P', 'P'],
    3: ['P', 'P', 'L'],
    4: ['P', 'L', 'L'],
    5: ['P', 'L', 'L'],
    6: ['P', 'C', 'C'],
  }
  return (tabla[gradoDe(id)] ?? tabla[2])[k]
}

/** Productos con foto 3D (public/familia/tiendita/) y precios creíbles por nivel. */
export const PRODUCTOS_TIENDA = [
  {
    id: 'choclo',
    s: 'choclo',
    p: 'choclos',
    pr: { N: [1, 3], P: [2, 5], L: [12, 25], C: [1.5, 3.5] },
  },
  {
    id: 'huevos',
    s: 'maple de huevos',
    p: 'maples de huevos',
    pr: { N: [4, 5], P: [12, 15], L: [28, 35], C: [9.5, 12.5] },
  },
  {
    id: 'naranja',
    s: 'naranja',
    p: 'naranjas',
    pr: { N: [1, 2], P: [1, 3], L: [10, 20], C: [0.5, 1.5] },
  },
  {
    id: 'marraqueta',
    s: 'marraqueta',
    p: 'marraquetas',
    pr: { N: [1, 1], P: [1, 2], L: [10, 20], C: [0.5, 1] },
  },
  {
    id: 'papas',
    s: 'bolsa de papas',
    p: 'bolsas de papas',
    pr: { N: [3, 5], P: [8, 15], L: [40, 60], C: [6.5, 9.5] },
  },
  {
    id: 'saltena',
    s: 'salteña',
    p: 'salteñas',
    pr: { N: [3, 5], P: [5, 7], L: [20, 40], C: [5.5, 7.5] },
  },
  {
    id: 'manzana',
    s: 'manzana',
    p: 'manzanas',
    pr: { N: [1, 2], P: [1, 3], L: [10, 20], C: [0.5, 1.5] },
  },
  {
    id: 'platanos',
    s: 'mano de plátanos',
    p: 'manos de plátanos',
    pr: { N: [3, 5], P: [5, 8], L: [15, 30], C: [3.5, 6.5] },
  },
  {
    id: 'tomate',
    s: 'tomate',
    p: 'tomates',
    pr: { N: [1, 2], P: [1, 3], L: [10, 15], C: [0.5, 1.5] },
  },
  {
    id: 'zanahoria',
    s: 'zanahoria',
    p: 'zanahorias',
    pr: { N: [1, 2], P: [1, 2], L: [10, 15], C: [0.5, 1] },
  },
  {
    id: 'cuaderno',
    s: 'cuaderno',
    p: 'cuadernos',
    pr: { N: [3, 5], P: [6, 12], L: [25, 45], C: [5.5, 9.5] },
  },
  {
    id: 'lapiz',
    s: 'lápiz',
    p: 'lápices',
    pr: { N: [1, 2], P: [1, 3], L: [10, 15], C: [0.5, 1.5] },
  },
  {
    id: 'crayones',
    s: 'caja de crayones',
    p: 'cajas de crayones',
    pr: { N: [4, 5], P: [8, 12], L: [30, 45], C: [6.5, 9.5] },
  },
  {
    id: 'libro',
    s: 'libro de cuentos',
    p: 'libros de cuentos',
    pr: { N: [5, 5], P: [15, 20], L: [50, 90], C: [10.5, 12.5] },
  },
  {
    id: 'mochila',
    s: 'mochila',
    p: 'mochilas',
    pr: { N: [5, 5], P: [15, 20], L: [95, 150], C: [11.5, 12.5] },
  },
]
export const fotoTienda = (nombre) => `/familia/tiendita/${nombre}.webp`
export const cuantos = (x, n) => `${n} ${n === 1 ? x.s : x.p}`
export const QUIENES = [
  ['Mamá', 'mamá'],
  ['Papá', 'papá'],
  ['La abuela', 'la abuela'],
  ['Tu tío', 'tu tío'],
  ['Tu hermana', 'tu hermana'],
]

export function precioTienda(x, nv) {
  const [a, b] = x.pr[nv]
  return nv === 'C' ? rnd(a * 2, b * 2) / 2 : rnd(a, b)
}
export const totalDe = (el) => r2(el.reduce((s, e) => s + e.n * e.v, 0))
export const sumaTexto = (el) =>
  el.flatMap((e) => Array.from({ length: e.n }, () => num(e.v))).join(' + ')

/** Billetes y monedas que forman una cantidad, del más grande al más chico. */
export function desglose(total) {
  const out = []
  let t = r2(total)
  for (const v of [200, 100, 50, 20, 10, 5, 2, 1, 0.5])
    while (t >= v - 1e-9) {
      out.push(v)
      t = r2(t - v)
    }
  return out
}

/** El monedero siempre alcanza: si el nivel trae poco, se suman billetes. */
export function asegurar(base, meta) {
  const tot = base.reduce((a, b) => a + b, 0)
  if (tot >= meta - 1e-9) return base
  return [...base, ...desglose(Math.ceil(meta - tot + 1e-9))].sort((a, b) => a - b)
}

/**
 * Contar hacia arriba, del precio a lo que se pagó, saltando al siguiente
 * número «redondo» (5, 10, 50…): 32 → 35 → 40. Devuelve [[salto, llega], …].
 */
export function saltos(desde, hasta) {
  const sig = (x) => {
    for (const m of [0.5, 1, 5, 10, 50, 100, 1000]) {
      const q = x / m
      if (Math.abs(q - Math.round(q)) > 1e-9) {
        const n = r2(Math.ceil(q) * m)
        return n <= hasta + 1e-9 ? n : hasta
      }
    }
    return hasta
  }
  const pasos = []
  let x = r2(desde)
  for (let g = 0; x < hasta - 1e-9 && g < 10; g++) {
    const n = sig(x)
    pasos.push([r2(n - x), n])
    x = n
  }
  return pasos
}

/** Cuatro respuestas: la correcta y tres creíbles, nunca negativas ni cero. */
export function opcionesTienda(ok, extra, nv) {
  const set = new Set([r2(ok)])
  for (const e of mezclar(extra)) {
    if (set.size >= 4) break
    const v = r2(e)
    if (v > 0 && !set.has(v)) set.add(v)
  }
  const paso = nv === 'C' ? 0.5 : nv === 'L' ? 10 : 1
  for (let k = 1; set.size < 4; k = k > 0 ? -k : -k + 1) {
    const v = r2(ok + k * paso)
    if (v > 0) set.add(v)
  }
  return mezclar([...set])
}

function pedido(nv) {
  const cfg = NIVELES_TIENDA[nv]
  const elegidos = mezclar(PRODUCTOS_TIENDA)
    .slice(0, cfg.items)
    .map((x) => ({ x, n: cfg.cant > 1 && Math.random() < 0.5 ? 2 : 1, v: precioTienda(x, nv) }))
  const productos = mezclar([
    ...elegidos.map((e) => e.x),
    ...mezclar(PRODUCTOS_TIENDA.filter((p) => !elegidos.some((e) => e.x === p))).slice(
      0,
      8 - elegidos.length,
    ),
  ])
  const precios = Object.fromEntries(
    productos.map((p) => [p.id, elegidos.find((e) => e.x === p)?.v ?? precioTienda(p, nv)]),
  )
  return { elegidos, productos, precios, total: totalDe(elegidos) }
}

/** Ir a comprar: la lista de un familiar y la vitrina con 8 productos. */
export function nuevaCompra(nv) {
  return { ...pedido(nv), quien: QUIENES[rnd(0, QUIENES.length - 1)] }
}

/** Atender: el pedido de la clienta y el billete con que paga (siempre alcanza). */
export function nuevaVenta(nv) {
  const p = pedido(nv)
  const paga =
    nv === 'N'
      ? p.total % 5 === 0
        ? p.total + 5
        : Math.ceil(p.total / 5) * 5
      : ([10, 20, 50, 100, 200].find((b) => b > p.total) ?? Math.ceil((p.total + 1) / 100) * 100)
  return { ...p, paga, cambio: r2(paga - p.total) }
}

/** Con mi plata: 8 productos y un monto que no hay que pasar. */
export function nuevoPresu(nv) {
  const productos = mezclar(PRODUCTOS_TIENDA).slice(0, 8)
  return {
    presu: NIVELES_TIENDA[nv].presu,
    productos,
    precios: Object.fromEntries(productos.map((p) => [p.id, precioTienda(p, nv)])),
  }
}

/** Doña Rosa a veces da el cambio incompleto, para que el niño lo controle. */
export function cambioDeRosa(cambio, nv, falla) {
  if (!falla) return cambio
  const menos = nv === 'C' ? 0.5 : nv === 'L' ? 10 : 1
  return cambio - menos > 0 ? r2(cambio - menos) : cambio
}

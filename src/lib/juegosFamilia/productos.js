// Lo que se compra en la tiendita, la feria o el mercado (dueño, 07-11-2026:
// «todo el tiempo usas el ejemplo de pan y leche, diversifica»). Los problemas
// de compra sacan de aquí sus productos para que cada ronda traiga otros.
//
// `precio` es lo que cuesta de verdad, más o menos, en Bs: un problema no pone
// una pelota a Bs 2 ni un refresco a Bs 40. Los nombres no llevan cifras,
// porque las pistas de error leen los números de la pregunta.
// Sin importar generadores.js: él también usa este archivo.
const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))
const mezclar = (xs) => {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}

export const PRODUCTOS = [
  { e: '🥟', s: 'salteña', p: 'salteñas', f: true, precio: [3, 7], cuenta: true },
  { e: '🍊', s: 'mandarina', p: 'mandarinas', f: true, precio: [1, 2], cuenta: true },
  { e: '🌽', s: 'choclo', p: 'choclos', precio: [2, 5], cuenta: true },
  { e: '🥚', s: 'huevo', p: 'huevos', precio: [1, 2], cuenta: true },
  { e: '🍌', s: 'plátano', p: 'plátanos', precio: [1, 2], cuenta: true },
  { e: '🍎', s: 'manzana', p: 'manzanas', f: true, precio: [1, 3], cuenta: true },
  { e: '🍅', s: 'tomate', p: 'tomates', precio: [1, 2], cuenta: true },
  { e: '🥑', s: 'palta', p: 'paltas', f: true, precio: [2, 6], cuenta: true },
  { e: '🍪', s: 'galleta', p: 'galletas', f: true, precio: [1, 3], cuenta: true },
  { e: '🍬', s: 'dulce', p: 'dulces', precio: [1, 1], cuenta: true },
  { e: '🍞', s: 'pan', p: 'panes', precio: [1, 1], cuenta: true },
  { e: '🎈', s: 'globo', p: 'globos', precio: [1, 3], cuenta: true },
  { e: '✏️', s: 'lápiz', p: 'lápices', precio: [1, 4], cuenta: true },
  { e: '🍦', s: 'helado', p: 'helados', precio: [2, 6] },
  { e: '🧃', s: 'jugo', p: 'jugos', precio: [2, 6] },
  { e: '🥤', s: 'refresco', p: 'refrescos', precio: [3, 12] },
  { e: '📒', s: 'cuaderno', p: 'cuadernos', precio: [5, 15] },
  { e: '🖍️', s: 'caja de colores', p: 'cajas de colores', f: true, precio: [8, 25] },
  { e: '🍉', s: 'sandía', p: 'sandías', f: true, precio: [8, 20] },
  { e: '🍍', s: 'piña', p: 'piñas', f: true, precio: [6, 15] },
  { e: '🧀', s: 'queso', p: 'quesos', precio: [15, 35] },
  { e: '🧢', s: 'gorra', p: 'gorras', f: true, precio: [15, 40] },
  { e: '⚽', s: 'pelota', p: 'pelotas', f: true, precio: [15, 60] },
  { e: '🧦', s: 'par de medias', p: 'pares de medias', precio: [5, 15] },
  { e: '🎒', s: 'mochila', p: 'mochilas', f: true, precio: [40, 120] },
  { e: '👟', s: 'par de zapatillas', p: 'pares de zapatillas', precio: [60, 200] },
]

/** Quien hace la compra: que no sea siempre mamá. */
export const QUIENES = [
  'Mamá',
  'Papá',
  'La abuela',
  'El abuelo',
  'Mi tía',
  'Mi hermano',
  'Doña Rosa',
  'Don Jaime',
]

/** Quien vende, para tablas de ventas y problemas de la tienda. */
export const PUESTOS = [
  'la tiendita',
  'la feria',
  'el puesto de doña Rosa',
  'el mercado',
  'la tienda de la esquina',
]

/** «un pan», «una salteña». */
export const un = (x) => `${x.f ? 'una' : 'un'} ${x.s}`

/** «1 pan», «3 salteñas». */
export const cuantos = (x, n) => `${n} ${n === 1 ? x.s : x.p}`

/** «vendidos» / «vendidas», según el producto. */
export const concuerda = (x, palabra) => (x.f ? palabra.replace(/os$/, 'as') : palabra)

/** La primera en mayúscula, para empezar una oración o un título. */
export const mayus = (t) => t.charAt(0).toUpperCase() + t.slice(1)

/**
 * `k` productos distintos al azar. Con `precio` [desde, hasta] sólo entran los
 * que de verdad pueden costar eso; con `contables`, los que se cuentan uno a uno
 * (van en bolsas, platos o cajas).
 */
export function elegir(k = 1, { precio, contables } = {}) {
  let lista = PRODUCTOS
  if (contables) lista = lista.filter((x) => x.cuenta)
  if (precio) lista = lista.filter((x) => x.precio[0] <= precio[1] && x.precio[1] >= precio[0])
  if (lista.length < k) lista = PRODUCTOS
  return mezclar(lista).slice(0, k)
}

/** Un precio creíble para `x` dentro de [desde, hasta]. */
export function precioDe(x, desde, hasta) {
  const a = Math.max(desde, x.precio[0])
  const b = Math.min(hasta, x.precio[1])
  return a <= b ? rnd(a, b) : rnd(desde, hasta)
}

/**
 * Un producto distinto para cada precio ya sorteado (con decimales, por
 * ejemplo): sólo entran los que de verdad cuestan eso, más o menos un boliviano.
 */
export function elegirPara(precios, { contables } = {}) {
  const usados = new Set()
  return precios.map((v) => {
    let lista = PRODUCTOS.filter(
      (x) =>
        !usados.has(x) && (!contables || x.cuenta) && v >= x.precio[0] - 1 && v <= x.precio[1] + 1,
    )
    if (!lista.length) lista = PRODUCTOS.filter((x) => !usados.has(x))
    const x = mezclar(lista)[0]
    usados.add(x)
    return x
  })
}

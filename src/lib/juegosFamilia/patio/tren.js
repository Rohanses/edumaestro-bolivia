/**
 * «El tren de la oración» (Rincón de lectura, 1.° y 2.°). El niño engancha los
 * vagones (las palabras) en orden. La locomotora espera una palabra con
 * MAYÚSCULA y el último vagón es el punto: es lo que pide el Anexo 1 en
 * «Gramática y ortografía» de 1.° (mayúsculas, minúsculas y punto) y de 2.°
 * (además, la coma).
 *
 * La primera palabra viene dos veces, con mayúscula y sin ella: elegir bien es
 * parte del reto. Los nombres de personas y lugares sólo vienen con mayúscula,
 * en cualquier lugar de la oración.
 */
import { mezclar } from './comun.js'

export const APRENDIZAJE_TREN = { 1: 'cyl-1-go-f0', 2: 'cyl-2-go-f0' }

export const modosTren = (g) =>
  APRENDIZAJE_TREN[Number(g)]
    ? [
        {
          k: 'tren',
          nombre: 'Arma el tren',
          d: 'Pon las palabras en orden. Empieza con mayúscula y termina con punto.',
          ic: '🚂',
        },
      ]
    : []

// 1.°: oraciones cortas. N = 3 palabras, P = 4, L = 5 o con un nombre propio.
const O1 = {
  N: [
    'Mi gato duerme.',
    'La rana salta.',
    'El sol brilla.',
    'Ana come pan.',
    'El perro ladra.',
    'Tomás toma api.',
    'La llama camina.',
    'Mi mamá canta.',
    'El pato nada.',
    'Luis lee mucho.',
  ],
  P: [
    'La vaca come pasto.',
    'Mi papá hace pan.',
    'El loro dice hola.',
    'Wara tiene un sapo.',
    'La luna es blanca.',
    'Mi abuela teje chompas.',
    'El niño pinta flores.',
    'La micro va lento.',
  ],
  L: [
    'Mi hermano juega en Oruro.',
    'La llama de Inti es blanca.',
    'Mi tía vive en Sucre.',
    'El cóndor vuela muy alto.',
    'Rosa compra papas en la feria.',
    'El tren llega a Uyuni.',
    'Mi perro se llama Toby.',
    'Hoy vamos al lago Titicaca.',
  ],
}

// 2.°: con comas en las listas y oraciones más largas. Las listas van siempre
// al final de la oración: así se sabe qué palabras pueden cambiar de lugar
// («pan, queso y leche» o «queso, pan y leche» están bien las dos).
const O2 = {
  N: [
    'Mi gato juega con una pelota.',
    'La abuela cocina sopa de maní.',
    'Pedro vive en Cochabamba.',
    'El cóndor vuela sobre los cerros.',
    'Mi hermana dibuja una casa.',
    'Ayer llovió mucho en La Paz.',
  ],
  P: [
    'Compré pan, queso y leche.',
    'Tengo un perro, un gato y un loro.',
    'En la feria hay papas, habas y choclos.',
    'Mi mochila es roja, grande y nueva.',
    'En el recreo jugamos fútbol, vóley y ronda.',
    'Me gustan el api, el pastel y el buñuelo.',
  ],
  L: [
    'Voy a natación el lunes, el martes y el jueves.',
    'En las vacaciones visitamos Potosí, Sucre y Tarija.',
    'Mi abuelo cría ovejas, llamas, chanchos y gallinas.',
    'Para el almuerzo hay sopa, arroz, papa y ensalada.',
    'En el mercado Rosa compró manzanas, uvas y duraznos.',
  ],
}

// Nombres propios: siempre con mayúscula, y nunca se ofrecen en minúscula.
const PROPIOS = new Set([
  'Ana',
  'Tomás',
  'Luis',
  'Wara',
  'Oruro',
  'Inti',
  'Sucre',
  'Rosa',
  'Uyuni',
  'Toby',
  'Titicaca',
  'Pedro',
  'Cochabamba',
  'La Paz',
  'Paz',
  'Potosí',
  'Tarija',
])

/** «Compré pan, queso y leche.» → ['Compré', 'pan', ',', 'queso', 'y', 'leche', '.'] */
export function vagonesDe(oracion) {
  return oracion
    .replace(/([,.])/g, ' $1')
    .split(/\s+/)
    .filter(Boolean)
}

/** Las palabras unidas como se escriben: sin espacio antes de la coma ni del punto. */
export const escribir = (piezas) => piezas.join(' ').replace(/\s+([,.])/g, '$1')

const minuscula = (p) => p[0].toLowerCase() + p.slice(1)

function reto(oracion, nivel) {
  const buenas = vagonesDe(oracion)
  const primera = buenas[0]
  const fichas = [...buenas]
  // La primera en minúscula como trampa, salvo que sea un nombre propio.
  if (!PROPIOS.has(primera)) fichas.push(minuscula(primera))
  // Desde 🌿 sobra una coma (en 1.°, en lugar de un punto).
  if (nivel !== 'N' && !buenas.includes(',')) fichas.push(',')
  return { tipo: 'tren', oracion, buenas, fichas: mezclar(fichas) }
}

export function armarTren(g, nivel = 'N') {
  const n = nivel === 'OK' ? 'L' : nivel
  const banco = Number(g) === 2 ? O2 : O1
  // Seis oraciones: las del nivel y, si faltan, las del nivel de abajo.
  const del = mezclar(banco[n])
  const abajo = mezclar(n === 'L' ? banco.P : banco.N).filter((o) => !del.includes(o))
  return [...del, ...abajo].slice(0, 6).map((o) => reto(o, n))
}

export const inicialTren = () => []

export const formadas = (r, v) => (v ?? []).map((i) => r.fichas[i])

/**
 * Las posiciones de las cosas de la lista: la palabra antes de cada coma, la
 * de antes de la «y» y la última. Pueden ir en cualquier orden; lo demás no.
 */
export function enLista(buenas) {
  if (!buenas.includes(',')) return []
  const k = buenas.indexOf(',')
  const ult = buenas.length - 2
  return buenas
    .map((p, i) => i)
    .filter((i) => i >= k - 1 && (buenas[i + 1] === ',' || buenas[i + 1] === 'y' || i === ult))
}

/** ¿Es la oración, con las cosas de la lista en otro orden? */
export function esValida(r, hecho) {
  if (hecho.length !== r.buenas.length) return false
  const lista = enLista(r.buenas)
  const fuera = r.buenas.every((p, i) => lista.includes(i) || hecho[i] === p)
  const a = lista.map((i) => r.buenas[i]).sort()
  const b = lista.map((i) => hecho[i]).sort()
  return fuera && a.every((x, i) => x === b[i])
}

export function revisarTren(r, v) {
  const hecho = formadas(r, v)
  if (!hecho.length) return { ok: false, msg: 'Toca la palabra que va en la locomotora.' }
  if (esValida(r, hecho)) return { ok: true, msg: `¡El tren está listo! «${escribir(hecho)}»` }
  if (hecho[0] !== r.buenas[0] && hecho[0].toLowerCase() === r.buenas[0].toLowerCase())
    return { ok: false, msg: 'La oración empieza con mayúscula. Cambia la primera palabra.' }
  if (hecho.at(-1) !== '.' && hecho.length >= r.buenas.length - 1)
    return { ok: false, msg: 'Al final de la oración va el punto.' }
  const faltaComa = r.buenas.includes(',') && !hecho.includes(',')
  if (faltaComa && hecho.length >= r.buenas.length - 2)
    return { ok: false, msg: 'Cuando nombramos varias cosas, las separamos con coma.' }
  return { ok: false, msg: 'Lee tu tren en voz alta. ¿Se entiende? Cambia el orden.' }
}

export function pistaTren(r, v) {
  const hecho = formadas(r, v)
  // La primera pieza donde se equivocó, o la que sigue.
  const k = hecho.findIndex((p, i) => p !== r.buenas[i])
  const i = k < 0 ? hecho.length : k
  const p = r.buenas[i]
  if (i === 0) return `La locomotora lleva «${p}», con mayúscula.`
  if (p === '.') return 'Ya están todas las palabras: falta el punto.'
  if (p === ',') return 'Aquí va una coma: estás nombrando varias cosas.'
  return k >= 0
    ? `Hasta «${r.buenas.slice(0, i).join(' ')}» va bien. Después va «${p}».`
    : `Después va «${p}».`
}

export const respuestaTren = (r) => {
  const usadas = new Set()
  return r.buenas.map((b) => {
    const i = r.fichas.findIndex((f, k) => f === b && !usadas.has(k))
    usadas.add(i)
    return i
  })
}

export const enunciadoTren = (r) => ({
  titulo: 'Arma la oración en el tren',
  sub: r.buenas.includes(',')
    ? 'Empieza con mayúscula, separa con coma y termina con punto.'
    : 'Empieza con mayúscula y termina con punto.',
})

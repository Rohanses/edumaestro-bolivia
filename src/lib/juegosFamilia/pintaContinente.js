/**
 * «Pinta tu continente» (dueño, 25-11-2026): «cuando se le pida decir de qué
 * país es la bandera, luego la ubique en el globo terráqueo, que diga cuál es
 * su capital y que se pinte con su bandera, y así hasta completar el
 * continente». Eligió empezar con toda América (35 países).
 *
 * Cada país pasa por tres pasos —bandera, ubicarlo en el globo, capital— y
 * queda pintado con su bandera para siempre. Se juega por tramos cortos
 * (4 países, unos 5 minutos) con un repaso de 2 países ya pintados al volver.
 *
 * Empieza por casa: Bolivia y sus 5 vecinos. Así casi siempre hay un país ya
 * pintado al lado del que busca, y la pista lo usa («Paraguay es vecino de
 * Bolivia, que ya pintaste»). Calza con Ciencias Sociales: 4.° de Primaria,
 * «Ubicación geográfica de Bolivia (Sud América)»; 6.° de Primaria, los pueblos
 * del norte, centro y sur del Abya Yala.
 *
 * No da monedas: las monedas son de los juegos de la Estrategia Nacional. Su
 * premio es ver el continente pintado y la insignia del pasaporte.
 */
import { TODOS } from './explorador.js'

const pais = (cod) => TODOS.find((p) => p.cod === cod)

export const CONTINENTES = [
  {
    k: 'sud',
    nombre: 'Sudamérica',
    ic: '🌎',
    // Hacia dónde mira el globo y cuánto se acerca, para que en el celular
    // Uruguay o Ecuador no queden del tamaño de una uña.
    centro: [-60, -22],
    zoom: 2.1,
    orden: ['bo', 'pe', 'br', 'py', 'ar', 'cl', 'ec', 'co', 've', 'uy', 'gy', 'sr'],
  },
  {
    k: 'cen',
    nombre: 'Centroamérica',
    ic: '🌋',
    centro: [-85, 13.5],
    zoom: 6,
    orden: ['pa', 'cr', 'ni', 'hn', 'sv', 'gt', 'bz'],
  },
  {
    k: 'car',
    nombre: 'El Caribe',
    ic: '🏝️',
    centro: [-69, 18],
    zoom: 3.8,
    orden: ['cu', 'jm', 'ht', 'do', 'bs', 'tt', 'gd', 'vc', 'lc', 'bb', 'dm', 'ag', 'kn'],
  },
  {
    k: 'nor',
    nombre: 'Norteamérica',
    ic: '🦅',
    centro: [-100, 45],
    zoom: 1.6,
    orden: ['mx', 'us', 'ca'],
  },
].map((c) => ({ ...c, paises: c.orden.map(pais) }))

export const continenteDe = (k) => CONTINENTES.find((c) => c.k === k) ?? CONTINENTES[0]

/**
 * Los vecinos (para la pista: «es vecino de X, que ya pintaste») y dónde está,
 * dicho como lo dice un papá mirando el globo, para cuando todavía no pintó
 * ningún vecino. En las islas, «vecinos» son las islas de al lado.
 */
const DONDE = {
  bo: [['pe', 'br', 'py', 'ar', 'cl'], 'en el centro de Sudamérica, sin mar'],
  pe: [['ec', 'co', 'br', 'bo', 'cl'], 'a la izquierda de Bolivia, junto al mar'],
  br: [
    ['bo', 'pe', 'co', 've', 'gy', 'sr', 'py', 'ar', 'uy'],
    'es el país más grande de Sudamérica',
  ],
  py: [['bo', 'br', 'ar'], 'abajo de Bolivia, sin mar'],
  ar: [['bo', 'cl', 'py', 'br', 'uy'], 'abajo de Bolivia, largo hasta el sur'],
  cl: [['pe', 'bo', 'ar'], 'largo y angosto, junto al mar'],
  ec: [['co', 'pe'], 'arriba de Perú, junto al mar'],
  co: [['ve', 'br', 'pe', 'ec', 'pa'], 'arriba, en la esquina de Sudamérica'],
  ve: [['co', 'br', 'gy', 'tt'], 'arriba, junto al mar Caribe'],
  uy: [['ar', 'br'], 'chiquito, entre Argentina y Brasil'],
  gy: [['ve', 'br', 'sr'], 'arriba, a la derecha de Venezuela'],
  sr: [['gy', 'br'], 'arriba, entre Guyana y el mar'],
  pa: [['cr', 'co'], 'el último de Centroamérica, pegado a Colombia'],
  cr: [['ni', 'pa'], 'entre Nicaragua y Panamá'],
  ni: [['hn', 'cr'], 'abajo de Honduras'],
  hn: [['gt', 'sv', 'ni'], 'en el medio de Centroamérica, junto al mar Caribe'],
  sv: [['gt', 'hn'], 'el más chico de Centroamérica, junto al océano Pacífico'],
  gt: [['mx', 'bz', 'hn', 'sv'], 'pegado a México, abajo'],
  bz: [['mx', 'gt'], 'chiquito, junto al mar Caribe, al lado de Guatemala'],
  cu: [['bs', 'jm', 'ht'], 'la isla más grande del Caribe, larga y angosta'],
  jm: [['cu', 'ht'], 'una isla abajo de Cuba'],
  ht: [['do', 'cu', 'jm'], 'comparte una isla con República Dominicana, a la izquierda'],
  do: [['ht'], 'comparte una isla con Haití, a la derecha'],
  bs: [['cu'], 'muchas islitas arriba de Cuba'],
  tt: [['gd', 've'], 'islas pegadas a Venezuela'],
  gd: [['vc', 'tt'], 'una islita arriba de Trinidad y Tobago'],
  vc: [['lc', 'gd', 'bb'], 'islitas entre Santa Lucía y Granada'],
  lc: [['vc', 'dm', 'bb'], 'una islita entre Dominica y San Vicente'],
  bb: [['lc', 'vc'], 'una isla sola, la que está más a la derecha'],
  dm: [['lc', 'ag'], 'una islita entre Antigua y Santa Lucía'],
  ag: [['kn', 'dm'], 'islitas arriba de Dominica'],
  kn: [['ag'], 'dos islitas, las de más arriba de esa fila'],
  mx: [['us', 'gt', 'bz'], 'abajo de Estados Unidos, arriba de Centroamérica'],
  us: [['ca', 'mx'], 'en el medio de Norteamérica'],
  ca: [['us'], 'arriba de todo: el país más grande de América'],
}
export const vecinosDe = (cod) => DONDE[cod]?.[0] ?? []
export const dondeEsta = (cod) => DONDE[cod]?.[1] ?? ''

/**
 * Banderas que se confunden. Desde 5.° de Primaria entran juntas entre las
 * opciones, a propósito, y el juego dice en qué se diferencian.
 */
const PARECIDAS = {
  co: ['ec', 've'],
  ec: ['co', 've'],
  ve: ['co', 'ec'],
  ar: ['uy', 'ni'],
  uy: ['ar'],
  hn: ['ni', 'sv', 'gt'],
  ni: ['sv', 'hn'],
  sv: ['ni', 'hn'],
  gt: ['ar', 'sv'],
  pe: ['ca'],
  ca: ['pe'],
  cu: ['pr', 'cl'],
  cl: ['cu'],
}
export const DIFERENCIA = {
  ec: 'Ecuador lleva un escudo en el centro.',
  co: 'Colombia no lleva escudo ni estrellas, y su amarillo es más ancho.',
  ve: 'Venezuela lleva estrellas blancas en la franja azul.',
  ar: 'Argentina tiene un sol en el centro de la franja blanca.',
  uy: 'Uruguay tiene franjas azules y blancas y el sol en la esquina.',
  ni: 'Nicaragua lleva un triángulo con un arcoíris en el escudo.',
  sv: 'El escudo de El Salvador va dentro de un círculo con letras.',
  hn: 'Honduras lleva cinco estrellas azules en el centro.',
  gt: 'Guatemala tiene franjas paradas, no acostadas.',
  pe: 'Perú tiene tres franjas paradas: roja, blanca y roja.',
  ca: 'Canadá lleva una hoja de arce roja.',
  cu: 'Cuba tiene franjas azules y una estrella en el triángulo rojo.',
  cl: 'Chile tiene una sola estrella en un cuadrado azul.',
}

const mezclar = (a) => {
  const b = [...a]
  for (let i = b.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[b[i], b[j]] = [b[j], b[i]]
  }
  return b
}

const AMERICA = CONTINENTES.flatMap((c) => c.paises)

/**
 * 3 opciones malas: del mismo continente primero (Norteamérica tiene 3 países,
 * así que se completa con el resto de América). Desde 5.°, las parecidas.
 */
export function otrasOpciones(p, cont, grado = 3) {
  const del = mezclar(cont.paises.filter((x) => x.cod !== p.cod))
  const resto = mezclar(AMERICA.filter((x) => x.cod !== p.cod && !del.includes(x)))
  let orden = [...del, ...resto]
  if (Number(grado) >= 5) {
    const par = (PARECIDAS[p.cod] ?? []).map(pais).filter(Boolean)
    orden = [...par, ...orden.filter((x) => !par.includes(x))]
  }
  return mezclar([p, ...orden.slice(0, 3)])
}

export const POR_TRAMO = 4
export const REPASO = 2

/**
 * Un tramo: primero el repaso (hasta 2 países ya pintados, para no olvidar) y
 * después los 4 siguientes sin pintar, en el orden del continente. Con todo
 * pintado, el tramo es sólo repaso (5 países).
 */
export function armarTramo(contK, pintados = {}, grado = 3) {
  const cont = continenteDe(contK)
  const ya = cont.paises.filter((p) => pintados[p.cod])
  const faltan = cont.paises.filter((p) => !pintados[p.cod])
  const repaso = mezclar(ya).slice(0, faltan.length ? REPASO : 5)
  const item = (tipo) => (p) => ({ tipo, pais: p, ops: otrasOpciones(p, cont, grado) })
  return [...repaso.map(item('repaso')), ...faltan.slice(0, POR_TRAMO).map(item('pintar'))]
}

export const pintadosDe = (contK, pintados = {}) =>
  continenteDe(contK).paises.filter((p) => pintados[p.cod]).length
export const completo = (contK, pintados = {}) =>
  pintadosDe(contK, pintados) === continenteDe(contK).paises.length

/** El continente a seguir: el primero que no está completo. */
export const continenteActual = (pintados = {}) =>
  CONTINENTES.find((c) => !completo(c.k, pintados))?.k ?? CONTINENTES[0].k

/** La pista del globo: un vecino ya pintado si lo hay; si no, dónde está. */
export function pistaPinta(p, pintados = {}) {
  const v = vecinosDe(p.cod).find((c) => pintados[c])
  return v
    ? `${p.nombre} es vecino de ${pais(v).nombre}, que ya pintaste.`
    : `${p.nombre} está ${dondeEsta(p.cod)}.`
}

const clave = (hijo) => `familia-pinta:${hijo?.id ?? 'x'}`
export function leerPintados(hijo) {
  try {
    return JSON.parse(localStorage.getItem(clave(hijo)) || '{}') || {}
  } catch {
    return {}
  }
}
export function guardarPintados(hijo, pintados) {
  try {
    localStorage.setItem(clave(hijo), JSON.stringify(pintados))
  } catch {
    // Sin almacenamiento: lo pintado vale mientras la pantalla siga abierta.
  }
}

/**
 * «El rincón del explorador»: banderas y capitales (dueño, 19-11-2026: «juegos
 * de banderas de países, capitales»; eligió empezar por las banderas).
 *
 * No es de la Estrategia Nacional (el Anexo 1 de Primaria sólo trae Matemática
 * y Lenguaje), así que NO va en el patio con monedas y escalera: es un rincón
 * aparte, con su propio premio (un sello en el pasaporte por cada país que ya
 * reconoce por su bandera y su capital). Sirve a Ciencias Sociales.
 *
 * Tres viajes, de lo cercano a lo lejano: Sudamérica (los vecinos), América y
 * el mundo. Las capitales son las que se enseñan en Bolivia; donde hay una
 * aclaración que el niño debe saber (Sucre y La Paz) va en `nota`.
 *
 * Las banderas son SVG de flag-icons (licencia MIT), copiadas en
 * public/familia/banderas/ sólo para los países de estos tres viajes.
 */

export const VIAJES = [
  {
    k: 'sud',
    nombre: 'Sudamérica',
    d: 'Bolivia y sus vecinos',
    ic: '🌎',
    paises: [
      ['bo', 'Bolivia', 'Sucre', 'Sucre es la capital; La Paz es la sede de gobierno.'],
      ['ar', 'Argentina', 'Buenos Aires'],
      ['br', 'Brasil', 'Brasilia'],
      ['cl', 'Chile', 'Santiago'],
      ['co', 'Colombia', 'Bogotá'],
      ['ec', 'Ecuador', 'Quito'],
      ['gy', 'Guyana', 'Georgetown'],
      ['py', 'Paraguay', 'Asunción'],
      ['pe', 'Perú', 'Lima'],
      ['sr', 'Surinam', 'Paramaribo'],
      ['uy', 'Uruguay', 'Montevideo'],
      ['ve', 'Venezuela', 'Caracas'],
    ],
  },
  {
    k: 'ame',
    nombre: 'América',
    d: 'Del Caribe hasta Canadá',
    ic: '🗽',
    paises: [
      ['mx', 'México', 'Ciudad de México'],
      ['us', 'Estados Unidos', 'Washington D. C.'],
      ['ca', 'Canadá', 'Ottawa'],
      ['gt', 'Guatemala', 'Ciudad de Guatemala'],
      ['bz', 'Belice', 'Belmopán'],
      ['hn', 'Honduras', 'Tegucigalpa'],
      ['sv', 'El Salvador', 'San Salvador'],
      ['ni', 'Nicaragua', 'Managua'],
      ['cr', 'Costa Rica', 'San José'],
      ['pa', 'Panamá', 'Ciudad de Panamá'],
      ['cu', 'Cuba', 'La Habana'],
      ['do', 'República Dominicana', 'Santo Domingo'],
      ['ht', 'Haití', 'Puerto Príncipe'],
      ['jm', 'Jamaica', 'Kingston'],
      ['tt', 'Trinidad y Tobago', 'Puerto España'],
    ],
  },
  {
    k: 'mun',
    nombre: 'El mundo',
    d: 'Europa, Asia, África y Oceanía',
    ic: '✈️',
    paises: [
      ['es', 'España', 'Madrid'],
      ['pt', 'Portugal', 'Lisboa'],
      ['fr', 'Francia', 'París'],
      ['de', 'Alemania', 'Berlín'],
      ['it', 'Italia', 'Roma'],
      ['gb', 'Reino Unido', 'Londres'],
      ['ie', 'Irlanda', 'Dublín'],
      ['nl', 'Países Bajos', 'Ámsterdam'],
      ['be', 'Bélgica', 'Bruselas'],
      ['ch', 'Suiza', 'Berna'],
      ['at', 'Austria', 'Viena'],
      ['se', 'Suecia', 'Estocolmo'],
      ['no', 'Noruega', 'Oslo'],
      ['fi', 'Finlandia', 'Helsinki'],
      ['dk', 'Dinamarca', 'Copenhague'],
      ['pl', 'Polonia', 'Varsovia'],
      ['gr', 'Grecia', 'Atenas'],
      ['ru', 'Rusia', 'Moscú'],
      ['tr', 'Turquía', 'Ankara'],
      ['eg', 'Egipto', 'El Cairo'],
      ['ma', 'Marruecos', 'Rabat'],
      ['ng', 'Nigeria', 'Abuya'],
      ['ke', 'Kenia', 'Nairobi'],
      ['et', 'Etiopía', 'Adís Abeba'],
      ['cn', 'China', 'Pekín'],
      ['jp', 'Japón', 'Tokio'],
      ['kr', 'Corea del Sur', 'Seúl'],
      ['in', 'India', 'Nueva Delhi'],
      ['vn', 'Vietnam', 'Hanói'],
      ['th', 'Tailandia', 'Bangkok'],
      ['ph', 'Filipinas', 'Manila'],
      ['au', 'Australia', 'Canberra'],
      ['nz', 'Nueva Zelanda', 'Wellington'],
    ],
  },
].map((v) => ({
  ...v,
  paises: v.paises.map(([cod, nombre, capital, nota]) => ({
    cod,
    nombre,
    capital,
    nota,
    viaje: v.k,
  })),
}))

export const TODOS = VIAJES.flatMap((v) => v.paises)
export const banderaDe = (cod) => `/familia/banderas/${cod}.svg`

export const MODOS_EXPLORADOR = [
  { k: 'bandera', nombre: '¿De qué país es?', d: 'Mira la bandera y elige el país.', ic: '🚩' },
  { k: 'capital', nombre: 'Capitales', d: 'Elige la capital de cada país.', ic: '🏛️' },
  { k: 'elige', nombre: 'Busca la bandera', d: 'Te digo el país y tú tocas su bandera.', ic: '🔎' },
]

export const PREGUNTAS_POR_RONDA = 8

const mezclar = (a) => {
  const b = [...a]
  for (let i = b.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[b[i], b[j]] = [b[j], b[i]]
  }
  return b
}

/**
 * Una ronda: países del viaje, primero los que todavía no tienen sello (así el
 * pasaporte avanza), y 3 opciones malas del mismo viaje.
 */
export function armarRonda(viaje, modo, sellos = {}, n = PREGUNTAS_POR_RONDA) {
  const v = VIAJES.find((x) => x.k === viaje) ?? VIAJES[0]
  const sin = mezclar(v.paises.filter((p) => !sellos[p.cod]?.sello))
  const con = mezclar(v.paises.filter((p) => sellos[p.cod]?.sello))
  return [...sin, ...con].slice(0, Math.min(n, v.paises.length)).map((p) => {
    const otros = mezclar(v.paises.filter((x) => x.cod !== p.cod)).slice(0, 3)
    const opciones = mezclar([p, ...otros])
    // `de`: el país de cada opción, para que cada error enseñe algo («Lima es
    // la capital de Perú»).
    const de = opciones
    if (modo === 'capital')
      return {
        modo,
        pais: p,
        pregunta: `¿Cuál es la capital de ${p.nombre}?`,
        ok: p.capital,
        ops: opciones.map((x) => x.capital),
        de,
      }
    if (modo === 'elige')
      return {
        modo,
        pais: p,
        pregunta: `¿Cuál es la bandera de ${p.nombre}?`,
        ok: p.cod,
        ops: opciones.map((x) => x.cod),
        de,
      }
    return {
      modo: 'bandera',
      pais: p,
      pregunta: '¿De qué país es esta bandera?',
      ok: p.nombre,
      ops: opciones.map((x) => x.nombre),
      de,
    }
  })
}

/**
 * Lo que sabe de cada país. Un sello en el pasaporte cuando reconoce la
 * bandera Y sabe la capital, cada una a la primera.
 */
export function anotar(sellos, pregunta, aLaPrimera) {
  const cod = pregunta.pais.cod
  const s = { ...(sellos[cod] ?? {}) }
  const que = pregunta.modo === 'capital' ? 'capital' : 'bandera'
  if (aLaPrimera) s[que] = true
  if (s.bandera && s.capital) s.sello = true
  return { ...sellos, [cod]: s }
}

/** Lo que aprende cuando toca una opción equivocada: de quién es lo que eligió. */
export function pistaExplorador(pregunta, i) {
  const otro = pregunta.de?.[i]
  if (!otro) return 'Esa no es. Prueba otra vez.'
  if (pregunta.modo === 'capital')
    return `${otro.capital} es la capital de ${otro.nombre}. Prueba otra vez.`
  if (pregunta.modo === 'elige') return `Esa es la bandera de ${otro.nombre}. Busca otra.`
  return `No: así es la bandera de ${otro.nombre}. Mira bien los colores y prueba otra vez.`
}

/** Sellos de todos los viajes: el niño ve cuánto lleva del mundo entero. */
export const totalSellos = (sellos) => TODOS.filter((p) => sellos[p.cod]?.sello).length

export const sellosDelViaje = (viaje, sellos) =>
  (VIAJES.find((x) => x.k === viaje)?.paises ?? []).filter((p) => sellos[p.cod]?.sello).length

const clave = (hijo) => `familia-pasaporte:${hijo?.id ?? 'x'}`
export function leerSellos(hijo) {
  try {
    return JSON.parse(localStorage.getItem(clave(hijo)) || '{}') || {}
  } catch {
    return {}
  }
}
export function guardarSellos(hijo, sellos) {
  try {
    localStorage.setItem(clave(hijo), JSON.stringify(sellos))
  } catch {
    // Sin almacenamiento: el pasaporte vale sólo por hoy.
  }
}

/**
 * «El rincón del explorador»: banderas y capitales (dueño, 19-11-2026: «juegos
 * de banderas de países, capitales»; eligió empezar por las banderas).
 *
 * No es de la Estrategia Nacional (el Anexo 1 de Primaria sólo trae Matemática
 * y Lenguaje), así que NO va en el patio con monedas y escalera: es un rincón
 * aparte, con su propio premio (un sello en el pasaporte por cada país que ya
 * reconoce por su bandera y su capital). Sirve a Ciencias Sociales.
 *
 * Cuatro viajes, de lo cercano a lo lejano: Sudamérica (los vecinos), América,
 * Europa y el resto del mundo. Las capitales son las que se enseñan en Bolivia; donde hay una
 * aclaración que el niño debe saber (Sucre y La Paz) va en `nota`.
 *
 * Las banderas son SVG de flag-icons (licencia MIT), copiadas en
 * public/familia/banderas/ sólo para los países de estos tres viajes.
 */

/**
 * Para el globo: código numérico ISO 3166 (el que usa world-atlas, de Natural
 * Earth) y la ubicación de la capital [longitud, latitud].
 */
const GEO = {
  bo: ['068', -65.26, -19.04],
  ar: ['032', -58.38, -34.6],
  br: ['076', -47.88, -15.79],
  cl: ['152', -70.67, -33.45],
  co: ['170', -74.07, 4.71],
  ec: ['218', -78.47, -0.18],
  gy: ['328', -58.16, 6.8],
  py: ['600', -57.58, -25.26],
  pe: ['604', -77.04, -12.05],
  sr: ['740', -55.2, 5.85],
  uy: ['858', -56.16, -34.9],
  ve: ['862', -66.9, 10.48],
  mx: ['484', -99.13, 19.43],
  us: ['840', -77.04, 38.91],
  ca: ['124', -75.7, 45.42],
  gt: ['320', -90.51, 14.63],
  bz: ['084', -88.76, 17.25],
  hn: ['340', -87.21, 14.07],
  sv: ['222', -89.19, 13.69],
  ni: ['558', -86.25, 12.13],
  cr: ['188', -84.09, 9.93],
  pa: ['591', -79.52, 8.98],
  cu: ['192', -82.38, 23.13],
  do: ['214', -69.93, 18.49],
  ht: ['332', -72.34, 18.54],
  jm: ['388', -76.79, 18.0],
  tt: ['780', -61.51, 10.65],
  // Las islitas del Caribe que el mapa de 110m no trae: van como un punto.
  bs: ['044', -77.35, 25.06],
  bb: ['052', -59.62, 13.1],
  lc: ['662', -61.0, 14.01],
  gd: ['308', -61.75, 12.06],
  ag: ['028', -61.85, 17.12],
  dm: ['212', -61.39, 15.3],
  kn: ['659', -62.72, 17.3],
  vc: ['670', -61.22, 13.16],
  es: ['724', -3.7, 40.42],
  pt: ['620', -9.14, 38.72],
  fr: ['250', 2.35, 48.86],
  de: ['276', 13.4, 52.52],
  it: ['380', 12.5, 41.9],
  gb: ['826', -0.13, 51.51],
  ie: ['372', -6.26, 53.35],
  nl: ['528', 4.9, 52.37],
  be: ['056', 4.35, 50.85],
  ch: ['756', 7.45, 46.95],
  at: ['040', 16.37, 48.21],
  se: ['752', 18.07, 59.33],
  no: ['578', 10.75, 59.91],
  fi: ['246', 24.94, 60.17],
  dk: ['208', 12.57, 55.68],
  pl: ['616', 21.01, 52.23],
  gr: ['300', 23.73, 37.98],
  ru: ['643', 37.62, 55.76],
  // Europa completa (11-12-2026, «Pinta tu continente»).
  lu: ['442', 6.13, 49.61],
  is: ['352', -21.94, 64.15],
  ee: ['233', 24.75, 59.44],
  lv: ['428', 24.11, 56.95],
  lt: ['440', 25.28, 54.69],
  cz: ['203', 14.42, 50.08],
  sk: ['703', 17.11, 48.15],
  hu: ['348', 19.04, 47.5],
  si: ['705', 14.51, 46.06],
  hr: ['191', 15.98, 45.81],
  ba: ['070', 18.41, 43.86],
  rs: ['688', 20.46, 44.82],
  me: ['499', 19.26, 42.44],
  al: ['008', 19.82, 41.33],
  mk: ['807', 21.43, 42.0],
  ua: ['804', 30.52, 50.45],
  by: ['112', 27.56, 53.9],
  md: ['498', 28.86, 47.01],
  ro: ['642', 26.1, 44.43],
  bg: ['100', 23.32, 42.7],
  // Los países chiquitos de Europa que el mapa de 110m no trae: un punto.
  ad: ['020', 1.52, 42.51],
  li: ['438', 9.52, 47.14],
  mc: ['492', 7.42, 43.73],
  sm: ['674', 12.45, 43.94],
  va: ['336', 12.45, 41.9],
  mt: ['470', 14.51, 35.9],
  tr: ['792', 32.85, 39.93],
  eg: ['818', 31.24, 30.04],
  ma: ['504', -6.84, 34.02],
  ng: ['566', 7.49, 9.06],
  ke: ['404', 36.82, -1.29],
  et: ['231', 38.75, 9.03],
  cn: ['156', 116.4, 39.9],
  jp: ['392', 139.69, 35.69],
  kr: ['410', 126.98, 37.57],
  in: ['356', 77.21, 28.61],
  vn: ['704', 105.85, 21.03],
  th: ['764', 100.5, 13.76],
  ph: ['608', 120.98, 14.6],
  au: ['036', 149.13, -35.28],
  nz: ['554', 174.78, -41.29],
}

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
      // Dueño, 25-11-2026: «Pinta tu continente» con toda América.
      ['bs', 'Bahamas', 'Nasáu'],
      ['bb', 'Barbados', 'Bridgetown'],
      ['lc', 'Santa Lucía', 'Castries'],
      ['gd', 'Granada', "Saint George's"],
      ['ag', 'Antigua y Barbuda', "Saint John's"],
      ['dm', 'Dominica', 'Roseau'],
      ['kn', 'San Cristóbal y Nieves', 'Basseterre'],
      ['vc', 'San Vicente y las Granadinas', 'Kingstown'],
    ],
  },
  {
    k: 'eur',
    nombre: 'Europa',
    d: 'De España hasta Rusia',
    ic: '🏰',
    paises: [
      ['es', 'España', 'Madrid'],
      ['pt', 'Portugal', 'Lisboa'],
      ['fr', 'Francia', 'París'],
      ['gb', 'Reino Unido', 'Londres'],
      ['ie', 'Irlanda', 'Dublín'],
      ['be', 'Bélgica', 'Bruselas'],
      ['nl', 'Países Bajos', 'Ámsterdam'],
      ['lu', 'Luxemburgo', 'Luxemburgo'],
      ['mc', 'Mónaco', 'Mónaco'],
      ['ad', 'Andorra', 'Andorra la Vieja'],
      ['no', 'Noruega', 'Oslo'],
      ['se', 'Suecia', 'Estocolmo'],
      ['fi', 'Finlandia', 'Helsinki'],
      ['dk', 'Dinamarca', 'Copenhague'],
      ['is', 'Islandia', 'Reikiavik'],
      ['ee', 'Estonia', 'Tallin'],
      ['lv', 'Letonia', 'Riga'],
      ['lt', 'Lituania', 'Vilna'],
      ['de', 'Alemania', 'Berlín'],
      ['pl', 'Polonia', 'Varsovia'],
      ['cz', 'Chequia', 'Praga'],
      ['sk', 'Eslovaquia', 'Bratislava'],
      ['hu', 'Hungría', 'Budapest'],
      ['at', 'Austria', 'Viena'],
      ['ch', 'Suiza', 'Berna'],
      ['li', 'Liechtenstein', 'Vaduz'],
      ['it', 'Italia', 'Roma'],
      ['sm', 'San Marino', 'San Marino'],
      [
        'va',
        'Ciudad del Vaticano',
        'Ciudad del Vaticano',
        'Es el país más chico del mundo y está dentro de Roma, la capital de Italia.',
      ],
      ['mt', 'Malta', 'La Valeta'],
      ['gr', 'Grecia', 'Atenas'],
      ['si', 'Eslovenia', 'Liubliana'],
      ['hr', 'Croacia', 'Zagreb'],
      ['ba', 'Bosnia y Herzegovina', 'Sarajevo'],
      ['rs', 'Serbia', 'Belgrado'],
      ['me', 'Montenegro', 'Podgorica'],
      ['al', 'Albania', 'Tirana'],
      ['mk', 'Macedonia del Norte', 'Skopie'],
      ['ru', 'Rusia', 'Moscú'],
      ['ua', 'Ucrania', 'Kiev'],
      ['by', 'Bielorrusia', 'Minsk'],
      ['md', 'Moldavia', 'Chisináu'],
      ['ro', 'Rumania', 'Bucarest'],
      ['bg', 'Bulgaria', 'Sofía'],
    ],
  },
  {
    k: 'mun',
    nombre: 'El mundo',
    d: 'Asia, África y Oceanía',
    ic: '✈️',
    paises: [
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
    iso: GEO[cod][0],
    capitalEn: GEO[cod].slice(1),
  })),
}))

export const TODOS = VIAJES.flatMap((v) => v.paises)
export const banderaDe = (cod) => `/familia/banderas/${cod}.svg`

export const MODOS_EXPLORADOR = [
  { k: 'bandera', nombre: '¿De qué país es?', d: 'Mira la bandera y elige el país.', ic: '🚩' },
  { k: 'capital', nombre: 'Capitales', d: 'Elige la capital de cada país.', ic: '🏛️' },
  { k: 'elige', nombre: 'Busca la bandera', d: 'Te digo el país y tú tocas su bandera.', ic: '🔎' },
  // Dueño, 19-11-2026: «un globo terráqueo en 3D para que pueda ubicar el país y su capital».
  { k: 'globo', nombre: 'Ubícalo en el globo', d: 'Gira el globo y toca el país.', ic: '🌍' },
]

/**
 * 1.° y 2.° de Primaria (dueño, 19-11-2026: «¿a primero no le aparece?»):
 * todavía no leen nombres de países, así que sólo juegan lo que se resuelve
 * mirando (tocar la bandera, tocar el país en el globo) y el juego les dice
 * en voz alta qué país buscar.
 */
export const esChico = (grado) => Number(grado) <= 2
export const modosPara = (grado) =>
  esChico(grado)
    ? MODOS_EXPLORADOR.filter((m) => m.k === 'elige' || m.k === 'globo')
    : MODOS_EXPLORADOR

/** Un país por su código ISO numérico (el del globo). */
export const paisPorIso = (iso) => TODOS.find((p) => p.iso === iso) ?? null

/** Distancia en grados entre dos puntos [lon, lat] (sin d3: este archivo no lo carga). */
export function gradosEntre([l1, p1], [l2, p2]) {
  const r = Math.PI / 180
  const a =
    Math.sin(((p2 - p1) * r) / 2) ** 2 +
    Math.cos(p1 * r) * Math.cos(p2 * r) * Math.sin(((l2 - l1) * r) / 2) ** 2
  return (2 * Math.asin(Math.min(1, Math.sqrt(a)))) / r
}

/**
 * Cuánto se puede errar el dedo alrededor de la capital y que igual cuente.
 * 2,5° alcanza en casi todo el mundo, pero en el Caribe hay islas a 1° una de
 * otra (Santa Lucía y San Vicente): ahí el margen es menos de la mitad de la
 * distancia a la capital vecina, para que nunca valgan dos países a la vez.
 */
export function margenDe(pais) {
  const vecina = Math.min(
    ...TODOS.filter((p) => p.cod !== pais.cod).map((p) => gradosEntre(p.capitalEn, pais.capitalEn)),
  )
  return Math.min(2.5, vecina * 0.45)
}

/**
 * ¿Tocó el país? Dentro de su forma, o (para las islitas, que en el globo son
 * un punto) cerca de su capital. Si tocó la forma de OTRO país, no vale.
 */
export function tocoElPais(pais, isoTocado, distanciaCapitalGrados) {
  if (isoTocado === pais.iso) return true
  if (isoTocado && paisPorIso(isoTocado)) return false
  return distanciaCapitalGrados <= margenDe(pais)
}

/**
 * Las islitas y los países chiquitos de Europa que el mapa de 110m no dibuja:
 * el globo los muestra como un punto.
 */
export const SIN_FORMA = [
  'bb',
  'lc',
  'gd',
  'ag',
  'dm',
  'kn',
  'vc',
  'ad',
  'li',
  'mc',
  'sm',
  'va',
  'mt',
]

/** El país cuyo punto (islita) quedó bajo el dedo, si tocó el mar. */
export function islitaEn(lonlat) {
  if (!lonlat) return null
  return (
    TODOS.find(
      (p) => SIN_FORMA.includes(p.cod) && gradosEntre(p.capitalEn, lonlat) <= margenDe(p),
    ) ?? null
  )
}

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
    if (modo === 'globo')
      return {
        modo,
        pais: p,
        pregunta: `Busca ${p.nombre} en el globo y tócalo.`,
        ok: p.iso,
        ops: [],
        de: [],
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
export function anotar(sellos, pregunta, aLaPrimera, { soloBandera = false } = {}) {
  const cod = pregunta.pais.cod
  const s = { ...(sellos[cod] ?? {}) }
  // El globo es para ubicar, no cuenta para el sello (bandera y capital).
  if (pregunta.modo === 'globo') return sellos
  const que = pregunta.modo === 'capital' ? 'capital' : 'bandera'
  if (aLaPrimera) s[que] = true
  // En 1.° y 2.° no se juega a las capitales (hay que leerlas): basta la bandera.
  if (s.bandera && (s.capital || soloBandera)) s.sello = true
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

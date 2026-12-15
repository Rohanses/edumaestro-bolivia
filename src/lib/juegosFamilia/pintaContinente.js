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
 * Europa (11-12-2026): después de América, 44 países en 5 regiones.
 *
 * No da monedas: las monedas son de los juegos de la Estrategia Nacional. Su
 * premio es ver el continente pintado y la insignia del pasaporte.
 */
import { TODOS } from './explorador.js'
import { DEPARTAMENTOS_JUEGO } from './departamentos.js'

// Países y departamentos de Bolivia: el juego los trata igual.
const LUGARES = [...TODOS, ...DEPARTAMENTOS_JUEGO]
const pais = (cod) => LUGARES.find((p) => p.cod === cod)

export const CONTINENTES = [
  // «Mundo Bolivia» (14-12-2026): primero los nueve departamentos, en el mapa
  // plano de Bolivia; después los continentes.
  {
    k: 'bol',
    grupo: 'bol',
    nombre: 'Departamentos de Bolivia',
    corto: 'Departamentos',
    ic: '🏔️',
    mapa: 'bolivia',
    orden: ['bo-lp', 'bo-or', 'bo-cb', 'bo-po', 'bo-ch', 'bo-tj', 'bo-sc', 'bo-be', 'bo-pd'],
  },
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
  // Europa (11-12-2026): 44 países en 5 regiones cortas. Empieza por España,
  // donde también se habla español; los países chiquitos van como un punto.
  {
    k: 'eoes',
    grupo: 'eur',
    nombre: 'Europa del Oeste',
    ic: '🏰',
    centro: [-2, 47],
    zoom: 4.2,
    orden: ['es', 'pt', 'fr', 'ad', 'mc', 'be', 'nl', 'lu', 'gb', 'ie'],
  },
  {
    k: 'enor',
    grupo: 'eur',
    nombre: 'Europa del Norte',
    ic: '❄️',
    centro: [12, 61],
    zoom: 3.4,
    orden: ['dk', 'no', 'se', 'fi', 'is', 'ee', 'lv', 'lt'],
  },
  {
    k: 'ecen',
    grupo: 'eur',
    nombre: 'Europa Central',
    ic: '⛰️',
    centro: [15, 49.5],
    zoom: 5.5,
    orden: ['de', 'pl', 'cz', 'sk', 'hu', 'at', 'ch', 'li'],
  },
  {
    k: 'esur',
    grupo: 'eur',
    nombre: 'Europa del Sur',
    ic: '☀️',
    centro: [16, 41.5],
    zoom: 5,
    orden: ['it', 'va', 'sm', 'mt', 'gr', 'si', 'hr', 'ba', 'rs', 'me', 'al', 'mk'],
  },
  {
    k: 'eest',
    grupo: 'eur',
    nombre: 'Europa del Este',
    ic: '🌻',
    centro: [33, 52],
    zoom: 2.6,
    orden: ['ru', 'ua', 'by', 'md', 'ro', 'bg'],
  },
].map((c) => ({ grupo: 'ame', ...c, paises: c.orden.map(pais) }))

/** Los continentes grandes; cada uno se pinta por regiones cortas. */
export const GRUPOS = [
  { k: 'bol', nombre: 'Bolivia', ic: '🏔️' },
  { k: 'ame', nombre: 'América', ic: '🌎' },
  { k: 'eur', nombre: 'Europa', ic: '🏰' },
].map((g) => ({ ...g, regiones: CONTINENTES.filter((c) => c.grupo === g.k) }))
export const grupoDe = (k) => GRUPOS.find((g) => g.k === k) ?? GRUPOS[0]

export const continenteDe = (k) => CONTINENTES.find((c) => c.k === k) ?? CONTINENTES[0]

/**
 * Los vecinos (para la pista: «es vecino de X, que ya pintaste») y dónde está
 * (se lee después de «X está…»),
 * dicho como lo dice un papá mirando el globo, para cuando todavía no pintó
 * ningún vecino. En las islas, «vecinos» son las islas de al lado.
 */
const DONDE = {
  'bo-lp': [['bo-pd', 'bo-be', 'bo-cb', 'bo-or'], 'a la izquierda, junto al lago Titicaca'],
  'bo-or': [['bo-lp', 'bo-cb', 'bo-po'], 'abajo de La Paz, en el altiplano'],
  'bo-po': [
    ['bo-or', 'bo-cb', 'bo-ch', 'bo-tj'],
    'abajo a la izquierda, donde está el Salar de Uyuni',
  ],
  'bo-cb': [['bo-lp', 'bo-be', 'bo-sc', 'bo-ch', 'bo-po', 'bo-or'], 'en el centro de Bolivia'],
  'bo-ch': [['bo-cb', 'bo-sc', 'bo-tj', 'bo-po'], 'abajo de Cochabamba, entre Potosí y Santa Cruz'],
  'bo-tj': [['bo-po', 'bo-ch', 'bo-sc'], 'abajo de todo, en el sur'],
  'bo-sc': [['bo-be', 'bo-cb', 'bo-ch', 'bo-tj'], 'a la derecha; es el departamento más grande'],
  'bo-be': [['bo-pd', 'bo-lp', 'bo-cb', 'bo-sc'], 'arriba, en el centro'],
  'bo-pd': [['bo-lp', 'bo-be'], 'arriba de todo, en la punta de la izquierda'],
  bo: [['pe', 'br', 'py', 'ar', 'cl'], 'en el centro de Sudamérica, sin mar'],
  pe: [['ec', 'co', 'br', 'bo', 'cl'], 'a la izquierda de Bolivia, junto al mar'],
  br: [
    ['bo', 'pe', 'co', 've', 'gy', 'sr', 'py', 'ar', 'uy'],
    'en el medio y es el país más grande de Sudamérica',
  ],
  py: [['bo', 'br', 'ar'], 'abajo de Bolivia, sin mar'],
  ar: [['bo', 'cl', 'py', 'br', 'uy'], 'abajo de Bolivia, largo hasta el sur'],
  cl: [['pe', 'bo', 'ar'], 'junto al mar; es largo y angosto'],
  ec: [['co', 'pe'], 'arriba de Perú, junto al mar'],
  co: [['ve', 'br', 'pe', 'ec', 'pa'], 'arriba, en la esquina de Sudamérica'],
  ve: [['co', 'br', 'gy', 'tt'], 'arriba, junto al mar Caribe'],
  uy: [['ar', 'br'], 'entre Argentina y Brasil; es chiquito'],
  gy: [['ve', 'br', 'sr'], 'arriba, a la derecha de Venezuela'],
  sr: [['gy', 'br'], 'arriba, entre Guyana y el mar'],
  pa: [['cr', 'co'], 'al final de Centroamérica, pegado a Colombia'],
  cr: [['ni', 'pa'], 'entre Nicaragua y Panamá'],
  ni: [['hn', 'cr'], 'abajo de Honduras'],
  hn: [['gt', 'sv', 'ni'], 'en el medio de Centroamérica, junto al mar Caribe'],
  sv: [['gt', 'hn'], 'junto al océano Pacífico; es el más chico de Centroamérica'],
  gt: [['mx', 'bz', 'hn', 'sv'], 'pegado a México, abajo'],
  bz: [['mx', 'gt'], 'junto al mar Caribe, al lado de Guatemala; es chiquito'],
  cu: [['bs', 'jm', 'ht'], 'en el mar Caribe; es la isla más grande, larga y angosta'],
  jm: [['cu', 'ht'], 'en una isla abajo de Cuba'],
  ht: [['do', 'cu', 'jm'], 'en una isla que comparte con República Dominicana, a la izquierda'],
  do: [['ht'], 'en una isla que comparte con Haití, a la derecha'],
  bs: [['cu'], 'en muchas islitas arriba de Cuba'],
  tt: [['gd', 've'], 'en unas islas pegadas a Venezuela'],
  gd: [['vc', 'tt'], 'en una islita arriba de Trinidad y Tobago'],
  vc: [['lc', 'gd', 'bb'], 'en unas islitas entre Santa Lucía y Granada'],
  lc: [['vc', 'dm', 'bb'], 'en una islita entre Dominica y San Vicente'],
  bb: [['lc', 'vc'], 'en una isla sola, la que está más a la derecha'],
  dm: [['lc', 'ag'], 'en una islita entre Antigua y Santa Lucía'],
  ag: [['kn', 'dm'], 'en unas islitas arriba de Dominica'],
  kn: [['ag'], 'en dos islitas, las de más arriba de esa fila'],
  mx: [['us', 'gt', 'bz'], 'abajo de Estados Unidos, arriba de Centroamérica'],
  us: [['ca', 'mx'], 'en el medio de Norteamérica'],
  ca: [['us'], 'arriba de todo; es el país más grande de América'],
  es: [['pt', 'fr', 'ad'], 'abajo a la izquierda de Europa; ahí también se habla español'],
  pt: [['es'], 'a la izquierda de España, junto al mar'],
  fr: [['es', 'ad', 'mc', 'be', 'lu', 'de', 'ch', 'it'], 'arriba de España; es grande'],
  ad: [['es', 'fr'], 'entre España y Francia, en las montañas; es un puntito'],
  mc: [['fr'], 'junto al mar, al lado de Francia; es un puntito'],
  be: [['fr', 'lu', 'de', 'nl'], 'arriba de Francia; es chiquito'],
  nl: [['be', 'de'], 'arriba de Bélgica, junto al mar'],
  lu: [['be', 'fr', 'de'], 'entre Bélgica, Francia y Alemania; es muy chiquito'],
  gb: [['ie'], 'en una isla grande arriba de Francia'],
  ie: [['gb'], 'en la isla a la izquierda del Reino Unido'],
  dk: [['de'], 'arriba de Alemania, casi rodeado de mar'],
  no: [['se', 'fi', 'ru'], 'arriba a la izquierda, junto al mar; es largo y angosto'],
  se: [['no', 'fi'], 'al lado de Noruega; es largo'],
  fi: [['se', 'no', 'ru'], 'a la derecha de Suecia, pegado a Rusia'],
  is: [[], 'en una isla sola, lejos, arriba a la izquierda'],
  ee: [
    ['lv', 'ru'],
    'junto al mar, al lado de Rusia: es el de más arriba de los tres países chiquitos',
  ],
  lv: [['ee', 'lt', 'by', 'ru'], 'junto al mar: es el del medio de los tres países chiquitos'],
  lt: [['lv', 'by', 'pl', 'ru'], 'junto al mar: es el de más abajo de los tres países chiquitos'],
  de: [['dk', 'pl', 'cz', 'at', 'ch', 'fr', 'lu', 'be', 'nl'], 'en el centro de Europa'],
  pl: [['de', 'cz', 'sk', 'ua', 'by', 'lt', 'ru'], 'a la derecha de Alemania'],
  cz: [['de', 'pl', 'sk', 'at'], 'abajo de Polonia, a la derecha de Alemania'],
  sk: [['cz', 'pl', 'ua', 'hu', 'at'], 'a la derecha de Chequia, arriba de Hungría'],
  hu: [['sk', 'ua', 'ro', 'rs', 'hr', 'si', 'at'], 'abajo de Eslovaquia, sin mar'],
  at: [['de', 'cz', 'sk', 'hu', 'si', 'it', 'ch', 'li'], 'abajo de Alemania; es alargado'],
  ch: [['de', 'at', 'li', 'it', 'fr'], 'abajo de Alemania, en las montañas, sin mar'],
  li: [['ch', 'at'], 'entre Suiza y Austria; es un puntito'],
  it: [['fr', 'ch', 'at', 'si', 'sm', 'va'], 'en el mar Mediterráneo; tiene forma de bota'],
  sm: [['it'], 'dentro de Italia, arriba; es un puntito'],
  va: [['it'], 'dentro de Roma, en Italia; es un puntito'],
  mt: [[], 'en el mar, abajo de Italia; es un puntito'],
  gr: [['al', 'mk', 'bg'], 'abajo a la derecha; tiene muchas islas'],
  si: [['it', 'at', 'hu', 'hr'], 'a la derecha de Italia; es chiquito'],
  hr: [['si', 'hu', 'rs', 'ba', 'me'], 'junto al mar, frente a Italia; tiene forma de bumerán'],
  ba: [['hr', 'rs', 'me'], 'casi rodeado por Croacia'],
  rs: [['hu', 'ro', 'bg', 'mk', 'me', 'ba', 'hr'], 'en el medio de los Balcanes, sin mar'],
  me: [['hr', 'ba', 'rs', 'al'], 'junto al mar, abajo de Bosnia; es chiquito'],
  al: [['me', 'mk', 'gr'], 'junto al mar, arriba de Grecia'],
  mk: [['rs', 'bg', 'gr', 'al'], 'arriba de Grecia, sin mar'],
  ru: [
    ['no', 'fi', 'ee', 'lv', 'lt', 'pl', 'by', 'ua'],
    'a la derecha; es el país más grande del mundo',
  ],
  ua: [['ru', 'by', 'pl', 'sk', 'hu', 'ro', 'md'], 'a la izquierda de Rusia; es grande'],
  by: [['ru', 'ua', 'pl', 'lt', 'lv'], 'arriba de Ucrania, sin mar'],
  md: [['ro', 'ua'], 'entre Rumania y Ucrania; es chiquito'],
  ro: [['ua', 'md', 'bg', 'rs', 'hu'], 'arriba de Bulgaria, junto al mar Negro'],
  bg: [['ro', 'rs', 'mk', 'gr'], 'abajo de Rumania, junto al mar Negro'],
}
export const vecinosDe = (cod) => DONDE[cod]?.[0] ?? []
export const dondeEsta = (cod) => DONDE[cod]?.[1] ?? ''

/**
 * Banderas que se confunden. Desde 5.° de Primaria entran juntas entre las
 * opciones, a propósito, y el juego dice en qué se diferencian.
 */
const PARECIDAS = {
  'bo-lp': ['bo-or', 'bo-pd'],
  'bo-or': ['bo-lp', 'bo-tj'],
  'bo-tj': ['bo-po', 'bo-or'],
  'bo-po': ['bo-tj'],
  'bo-pd': ['bo-sc', 'bo-lp'],
  'bo-sc': ['bo-pd'],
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
  ie: ['it'],
  it: ['ie', 'hu'],
  hu: ['it', 'bg'],
  bg: ['hu'],
  ru: ['sk', 'si', 'rs'],
  sk: ['si', 'ru'],
  si: ['sk', 'ru'],
  rs: ['ru', 'hr'],
  hr: ['rs', 'si'],
  nl: ['lu', 'fr'],
  lu: ['nl'],
  fr: ['nl'],
  mc: ['pl'],
  pl: ['mc'],
  at: ['lv'],
  lv: ['at'],
  be: ['de'],
  de: ['be'],
  dk: ['no', 'se', 'fi'],
  no: ['is', 'dk'],
  is: ['no'],
  se: ['fi', 'dk'],
  fi: ['se', 'is'],
  ro: ['md', 'ad'],
  md: ['ro', 'ad'],
  ad: ['ro', 'md'],
}
export const DIFERENCIA = {
  'bo-lp': 'La Paz es roja arriba y verde abajo.',
  'bo-or': 'Oruro es toda roja.',
  'bo-tj': 'Tarija es roja arriba y blanca abajo.',
  'bo-po': 'Potosí tiene cuatro cuadros, rojos y blancos.',
  'bo-pd': 'Pando es blanca arriba y verde abajo.',
  'bo-sc': 'Santa Cruz es verde, blanca y verde.',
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
  ie: 'Irlanda es verde, blanca y naranja.',
  it: 'Italia es verde, blanca y roja, con las franjas paradas.',
  hu: 'Hungría tiene las franjas acostadas: roja, blanca y verde.',
  bg: 'Bulgaria es blanca, verde y roja, acostadas.',
  ru: 'Rusia es blanca, azul y roja, sin escudo.',
  sk: 'Eslovaquia lleva un escudo con una cruz doble sobre tres montañas.',
  si: 'Eslovenia lleva un escudo chico con montañas, arriba a la izquierda.',
  rs: 'Serbia tiene el rojo arriba y lleva un escudo con un águila.',
  hr: 'Croacia lleva en el centro un escudo de cuadritos rojos y blancos.',
  nl: 'Países Bajos es roja, blanca y azul oscuro, acostadas.',
  lu: 'Luxemburgo tiene el azul más clarito, celeste.',
  fr: 'Francia tiene las franjas paradas: azul, blanca y roja.',
  mc: 'Mónaco es roja arriba y blanca abajo.',
  pl: 'Polonia es blanca arriba y roja abajo.',
  at: 'Austria es roja, blanca y roja, de un rojo vivo.',
  lv: 'Letonia es de un rojo oscuro, con la franja blanca angosta.',
  be: 'Bélgica tiene las franjas paradas: negra, amarilla y roja.',
  de: 'Alemania tiene las franjas acostadas: negra, roja y amarilla.',
  dk: 'Dinamarca es roja con una cruz blanca.',
  no: 'Noruega es roja con una cruz azul y blanca.',
  is: 'Islandia es azul con una cruz roja y blanca.',
  se: 'Suecia es azul con una cruz amarilla.',
  fi: 'Finlandia es blanca con una cruz azul.',
  ro: 'Rumania es azul, amarilla y roja, sin escudo.',
  md: 'Moldavia lleva en el centro un escudo con un águila.',
  ad: 'Andorra lleva un escudo en el centro, con la franja amarilla más ancha.',
}

const mezclar = (a) => {
  const b = [...a]
  for (let i = b.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[b[i], b[j]] = [b[j], b[i]]
  }
  return b
}

const paisesDelGrupo = (g) => CONTINENTES.filter((c) => c.grupo === g).flatMap((c) => c.paises)

/**
 * 3 opciones malas: de la misma región primero (Norteamérica tiene 3 países,
 * así que se completa con el resto del continente). Desde 5.°, las parecidas.
 */
export function otrasOpciones(p, cont, grado = 3) {
  const del = mezclar(cont.paises.filter((x) => x.cod !== p.cod))
  const grupo = paisesDelGrupo(cont.grupo)
  const resto = mezclar(grupo.filter((x) => x.cod !== p.cod && !del.includes(x)))
  let orden = [...del, ...resto]
  if (Number(grado) >= 5) {
    const par = (PARECIDAS[p.cod] ?? []).map((c) => grupo.find((x) => x.cod === c)).filter(Boolean)
    orden = [...par, ...orden.filter((x) => !par.includes(x))]
  }
  return mezclar([p, ...orden.slice(0, 3)])
}

export const POR_TRAMO = 4
export const REPASO = 2

/**
 * Cuánto le costó un país. Lo pintado se guarda como `true` (antes del
 * 11-12-2026) o como 1 + los errores que tuvo: siempre «verdadero», así que
 * `pintados[cod]` sigue diciendo si está pintado.
 */
export const costoDe = (v) => (typeof v === 'number' ? Math.max(0, v - 1) : 0)
/** Lo pintado después de un repaso: baja si lo hizo a la primera, sube si no. */
export const conRepaso = (v, aLaPrimera) => 1 + Math.max(0, costoDe(v) + (aLaPrimera ? -1 : 1))

/** Cómo se repasa: en 1.° y 2.° no se leen capitales. */
export const modosRepaso = (grado) =>
  Number(grado) <= 2 ? ['bandera', 'globo'] : ['bandera', 'globo', 'capital']

/**
 * Un tramo: primero el repaso (hasta 2 países ya pintados, para no olvidar) y
 * después los 4 siguientes sin pintar, en el orden del continente. Con todo
 * pintado, el tramo es sólo repaso (5 países).
 *
 * El repaso empieza por los países que más le costaron y va cambiando de
 * pregunta —bandera, globo, capital—: si sólo repasara capitales, con el
 * tiempo olvidaría dónde queda cada país.
 */
export function armarTramo(contK, pintados = {}, grado = 3) {
  const cont = continenteDe(contK)
  const ya = mezclar(cont.paises.filter((p) => pintados[p.cod])).sort(
    (a, b) => costoDe(pintados[b.cod]) - costoDe(pintados[a.cod]),
  )
  const faltan = cont.paises.filter((p) => !pintados[p.cod])
  const repaso = ya.slice(0, faltan.length ? REPASO : 5)
  const modos = mezclar(modosRepaso(grado))
  const item = (tipo) => (p, i) => ({
    tipo,
    pais: p,
    ops: otrasOpciones(p, cont, grado),
    ...(tipo === 'repaso' ? { modo: modos[i % modos.length] } : {}),
  })
  return [...repaso.map(item('repaso')), ...faltan.slice(0, POR_TRAMO).map(item('pintar'))]
}

export const pintadosDe = (contK, pintados = {}) =>
  continenteDe(contK).paises.filter((p) => pintados[p.cod]).length
export const completo = (contK, pintados = {}) =>
  pintadosDe(contK, pintados) === continenteDe(contK).paises.length

export const grupoCompleto = (g, pintados = {}) =>
  grupoDe(g).regiones.every((c) => completo(c.k, pintados))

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

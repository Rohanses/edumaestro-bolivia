/**
 * Contextos para los problemas de Matemática (revisión de calidad, 30-12-2026).
 *
 * Antes un mismo problema salía siempre con la misma escena («Doña Rosa llevó
 * salteñas a la feria», «el viaje de La Paz a Oruro»): el niño de Riberalta o
 * de Yacuiba nunca se veía en ellos y, peor, respondía de memoria. Cada lista
 * tiene escenas de las cuatro regiones (altiplano, valles, llanos y Amazonía,
 * Chaco) y la prueba de contextos.test.js cuida que ninguna salga en más del
 * 40 % de las preguntas. Para revisar: que cada producto y lugar sea propio de
 * su región.
 */
import { pick } from './azar.js'

/** Quien vende algo contable en un mercado o feria. `f` = el producto es femenino. */
export const VENTAS = [
  {
    quien: 'Doña Rosa',
    que: 'salteñas',
    f: true,
    donde: 'la feria de El Alto',
    emoji: '🥟',
    region: 'altiplano',
  },
  {
    quien: 'Doña Elvira',
    que: 'empanadas de queso',
    f: true,
    donde: 'la feria de Tarija',
    emoji: '🥟',
    region: 'valles',
  },
  {
    quien: 'Don Ernesto',
    que: 'cuñapés',
    f: false,
    donde: 'el mercado de Montero',
    emoji: '🧀',
    region: 'llanos',
  },
  {
    quien: 'Doña Nely',
    que: 'chipas',
    f: true,
    donde: 'la feria de Yacuiba',
    emoji: '🥯',
    region: 'chaco',
  },
  {
    quien: 'Don Abel',
    que: 'pasteles de yuca',
    f: false,
    donde: 'el mercado de Trinidad',
    emoji: '🥮',
    region: 'amazonia',
  },
  {
    quien: 'Doña Lidia',
    que: 'humintas',
    f: true,
    donde: 'la feria de Quillacollo',
    emoji: '🌽',
    region: 'valles',
  },
]

/** Un vehículo donde sube y baja gente. */
export const VEHICULOS = [
  { que: 'el micro', emoji: '🚌', region: 'altiplano' },
  { que: 'el teleférico', emoji: '🚡', region: 'altiplano' },
  { que: 'el bus a Sucre', emoji: '🚌', region: 'valles' },
  { que: 'el micro de Santa Cruz', emoji: '🚌', region: 'llanos' },
  { que: 'la lancha del río Mamoré', emoji: '🛥️', region: 'amazonia' },
  { que: 'el bus a Villa Montes', emoji: '🚌', region: 'chaco' },
]

/** Algo que viene en cajas o bolsas con la misma cantidad. */
export const ENVASES = [
  { caja: 'Una caja', trae: 'huevos', emoji: '📦', region: 'valles' },
  { caja: 'Una bolsa', trae: 'naranjas de Caranavi', emoji: '🛍️', region: 'amazonia' },
  { caja: 'Un cajón', trae: 'duraznos de Tarija', emoji: '📦', region: 'valles' },
  { caja: 'Una bolsa', trae: 'panes marraqueta', emoji: '🛍️', region: 'altiplano' },
  { caja: 'Un racimo', trae: 'plátanos del Chapare', emoji: '🍌', region: 'llanos' },
  { caja: 'Una caja', trae: 'mangos de Villa Montes', emoji: '📦', region: 'chaco' },
]

/** Algo que se pesa: pregunta en gramos. */
export const PESADOS = [
  { que: 'papa', emoji: '🥔', region: 'altiplano' },
  { que: 'quinua', emoji: '🌾', region: 'altiplano' },
  { que: 'arroz', emoji: '🍚', region: 'llanos' },
  { que: 'castaña', emoji: '🌰', region: 'amazonia' },
  { que: 'maní', emoji: '🥜', region: 'chaco' },
  { que: 'durazno', emoji: '🍑', region: 'valles' },
]

/** Un producto que se vende por kilo, con su precio de kilo (en múltiplos de 5). */
export const POR_KILO = [
  { que: 'carne', emoji: '🥩', region: 'llanos' },
  { que: 'pescado surubí', emoji: '🐟', region: 'amazonia' },
  { que: 'queso de Tarija', emoji: '🧀', region: 'valles' },
  { que: 'carne de llama', emoji: '🥩', region: 'altiplano' },
  { que: 'pollo', emoji: '🍗', region: 'valles' },
  { que: 'miel del Chaco', emoji: '🍯', region: 'chaco' },
]

/** Una comida redonda que se parte en partes iguales. */
export const REDONDAS = [
  { n: 'la torta', de: 'de la torta' },
  { n: 'la pizza', de: 'de la pizza' },
  { n: 'el queque', de: 'del queque' },
  { n: 'la tortilla de maíz', de: 'de la tortilla' },
  { n: 'el pastel de quinua', de: 'del pastel' },
]

/** Dos personas de una misma familia o curso. */
export const PAREJAS = [
  ['Ana', 'Luis'],
  ['Wara', 'Iver'],
  ['Mayra', 'Joel'],
  ['Nayeli', 'Dylan'],
  ['Inés', 'Mateo'],
  ['Kantuta', 'Franz'],
]

/** Un viaje en bus con su rango de duración en minutos (para pasar a horas). */
export const VIAJES = [
  { de: 'La Paz', a: 'Oruro', min: [180, 240], region: 'altiplano' },
  { de: 'Cochabamba', a: 'Quillacollo', min: [30, 60], region: 'valles' },
  { de: 'Sucre', a: 'Potosí', min: [150, 200], region: 'valles' },
  { de: 'Santa Cruz', a: 'Samaipata', min: [140, 190], region: 'llanos' },
  { de: 'Trinidad', a: 'San Ignacio de Moxos', min: [90, 150], region: 'amazonia' },
  { de: 'Yacuiba', a: 'Villa Montes', min: [70, 120], region: 'chaco' },
]

/** Lugares donde de madrugada puede helar (bajo cero). */
export const FRIOS = ['Oruro', 'El Alto', 'Potosí', 'Uyuni', 'Tupiza', 'Patacamaya']

/** Un terreno que se cerca con alambre. */
export const TERRENOS = [
  'Un terreno de la comunidad',
  'Un corral de llamas',
  'Un chaco de yuca',
  'Una huerta de durazno',
  'Un potrero de ganado',
  'Una cancha del barrio',
]

/** Lo que se compra en dos clases distintas, con lo que cuesta cada cosa. */
export const COMPRAS = [
  ['cuadernos', 'libros', '📒', '📕'],
  ['cuñapés', 'refrescos', '🧀', '🥤'],
  ['marraquetas', 'quesos', '🍞', '🧀'],
  ['plátanos', 'papayas', '🍌', '🥭'],
  ['lápices', 'gomas', '✏️', '🧽'],
  ['choclos', 'habas', '🌽', '🫘'],
]

/** Un recipiente grande que llena vasos. */
export const JARRAS = [
  'una jarra de mocochinchi',
  'una jarra de limonada',
  'una botella de chicha morada',
  'una jarra de somó',
  'un termo de api',
  'una jarra de jugo de motacú',
]

/** Un reparto en partes iguales: qué se reparte, entre quiénes y quién recibe. */
export const REPARTOS = [
  ['cuadernos', 'cursos', 'cada curso'],
  ['plantines de queñua', 'comunidades', 'cada comunidad'],
  ['naranjas', 'cajones', 'cada cajón'],
  ['ladrillos', 'familias', 'cada familia'],
  ['alevines de pacú', 'estanques', 'cada estanque'],
  ['bolsas de semilla de maní', 'productores', 'cada productor'],
]

/** Quien regala parte de lo que junta. `f` = lo que junta es femenino. */
export const REGALOS = [
  { quien: 'Juan', que: 'figuritas', f: true, a: 'su primo', emoji: '🃏' },
  { quien: 'Wara', que: 'canicas', f: true, a: 'su hermana', emoji: '🔮' },
  { quien: 'Iver', que: 'stickers', f: false, a: 'su amigo', emoji: '⭐' },
  { quien: 'Nayeli', que: 'semillas de girasol', f: true, a: 'su vecina', emoji: '🌻' },
  { quien: 'Joel', que: 'tapitas', f: true, a: 'su primo', emoji: '🔴' },
  { quien: 'Kantuta', que: 'botones', f: false, a: 'su abuela', emoji: '🔘' },
]

/** Algo con precio rebajado (en singular: «Una mochila cuesta…»). */
export const REBAJAS = [
  'Una mochila',
  'Una chompa de alpaca',
  'Una hamaca de Moxos',
  'Un aguayo',
  'Una pelota',
  'Una carpa',
]

/** Un ambiente rectangular con piso. */
export const AMBIENTES = [
  'Un cuarto',
  'Un aula',
  'Una tienda',
  'Un patio',
  'Una cocina',
  'Un galpón',
]

export const contexto = (lista) => pick(lista)

/**
 * Contexto del sur andino para la prueba de Perú (pieza 5, 27-12-2026):
 * situaciones significativas de Puno y Cusco y un apoyo de Educación
 * Intercultural Bilingüe (EIB) en quechua y aymara.
 *
 * POR QUÉ esto es lo que diferencia a PDCFaster: ninguno de los generadores
 * peruanos revisados en el plan ofrece sesiones con apoyo en lengua originaria.
 *
 * ⚠ Las palabras son de APOYO y están POR REVISAR con un hablante nativo antes
 * de mostrarse a docentes (quechua Cusco-Collao, aymara del altiplano de Puno).
 * Hay variación por zona: el Word lo dice para que el docente ajuste.
 */

export const REVISADO_POR_HABLANTE = false

export const REGIONES = ['Puno', 'Cusco']

/**
 * Situación significativa = el reto del contexto que da sentido a la sesión.
 * `competencias` son ids de cneb.js; `grados` el tramo donde encaja mejor.
 */
export const SITUACIONES = [
  {
    id: 'feria-semanal',
    region: 'Puno',
    area: 'Matemática',
    grados: [1, 6],
    titulo: 'La feria semanal del pueblo',
    situacion:
      'Cada semana las familias llevan papa, chuño, quinua, habas y queso a la feria. ¿Qué producto llevan más familias de nuestra aula y cuánto se vende? Contaremos, organizaremos los datos y los presentaremos a la comunidad.',
    competencias: ['datos', 'cantidad'],
    lengua: 'aymara',
  },
  {
    id: 'candelaria',
    region: 'Puno',
    area: 'Comunicación',
    grados: [1, 6],
    titulo: 'La Festividad de la Virgen de la Candelaria',
    situacion:
      'En febrero Puno se llena de danzas y música. Muchas familias participan, pero no todos conocen su historia. ¿Cómo podemos contar a otros niños lo que significa la fiesta para nuestra comunidad? Escribiremos y presentaremos lo que sabemos.',
    competencias: ['oral', 'escribe', 'lee'],
    lengua: 'aymara',
  },
  {
    id: 'heladas',
    region: 'Puno',
    area: 'Matemática',
    grados: [3, 6],
    titulo: 'Nos cuidamos de las heladas',
    situacion:
      'En junio y julio las temperaturas bajan mucho en la madrugada y los niños se enferman. ¿Cuánto baja la temperatura cada día? Registraremos la temperatura de la semana, la compararemos y propondremos cómo abrigarnos.',
    competencias: ['datos', 'cantidad'],
    lengua: 'aymara',
  },
  {
    id: 'totora-titicaca',
    region: 'Puno',
    area: 'Matemática',
    grados: [3, 6],
    titulo: 'Las balsas de totora del lago Titicaca',
    situacion:
      'Las familias del lago construyen balsas e islas con totora. ¿Cuántos atados de totora hacen falta para una balsa? Mediremos, contaremos y buscaremos la regla que siguen los constructores.',
    competencias: ['cantidad', 'regularidad', 'forma'],
    lengua: 'aymara',
  },
  {
    id: 'cuidamos-el-lago',
    region: 'Puno',
    area: 'Comunicación',
    grados: [3, 6],
    titulo: 'Cuidamos el lago',
    situacion:
      'En la orilla del lago aparecen bolsas y botellas. ¿Cómo podemos convencer a las familias de no botar basura? Leeremos información, conversaremos y escribiremos un afiche para la comunidad.',
    competencias: ['lee', 'escribe', 'oral'],
    lengua: 'aymara',
  },
  {
    id: 'alpacas',
    region: 'Puno',
    area: 'Matemática',
    grados: [1, 4],
    titulo: 'Las alpacas de mi comunidad',
    situacion:
      'Muchas familias crían alpacas y venden su fibra. ¿Cuántas alpacas tiene cada familia y cuántas crías nacieron este año? Contaremos, agruparemos y compararemos cantidades.',
    competencias: ['cantidad', 'datos'],
    lengua: 'quechua',
  },
  {
    id: 'tejidos-chinchero',
    region: 'Cusco',
    area: 'Matemática',
    grados: [3, 6],
    titulo: 'Los tejidos de Chinchero',
    situacion:
      'Las tejedoras de Chinchero hacen diseños (pallay) que se repiten. ¿Qué matemática hay en un tejido? Descubriremos los patrones, los continuaremos y escribiremos su regla.',
    competencias: ['regularidad', 'forma'],
    lengua: 'quechua',
  },
  {
    id: 'inti-raymi',
    region: 'Cusco',
    area: 'Comunicación',
    grados: [1, 6],
    titulo: 'El Inti Raymi',
    situacion:
      'Cada 24 de junio se celebra el Inti Raymi en Cusco. Muchos visitantes preguntan qué significa. ¿Cómo explicamos la fiesta del Sol a quienes vienen de lejos? Prepararemos una exposición y un texto informativo.',
    competencias: ['oral', 'escribe', 'lee'],
    lengua: 'quechua',
  },
  {
    id: 'siembra-papa',
    region: 'Cusco',
    area: 'Matemática',
    grados: [1, 6],
    titulo: 'Sembramos papa nativa',
    situacion:
      'En nuestra comunidad hay muchas variedades de papa. ¿Cuántos surcos y cuántas semillas necesitamos para la chacra de la escuela? Mediremos el terreno, contaremos y repartiremos.',
    competencias: ['cantidad', 'forma'],
    lengua: 'quechua',
  },
  {
    id: 'mercado',
    region: 'Cusco',
    area: 'Matemática',
    grados: [2, 6],
    titulo: 'Compramos en el mercado',
    situacion:
      'Las familias compran y venden en el mercado del pueblo. ¿Cuánto cuesta preparar un almuerzo para el aula? Haremos una lista de precios en soles, sumaremos y daremos vuelto.',
    competencias: ['cantidad'],
    lengua: 'quechua',
  },
  {
    id: 'qhapaq-nan',
    region: 'Cusco',
    area: 'Matemática',
    grados: [4, 6],
    titulo: 'Los caminos del Qhapaq Ñan',
    situacion:
      'Por nuestra zona pasa un camino inca. ¿Cómo explicamos a un visitante por dónde ir de la escuela al camino? Haremos un croquis con puntos de referencia y distancias.',
    competencias: ['forma'],
    lengua: 'quechua',
  },
  {
    id: 'cuentos-abuelos',
    region: 'Cusco',
    area: 'Comunicación',
    grados: [1, 6],
    titulo: 'Los cuentos de nuestros abuelos',
    situacion:
      'Los abuelos saben historias del zorro, el cóndor y los apus que los niños ya casi no escuchan. ¿Cómo guardamos esas historias? Las escucharemos, las contaremos y armaremos un libro del aula.',
    competencias: ['oral', 'lee', 'escribe'],
    lengua: 'quechua',
  },
]

export function situacionesPara({ region, area, grado } = {}) {
  const n = Number(String(grado ?? '').match(/\d/)?.[0])
  return SITUACIONES.filter(
    (s) =>
      (!region || s.region === region) &&
      (!area || s.area === area) &&
      (!n || (n >= s.grados[0] && n <= s.grados[1])),
  )
}

export const situacionPorId = (id) => SITUACIONES.find((s) => s.id === id) ?? null

export const LENGUAS = {
  quechua: {
    nombre: 'Quechua (Cusco-Collao)',
    saludo: 'Allin p’unchay, wawakuna. ¿Imaynallan kachkankichis?',
  },
  aymara: { nombre: 'Aymara', saludo: 'Kamisaki, wawanaka.' },
}

/**
 * Palabras de apoyo por grupo. Cada fila: castellano y la palabra en cada
 * lengua. Para la sesión se eligen grupos, no palabras sueltas.
 */
export const PALABRAS = {
  saludos: [
    { es: 'Buenos días', quechua: 'Allin p’unchay', aymara: 'Aski urukipana' },
    { es: '¿Cómo estás?', quechua: '¿Imaynallan kachkanki?', aymara: '¿Kamisaki?' },
    { es: 'Bien', quechua: 'Allinmi', aymara: 'Waliki' },
    { es: 'Gracias', quechua: 'Añaychayki', aymara: 'Yuspajara' },
    { es: 'Hasta luego', quechua: 'Tupananchiskama', aymara: 'Jikisiñkama' },
  ],
  consignas: [
    { es: 'Escucha', quechua: 'Uyariy', aymara: 'Ist’am' },
    { es: 'Mira', quechua: 'Qhaway', aymara: 'Uñjam' },
    { es: 'Lee', quechua: 'Ñawiriy', aymara: 'Ullam' },
    { es: 'Escribe', quechua: 'Qillqay', aymara: 'Qillqam' },
    { es: 'Cuenta (los números)', quechua: 'Yupay', aymara: 'Jakhum' },
    { es: 'Habla', quechua: 'Rimay', aymara: 'Arsum' },
  ],
  numeros: [
    { es: 'Uno', quechua: 'Huk', aymara: 'Maya' },
    { es: 'Dos', quechua: 'Iskay', aymara: 'Paya' },
    { es: 'Tres', quechua: 'Kimsa', aymara: 'Kimsa' },
    { es: 'Cuatro', quechua: 'Tawa', aymara: 'Pusi' },
    { es: 'Cinco', quechua: 'Pichqa', aymara: 'Phisqa' },
    { es: 'Seis', quechua: 'Suqta', aymara: 'Suxta' },
    { es: 'Siete', quechua: 'Qanchis', aymara: 'Paqallqu' },
    { es: 'Ocho', quechua: 'Pusaq', aymara: 'Kimsaqallqu' },
    { es: 'Nueve', quechua: 'Isqun', aymara: 'Llätunka' },
    { es: 'Diez', quechua: 'Chunka', aymara: 'Tunka' },
  ],
  escuela: [
    { es: 'Escuela', quechua: 'Yachay wasi', aymara: 'Yatiqaña uta' },
    { es: 'Profesor, profesora', quechua: 'Yachachiq', aymara: 'Yatichiri' },
    { es: 'Estudiante', quechua: 'Yachaqaq', aymara: 'Yatiqiri' },
    { es: 'Comunidad', quechua: 'Ayllu', aymara: 'Ayllu' },
  ],
  campo: [
    { es: 'Chacra', quechua: 'Chakra', aymara: 'Yapu' },
    { es: 'Papa', quechua: 'Papa', aymara: 'Ch’uqi' },
    { es: 'Maíz', quechua: 'Sara', aymara: 'Tunqu' },
    { es: 'Quinua', quechua: 'Kinwa', aymara: 'Jupha' },
    { es: 'Agua', quechua: 'Yaku', aymara: 'Uma' },
    { es: 'Grande', quechua: 'Hatun', aymara: 'Jach’a' },
    { es: 'Pequeño', quechua: 'Huch’uy', aymara: 'Jisk’a' },
  ],
}

export const GRUPOS = [
  ['saludos', 'Saludos'],
  ['consignas', 'Consignas de clase'],
  ['numeros', 'Números del 1 al 10'],
  ['escuela', 'La escuela'],
  ['campo', 'La chacra y el campo'],
]

/** Grupos que convienen por área: los números sirven en Matemática, no tanto en Comunicación. */
export function gruposSugeridos(area) {
  return area === 'Matemática'
    ? ['saludos', 'consignas', 'numeros']
    : ['saludos', 'consignas', 'escuela']
}

/** Filas castellano → lengua de los grupos elegidos, sin repetir. */
export function palabrasDe(lengua, grupos = []) {
  if (!LENGUAS[lengua]) return []
  const vistas = new Set()
  return grupos
    .flatMap((g) => PALABRAS[g] ?? [])
    .filter((p) => !vistas.has(p.es) && vistas.add(p.es))
    .map((p) => ({ es: p.es, lo: p[lengua] }))
}

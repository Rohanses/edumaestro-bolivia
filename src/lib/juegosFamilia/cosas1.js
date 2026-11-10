// Lo que se cuenta, se compara y se ordena en los juegos de 1.° (dueño,
// 10-11-2026: «muchos juegos son repetitivos… todo el tiempo habla de
// manzanas y naranjas y otro se juega con solo cuatro animales»).
//
// Antes cada juego de 1.° traía su propia listita fija de 4 a 8 dibujos, así que
// el niño veía siempre lo mismo. Aquí hay un banco grande, con animales, comida,
// juguetes y cosas de la escuela y de la casa de Bolivia, y cada ronda saca
// otros. Cada cosa sabe su nombre en singular y plural y si es femenino, para
// que la pregunta diga «¿Cuántas llamas hay?» y no «¿Cuántos hay?».
//
// Sin importar generadores.js (él también usa este archivo).
const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))
const mezclar = (xs) => {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}
const pick = (xs) => xs[Math.floor(Math.random() * xs.length)]

const c = (e, s, p, f = false, extra = {}) => ({ e, s, p, f, ...extra })

/** Animales del campo, del Altiplano, de los valles y de la Amazonía. `t`: tamaño 1 (chico) a 6 (enorme). */
export const ANIMALES = [
  c('🦙', 'llama', 'llamas', true, { t: 4 }),
  c('🐑', 'oveja', 'ovejas', true, { t: 3 }),
  c('🐄', 'vaca', 'vacas', true, { t: 5 }),
  c('🐖', 'chancho', 'chanchos', false, { t: 4 }),
  c('🐔', 'gallina', 'gallinas', true, { t: 2 }),
  c('🐥', 'pollito', 'pollitos', false, { t: 1 }),
  c('🦆', 'pato', 'patos', false, { t: 2 }),
  c('🐴', 'caballo', 'caballos', false, { t: 5 }),
  c('🐐', 'cabra', 'cabras', true, { t: 3 }),
  c('🐕', 'perro', 'perros', false, { t: 3 }),
  c('🐈', 'gato', 'gatos', false, { t: 2 }),
  c('🐇', 'conejo', 'conejos', false, { t: 2 }),
  c('🐹', 'cuy', 'cuyes', false, { t: 1 }),
  c('🦅', 'cóndor', 'cóndores', false, { t: 4 }),
  c('🦩', 'flamenco', 'flamencos', false, { t: 3 }),
  c('🦜', 'paraba', 'parabas', true, { t: 2 }),
  c('🐆', 'jaguar', 'jaguares', false, { t: 5 }),
  c('🐒', 'mono', 'monos', false, { t: 3 }),
  c('🦥', 'perezoso', 'perezosos', false, { t: 3 }),
  c('🐢', 'tortuga', 'tortugas', true, { t: 2 }),
  c('🐊', 'lagarto', 'lagartos', false, { t: 5 }),
  c('🐬', 'bufeo', 'bufeos', false, { t: 5 }),
  c('🐟', 'pez', 'peces', false, { t: 1 }),
  c('🐸', 'rana', 'ranas', true, { t: 1 }),
  c('🦋', 'mariposa', 'mariposas', true, { t: 1 }),
  c('🐝', 'abeja', 'abejas', true, { t: 1 }),
  c('🐞', 'mariquita', 'mariquitas', true, { t: 1 }),
  c('🐌', 'caracol', 'caracoles', false, { t: 1 }),
  c('🦉', 'búho', 'búhos', false, { t: 2 }),
  c('🐍', 'víbora', 'víboras', true, { t: 3 }),
  c('🐘', 'elefante', 'elefantes', false, { t: 6 }),
  c('🦒', 'jirafa', 'jirafas', true, { t: 6 }),
]

/** Comida de la feria y de la casa (sin precio: aquí sólo se cuenta). */
export const COMIDA = [
  c('🍊', 'mandarina', 'mandarinas', true),
  c('🍌', 'plátano', 'plátanos'),
  c('🍎', 'manzana', 'manzanas', true),
  c('🍐', 'pera', 'peras', true),
  c('🍇', 'racimo de uvas', 'racimos de uvas'),
  c('🍓', 'frutilla', 'frutillas', true),
  c('🥭', 'mango', 'mangos'),
  c('🍑', 'durazno', 'duraznos'),
  c('🥑', 'palta', 'paltas', true),
  c('🍋', 'limón', 'limones'),
  c('🥥', 'coco', 'cocos'),
  c('🌽', 'choclo', 'choclos'),
  c('🥔', 'papa', 'papas', true),
  c('🥕', 'zanahoria', 'zanahorias', true),
  c('🍅', 'tomate', 'tomates'),
  c('🧅', 'cebolla', 'cebollas', true),
  c('🥚', 'huevo', 'huevos'),
  c('🍞', 'pan', 'panes'),
  c('🥟', 'salteña', 'salteñas', true),
  c('🍪', 'galleta', 'galletas', true),
  c('🍬', 'dulce', 'dulces'),
  c('🍭', 'chupete', 'chupetes'),
]

/** Juguetes y cosas de la escuela y de la casa. */
export const COSAS = [
  c('⚽', 'pelota', 'pelotas', true),
  c('🎈', 'globo', 'globos'),
  c('🪁', 'barrilete', 'barriletes'),
  c('🧸', 'osito', 'ositos'),
  c('🪀', 'yoyo', 'yoyos'),
  c('🎲', 'dado', 'dados'),
  c('🚗', 'autito', 'autitos'),
  c('✏️', 'lápiz', 'lápices'),
  c('🖍️', 'crayón', 'crayones'),
  c('📕', 'libro', 'libros'),
  c('📒', 'cuaderno', 'cuadernos'),
  c('✂️', 'tijera', 'tijeras', true),
  c('🎒', 'mochila', 'mochilas', true),
  c('🧦', 'media', 'medias', true),
  c('🧤', 'guante', 'guantes'),
  c('🧢', 'gorra', 'gorras', true),
  c('🥄', 'cuchara', 'cucharas', true),
  c('🥣', 'plato', 'platos'),
  c('🕯️', 'vela', 'velas', true),
  c('🔑', 'llave', 'llaves', true),
  c('🌼', 'flor', 'flores', true),
  c('🍂', 'hoja', 'hojas', true),
  c('⭐', 'estrella', 'estrellas', true),
  c('🐚', 'caracola', 'caracolas', true),
]

/** Todo lo que se puede contar con el dedo. */
export const TODO = [...ANIMALES, ...COMIDA, ...COSAS]

/** `n` cosas distintas del banco (sin repetir el dibujo). */
export const variado = (n = 1, banco = TODO) => mezclar(banco).slice(0, n)

/** «¿Cuántas llamas…» / «¿Cuántos perros…» */
export const cuantosDe = (x) => `${x.f ? 'Cuántas' : 'Cuántos'} ${x.p}`

/** El verbo en singular o plural: «llega 1», «llegan 3». */
const v = (n, uno, varios) => (n === 1 ? uno : varios)

/** «3 llamas», «1 llama». */
export const nDe = (x, n) => `${n} ${n === 1 ? x.s : x.p}`

/** Nombres de niñas y niños de Bolivia para los cuentitos. */
export const NINOS = [
  'Ana',
  'Beto',
  'Rosa',
  'Juan',
  'Luci',
  'Mateo',
  'Wara',
  'Kevin',
  'Sami',
  'Pedro',
  'Inti',
  'Nayra',
  'Diego',
  'Valeria',
  'Tomás',
  'Lupe',
]

/**
 * Cuentitos de sumar y quitar, con lo que pasa de verdad en el campo, la casa
 * y la escuela. `x` es lo que se cuenta; cada cuento elige su banco.
 */
const CUENTOS_SUMA = [
  {
    banco: ANIMALES.filter((a) => ['🐑', '🦙', '🐄', '🐖', '🐔', '🦆', '🐴', '🐇'].includes(a.e)),
    texto: (x, a, b) =>
      `En el corral hay ${nDe(x, a)}. ${v(b, 'Llega', 'Llegan')} ${b} más. ¿${cuantosDe(x)} hay ahora?`,
  },
  {
    banco: ANIMALES.filter((a) => ['🦜', '🦉', '🦋', '🐝', '🦅'].includes(a.e)),
    texto: (x, a, b) =>
      `En el árbol hay ${nDe(x, a)}. ${v(b, 'Llega', 'Llegan')} volando ${b} más. ¿${cuantosDe(x)} hay en el árbol?`,
  },
  {
    banco: ANIMALES.filter((a) => ['🐟', '🐸', '🐢', '🦆', '🦩'].includes(a.e)),
    texto: (x, a, b) =>
      `En el lago hay ${nDe(x, a)}. ${v(b, 'Llega', 'Llegan')} ${b} más. ¿${cuantosDe(x)} hay en el lago?`,
  },
  {
    banco: COMIDA,
    texto: (x, a, b, quien) =>
      `${quien} tiene ${nDe(x, a)}. Su abuela le da ${b} más. ¿${cuantosDe(x)} tiene ahora?`,
  },
  {
    banco: COSAS.filter((x) => ['✏️', '🖍️', '📕', '📒', '✂️'].includes(x.e)),
    texto: (x, a, b) =>
      `En la mesa de la maestra hay ${nDe(x, a)}. Ella trae ${b} más. ¿${cuantosDe(x)} hay?`,
  },
  {
    banco: COSAS.filter((x) => ['⚽', '🎈', '🪁', '🧸', '🪀', '🎲', '🚗'].includes(x.e)),
    texto: (x, a, b, quien) =>
      `${quien} tiene ${nDe(x, a)}. En su cumpleaños le regalan ${b} más. ¿${cuantosDe(x)} tiene ahora?`,
  },
  {
    banco: COMIDA.filter((x) => ['🍞', '🥟', '🍪', '🥚'].includes(x.e)),
    texto: (x, a, b) =>
      `En la canasta hay ${nDe(x, a)}. Mamá pone ${b} más. ¿${cuantosDe(x)} hay en la canasta?`,
  },
]

const CUENTOS_RESTA = [
  {
    banco: ANIMALES.filter((a) => ['🦜', '🦉', '🦋', '🐝', '🦅'].includes(a.e)),
    texto: (x, a, b) =>
      `En el árbol hay ${nDe(x, a)}. ${v(b, 'Se va', 'Se van')} volando ${b}. ¿${cuantosDe(x)} se quedan?`,
  },
  {
    banco: ANIMALES.filter((a) => ['🐑', '🦙', '🐄', '🐖', '🐔', '🐴', '🐇'].includes(a.e)),
    texto: (x, a, b) =>
      `En el corral hay ${nDe(x, a)}. ${v(b, 'Sale', 'Salen')} ${b} a comer pasto. ¿${cuantosDe(x)} quedan en el corral?`,
  },
  {
    banco: COMIDA,
    texto: (x, a, b, quien) =>
      `${quien} tiene ${nDe(x, a)}. Comparte ${b} con su hermano. ¿${cuantosDe(x)} le quedan?`,
  },
  {
    banco: COSAS.filter((x) => ['🎈'].includes(x.e)),
    texto: (x, a, b) =>
      `En la fiesta hay ${nDe(x, a)}. ${v(b, 'Se revienta', 'Se revientan')} ${b}. ¿Cuántos quedan?`,
  },
  {
    banco: COSAS.filter((x) => ['✏️', '🖍️', '📕', '📒', '🧦', '🥄', '🥣'].includes(x.e)),
    texto: (x, a, b) =>
      `En la caja hay ${nDe(x, a)}. Sacamos ${b}. ¿${cuantosDe(x)} quedan en la caja?`,
  },
  {
    banco: ANIMALES.filter((a) => ['🐟', '🐸', '🐢', '🦆'].includes(a.e)),
    texto: (x, a, b) =>
      `En el río nadan ${nDe(x, a)}. ${b} ${v(b, 'se esconde', 'se esconden')} debajo de una piedra. ¿${cuantosDe(x)} se ven?`,
  },
]

/** Un cuentito de sumar: { pregunta, x } con a y b ya puestos. */
export function cuentoSuma(a, b) {
  const k = pick(CUENTOS_SUMA)
  const x = pick(k.banco)
  return { pregunta: k.texto(x, a, b, pick(NINOS)), x }
}
/** Un cuentito de quitar: { pregunta, x }. */
export function cuentoResta(a, b) {
  const k = pick(CUENTOS_RESTA)
  const x = pick(k.banco)
  return { pregunta: k.texto(x, a, b, pick(NINOS)), x }
}

/**
 * Temas de pictogramas: lo que pregunta una encuesta del curso. Cada fila es
 * [nombre, dibujo].
 */
export const TEMAS_PICTO = [
  {
    titulo: 'Animales de la granja',
    filas: [
      ['Vacas', '🐄'],
      ['Ovejas', '🐑'],
      ['Gallinas', '🐔'],
      ['Chanchos', '🐖'],
      ['Patos', '🦆'],
    ],
  },
  {
    titulo: 'Animales que vimos en el paseo',
    filas: [
      ['Mariposas', '🦋'],
      ['Ranas', '🐸'],
      ['Caracoles', '🐌'],
      ['Abejas', '🐝'],
      ['Mariquitas', '🐞'],
    ],
  },
  {
    titulo: 'Animales de la Amazonía',
    filas: [
      ['Parabas', '🦜'],
      ['Monos', '🐒'],
      ['Tortugas', '🐢'],
      ['Perezosos', '🦥'],
      ['Bufeos', '🐬'],
    ],
  },
  {
    titulo: 'Fruta preferida',
    filas: [
      ['Plátano', '🍌'],
      ['Mandarina', '🍊'],
      ['Uva', '🍇'],
      ['Frutilla', '🍓'],
      ['Mango', '🥭'],
      ['Durazno', '🍑'],
    ],
  },
  {
    titulo: '¿Qué llevamos en la lonchera?',
    filas: [
      ['Pan', '🍞'],
      ['Huevo', '🥚'],
      ['Galletas', '🍪'],
      ['Choclo', '🌽'],
      ['Fruta', '🍐'],
    ],
  },
  {
    titulo: 'Juego preferido del recreo',
    filas: [
      ['Fútbol', '⚽'],
      ['Saltar', '🤸'],
      ['Barrilete', '🪁'],
      ['Yoyo', '🪀'],
      ['Canicas', '🔵'],
    ],
  },
  {
    titulo: '¿Cómo llegamos a la escuela?',
    filas: [
      ['Micro', '🚌'],
      ['Caminando', '🚶'],
      ['Bici', '🚲'],
      ['Moto', '🛵'],
      ['Teleférico', '🚡'],
    ],
  },
  {
    titulo: '¿Cómo estuvo el día?',
    filas: [
      ['Sol', '☀️'],
      ['Nublado', '☁️'],
      ['Lluvia', '🌧️'],
      ['Viento', '🌬️'],
    ],
  },
  {
    titulo: 'Nuestra mascota',
    filas: [
      ['Perro', '🐕'],
      ['Gato', '🐈'],
      ['Pez', '🐟'],
      ['Conejo', '🐇'],
      ['Cuy', '🐹'],
    ],
  },
  {
    titulo: 'Color preferido',
    filas: [
      ['Rojo', '🟥'],
      ['Azul', '🟦'],
      ['Verde', '🟩'],
      ['Amarillo', '🟨'],
      ['Morado', '🟪'],
    ],
  },
]

/** Un tema con `k` filas al azar y cantidades distintas entre 1 y `max`. */
export function temaPicto(k = 3, max = 6) {
  const t = pick(TEMAS_PICTO)
  const filas = mezclar(t.filas).slice(0, k)
  let n = filas.map(() => rnd(1, max))
  for (let i = 0; i < 20 && new Set(n).size < k; i++) n = filas.map(() => rnd(1, max))
  return { titulo: t.titulo, filas: filas.map(([nom, e], i) => [nom, e, n[i]]) }
}

/** Dibujos para las series de colores y figuras: muchos, para que cada ronda traiga otros. */
export const SIMBOLOS = [
  '🔴',
  '🔵',
  '🟡',
  '🟢',
  '🟣',
  '🟠',
  '⭐',
  '🌙',
  '☀️',
  '❤️',
  '🔺',
  '🟦',
  '🌼',
  '🍃',
  '🌽',
  '🦙',
  '🐟',
  '🐸',
  '🦋',
  '🍓',
  '🍌',
  '⚽',
  '🎈',
  '🧦',
  '✏️',
]

/** Parejas para la balanza de 1.°: [pesado, liviano]. */
export const PAREJAS_PESO = [
  ['🍉', '🍒', 'la sandía', 'la cereza'],
  ['🐄', '🐥', 'la vaca', 'el pollito'],
  ['🧱', '🪶', 'el ladrillo', 'la pluma'],
  ['🎃', '🍓', 'el zapallo', 'la frutilla'],
  ['🦙', '🐹', 'la llama', 'el cuy'],
  ['🛢️', '🥄', 'el turril', 'la cuchara'],
  ['🍍', '🍋', 'la piña', 'el limón'],
  ['🥥', '🥜', 'el coco', 'el maní'],
  ['🎒', '✏️', 'la mochila', 'el lápiz'],
  ['🐴', '🐇', 'el caballo', 'el conejo'],
  ['🪨', '🍂', 'la piedra', 'la hoja'],
  ['📚', '📄', 'los libros', 'la hoja de papel'],
  ['🐖', '🐔', 'el chancho', 'la gallina'],
  ['🧀', '🍬', 'el queso', 'el dulce'],
  ['🐊', '🐸', 'el lagarto', 'la rana'],
  ['🪑', '🧸', 'la silla', 'el osito'],
]

/** Frutas y verduras para la balanza de «cuántas pesan igual que…». */
export const PARA_BALANZA = [
  c('🍊', 'mandarina', 'mandarinas', true),
  c('🍎', 'manzana', 'manzanas', true),
  c('🍐', 'pera', 'peras', true),
  c('🥔', 'papa', 'papas', true),
  c('🥕', 'zanahoria', 'zanahorias', true),
  c('🍅', 'tomate', 'tomates'),
  c('🧅', 'cebolla', 'cebollas', true),
  c('🍋', 'limón', 'limones'),
  c('🥭', 'mango', 'mangos'),
  c('🍑', 'durazno', 'duraznos'),
  c('🥑', 'palta', 'paltas', true),
  c('🥚', 'huevo', 'huevos'),
]

/** Lo que pasa en orden: para «¿Qué pasa primero?». */
export const SECUENCIAS = {
  N: [
    ['🥚', '🐣', '🐥'],
    ['🌱', '🌿', '🌳'],
    ['🌅', '☀️', '🌙'],
    ['🥛', '🥣', '😋'],
    ['🌰', '🌱', '🌻'],
    ['☁️', '🌧️', '🌈'],
    ['🍞', '🔪', '🥪'],
  ],
  P: [
    ['🥚', '🐣', '🐥', '🐔'],
    ['🌰', '🌱', '🌿', '🌳'],
    ['🌅', '☀️', '🌇', '🌙'],
    ['🍞', '🔪', '🥪', '😋'],
    ['🌱', '🌷', '🐝', '🍯'],
  ],
  L: [
    ['lunes', 'martes', 'miércoles', 'jueves', 'viernes'],
    ['enero', 'febrero', 'marzo', 'abril'],
    ['bebé', 'niño', 'joven', 'abuelo'],
    ['desayuno', 'almuerzo', 'té', 'cena'],
    ['primero', 'segundo', 'tercero', 'cuarto'],
    ['domingo', 'lunes', 'martes', 'miércoles'],
    ['mañana', 'mediodía', 'tarde', 'noche'],
  ],
}

/** Para las adivinanzas de figuras. */
export const ADIVINANZAS = {
  círculo: [
    'Soy redondo y no tengo esquinas.',
    'Ruedo y ruedo, no tengo ni un lado recto.',
    'Tengo la forma de una moneda y del sol que dibujas.',
    'Soy como el borde de un plato: redondo y sin lados rectos.',
  ],
  triángulo: [
    'Tengo 3 lados y 3 esquinas.',
    'Me parezco a una tajada de pizza y al techo de una casa.',
    'Soy la figura con menos lados.',
    'Mis tres esquinas son puntiagudas, como la punta de un cerro.',
  ],
  cuadrado: [
    'Tengo 4 lados y todos son iguales.',
    'Me parezco a la cara de un dado.',
    'Tengo 4 esquinas y mis lados miden lo mismo.',
    'Soy un rectángulo especial: mis 4 lados miden igual.',
  ],
  rectángulo: [
    'Tengo 4 lados: 2 largos y 2 cortos.',
    'Me parezco a una puerta y a un celular.',
    'Tengo 4 esquinas, pero no soy un cuadrado.',
    'Soy como un cuadrado estirado: dos de mis lados son más largos.',
  ],
}

export { pick as pickC, mezclar as mezclarC, rnd as rndC }

// ── Para 2.° a 6.° (dueño, 10-11-2026: «esa mejora y calidad la quiero en toda
// primaria»). Antes cada gráfico traía siempre las mismas 3 o 4 filas (papa,
// choclo y tomate; manzana, pera y durazno; ovejas, llamas y vacas). Aquí cada
// gráfico saca otras del mismo tipo, para que la pregunta siga teniendo sentido
// («bolsas de cebolla», «kilos de mango», «inscritos en danza»).

/** Verduras de la feria: se venden en bolsas o arrobas. */
export const VERDURAS = [
  ['🥔', 'Papa'],
  ['🌽', 'Choclo'],
  ['🍅', 'Tomate'],
  ['🥕', 'Zanahoria'],
  ['🧅', 'Cebolla'],
  ['🥬', 'Lechuga'],
  ['🌶️', 'Locoto'],
  ['🥒', 'Pepino'],
  ['🎃', 'Zapallo'],
  ['🍠', 'Camote'],
  ['🥜', 'Maní'],
  ['🫑', 'Pimentón'],
]

/** Frutas: se venden por kilo. */
export const FRUTAS = [
  ['🍎', 'Manzana'],
  ['🍐', 'Pera'],
  ['🍑', 'Durazno'],
  ['🍇', 'Uva'],
  ['🍊', 'Mandarina'],
  ['🍌', 'Plátano'],
  ['🥭', 'Mango'],
  ['🍓', 'Frutilla'],
  ['🍍', 'Piña'],
  ['🍉', 'Sandía'],
  ['🥑', 'Palta'],
  ['🍋', 'Limón'],
  ['🍒', 'Cereza'],
]

/** Animales de la granja, con su género para «las ovejas» / «los chanchos». */
export const GRANJA = [
  ['🐑', 'Ovejas', true],
  ['🦙', 'Llamas', true],
  ['🐄', 'Vacas', true],
  ['🐔', 'Gallinas', true],
  ['🐖', 'Chanchos', false],
  ['🦆', 'Patos', false],
  ['🐐', 'Cabras', true],
  ['🐴', 'Caballos', false],
  ['🐇', 'Conejos', false],
  ['🐹', 'Cuyes', false],
]

/** Talleres de la escuela. */
export const TALLERES = [
  ['📚', 'Lectura'],
  ['⚽', 'Deporte'],
  ['🎨', 'Arte'],
  ['🎵', 'Música'],
  ['💃', 'Danza'],
  ['♟️', 'Ajedrez'],
  ['🎭', 'Teatro'],
  ['🌱', 'Huerto'],
  ['🍳', 'Cocina'],
  ['🔬', 'Ciencia'],
]

/** Deportes y juegos preferidos. */
export const DEPORTES = [
  ['⚽', 'Fútbol'],
  ['🏐', 'Vóley'],
  ['🏀', 'Básquet'],
  ['♟️', 'Ajedrez'],
  ['🏃', 'Atletismo'],
  ['🏓', 'Ping pong'],
  ['🚴', 'Ciclismo'],
  ['🏊', 'Natación'],
  ['🤸', 'Gimnasia'],
]

/** Cómo llegan a la escuela. */
export const TRANSPORTE = [
  ['🚌', 'Micro'],
  ['🚶', 'A pie'],
  ['🚲', 'Bici'],
  ['🚗', 'Auto'],
  ['🛵', 'Moto'],
  ['🚡', 'Teleférico'],
  ['🚕', 'Trufi'],
]

/** Bebidas preferidas. */
export const BEBIDAS = [
  ['🧃', 'Jugo'],
  ['🥤', 'Refresco'],
  ['🥛', 'Leche'],
  ['💧', 'Agua'],
  ['🍵', 'Mate'],
  ['☕', 'Api'],
  ['🍹', 'Mocochinchi'],
]

/** En qué se van las horas de la semana. */
export const ACTIVIDADES = [
  ['📱', 'Celular'],
  ['📺', 'Tele'],
  ['📖', 'Leer'],
  ['⚽', 'Jugar'],
  ['🧹', 'Ayudar en casa'],
  ['📝', 'Tareas'],
  ['🎵', 'Música'],
]

/** Puestos de comida de la feria (lo que vende cada uno). */
export const PUESTOS_FERIA = [
  ['🥟', 'salteñas'],
  ['🍦', 'helados'],
  ['🥤', 'refrescos'],
  ['🌽', 'choclos'],
  ['🍞', 'panes'],
  ['🍢', 'anticuchos'],
  ['🥪', 'sándwiches de chola'],
  ['🍩', 'buñuelos'],
  ['🍮', 'gelatinas'],
  ['🥐', 'cuñapés'],
]

/** `k` filas al azar de un banco, como «🥔 Papa». Con `minus` el nombre va en minúscula. */
export const etiquetas = (banco, k, { minus = false } = {}) =>
  mezclar(banco)
    .slice(0, k)
    .map(([e, n]) => `${e} ${minus ? n.toLowerCase() : n}`)

/** «🥔 Papa» → «papa»; también con nombres de varias palabras («a pie»). */
export const nombreDe = (etiqueta) => String(etiqueta).split(' ').slice(1).join(' ').toLowerCase()

/** ¿El animal de la granja es femenino? («las ovejas», «los chanchos») */
export const esFem = (etiqueta) =>
  GRANJA.find(([, n]) => nombreDe(etiqueta) === n.toLowerCase())?.[2] ?? true

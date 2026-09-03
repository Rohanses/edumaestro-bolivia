/**
 * DINÁMICAS DE PRIMARIA: el contenido de las hojas de trabajo, sin PDF.
 *
 * POR QUÉ EXISTEN. Las actividades del PDC (`actividadesEvaluativas.js`) son
 * consignas escritas: «Explica con tus palabras…», «Resuelve cinco ejercicios…».
 * Sirven para el cuadernillo del maestro, pero puestas delante de un niño de 2°
 * son una página de letras. Lo que se usa de verdad en el aula boliviana es otra
 * cosa: unir con flechas, encerrar, marcar el intruso, colorear según una clave
 * y ordenar una secuencia. Eso es lo que hay aquí.
 *
 * QUÉ HACE QUE NO SEA UNA PLANTILLA. Los ítems no se rellenan con el título del
 * tema entre comillas: se GENERAN. Si el tema es de multiplicación salen
 * multiplicaciones con su resultado; si es de fracciones, figuras partidas para
 * pintar; si es de sílabas, dibujos que unir con la sílaba con que empiezan. El
 * título del tema decide el ASUNTO (dentro de la familia del área, la misma de
 * `actividadesEvaluativas.js`) y el año decide la magnitud.
 *
 * TODO LLEVA SOLUCIÓN. Cada dinámica trae su `respuesta`, y el PDF la imprime en
 * una hoja final para el maestro. Una hoja de trabajo sin clave se corrige a ojo
 * y, con 30 niños, no se corrige.
 *
 * Funciones puras y deterministas: el mismo tema produce siempre la misma hoja
 * (la semilla sale del título), así el maestro puede reimprimir lo mismo.
 */

import { familiaDeArea, cicloDe } from './actividadesEvaluativas.js'

export const TIPOS = ['unir', 'encerrar', 'marcar', 'colorear', 'ordenar']

// ── Azar determinista ───────────────────────────────────────────────────────
// Sin esto, dos temas del mismo asunto darían la misma hoja y el paquete se
// notaría fotocopiado; con Math.random, reimprimir daría otra hoja distinta.
function semillaDe(texto) {
  let h = 2166136261
  for (const c of String(texto)) h = Math.imul(h ^ c.charCodeAt(0), 16777619)
  return h >>> 0
}

function generador(semilla) {
  let s = semilla || 1
  return () => {
    s |= 0
    s = (s + 0x6d2b79f5) | 0
    let t = Math.imul(s ^ (s >>> 15), 1 | s)
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296
  }
}

const entre = (rnd, min, max) => min + Math.floor(rnd() * (max - min + 1))

function barajar(lista, rnd) {
  const a = [...lista]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(rnd() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}

/** Toma `n` elementos distintos, empezando en un punto que depende del tema. */
function tomar(lista, n, rnd) {
  return barajar(lista, rnd).slice(0, Math.min(n, lista.length))
}

// ── Qué asunto trata el tema ────────────────────────────────────────────────
// El orden importa: «tabla de multiplicar» debe caer en multiplicación antes de
// que /n[uú]mer/ lo lleve a numeración.
const ASUNTOS = {
  matematica: [
    ['fraccion', /fracci|mitad|tercio|cuarto|decimal|porcentaj/i],
    ['multiplicacion', /multiplic|tabla/i],
    ['division', /divis|reparto|repartir/i],
    ['resta', /resta|sustracci/i],
    ['suma', /suma|adici[oó]n|agregar/i],
    ['geometria', /geom|figura|cuerpo geom|[aá]ngulo|per[ií]metro|[aá]rea|tri[aá]ngul|cuadril|pol[ií]gon/i],
    ['medida', /medi[cd]|longitud|masa|peso|capacidad|tiempo|reloj|metro|litro|gramo|moneda|dinero/i],
    ['numeracion', /n[uú]mer|conteo|contar|cantidad|decena|centena|unidad|cifra|ordinal|serie|par e impar/i],
  ],
  comunicacion: [
    ['letras', /vocal|consonante|s[ií]laba|abecedario|alfabeto|letra|lectoescritura|escritura inicial|fonema/i],
    ['palabras', /sustantiv|adjetiv|verbo|art[ií]cul|gram|clase de palabra|g[eé]nero|sin[oó]nim|ant[oó]nim|ortograf|acent/i],
    ['texto', /cuento|lectura|texto|narrativ|poes|f[aá]bula|comprensi|leyenda|historieta|adivinanza|carta/i],
  ],
  naturales: [
    ['cuerpo', /cuerpo|[oó]rgano|sistema|sentido|salud|aliment|higiene|nutrici|hueso|m[uú]sculo/i],
    ['naturaleza', /agua|aire|suelo|clima|reciclaj|residuo|energ|ciclo|contamina|basura|tierra|planeta/i],
    ['seresvivos', /animal|planta|ser vivo|vegetal|h[aá]bitat|semilla|flor|[aá]rbol|insecto|ecosistema/i],
  ],
  sociales: [
    ['historia', /historia|independen|colonia|inca|tiwanaku|revoluci|guerra|efem[eé]rid|fecha c[ií]vic|h[eé]roe/i],
    ['geografia', /geograf|departamento|mapa|regi[oó]n|piso ecol|bolivia|altiplano|valle|llano|frontera/i],
    ['comunidad', /comunidad|familia|escuela|barrio|oficio|trabajo|servicio|autoridad|derecho|deber|convivencia|valor/i],
  ],
}

const POR_DEFECTO = {
  matematica: { primaria_baja: 'numeracion', primaria_alta: 'multiplicacion' },
  comunicacion: { primaria_baja: 'letras', primaria_alta: 'texto' },
  naturales: { primaria_baja: 'seresvivos', primaria_alta: 'naturaleza' },
  sociales: { primaria_baja: 'comunidad', primaria_alta: 'geografia' },
}

/** El asunto concreto que trata el tema, dentro de la familia de su área. */
export function asuntoDeTema(area, titulo, ciclo = 'primaria_baja') {
  const familia = familiaDeArea(area)
  const texto = String(titulo ?? '')
  for (const [clave, patron] of ASUNTOS[familia] ?? []) {
    if (patron.test(texto)) return { familia, asunto: clave }
  }
  return { familia, asunto: POR_DEFECTO[familia]?.[ciclo] ?? familia }
}

// ── Repertorio de dibujos ───────────────────────────────────────────────────
// Se dibujan con vectores en el PDF (no son imágenes): así la hoja pesa poco
// —se manda por WhatsApp con datos móviles— y no depende de ningún archivo.
// Cada figura conoce la palabra que representa, que es lo que permite usarlas
// en sílabas, sonido inicial y clasificación.
export const FIGURAS = {
  sol: { palabra: 'SOL', silaba: 'sol', clase: 'naturaleza' },
  luna: { palabra: 'LUNA', silaba: 'lu', clase: 'naturaleza' },
  nube: { palabra: 'NUBE', silaba: 'nu', clase: 'naturaleza' },
  gota: { palabra: 'GOTA', silaba: 'go', clase: 'naturaleza' },
  arbol: { palabra: 'ÁRBOL', silaba: 'ár', clase: 'planta' },
  flor: { palabra: 'FLOR', silaba: 'flor', clase: 'planta' },
  hoja: { palabra: 'HOJA', silaba: 'ho', clase: 'planta' },
  pez: { palabra: 'PEZ', silaba: 'pez', clase: 'animal' },
  mariposa: { palabra: 'MARIPOSA', silaba: 'ma', clase: 'animal' },
  casa: { palabra: 'CASA', silaba: 'ca', clase: 'objeto' },
  pelota: { palabra: 'PELOTA', silaba: 'pe', clase: 'objeto' },
  llave: { palabra: 'LLAVE', silaba: 'lla', clase: 'objeto' },
  taza: { palabra: 'TAZA', silaba: 'ta', clase: 'objeto' },
  estrella: { palabra: 'ESTRELLA', silaba: 'es', clase: 'naturaleza' },
  corazon: { palabra: 'CORAZÓN', silaba: 'co', clase: 'cuerpo' },
  mano: { palabra: 'MANO', silaba: 'ma', clase: 'cuerpo' },
  montana: { palabra: 'MONTAÑA', silaba: 'mon', clase: 'naturaleza' },
}

// ── Bancos de contenido ─────────────────────────────────────────────────────
// Listas cortas y bolivianas. No pretenden cubrir el currículo: son el material
// concreto con el que se arma la dinámica del asunto que toque.
const BANCO = {
  oficios: [
    ['panadero', 'el pan'],
    ['albañil', 'las casas'],
    ['costurera', 'la ropa'],
    ['agricultor', 'los alimentos'],
    ['carpintero', 'los muebles'],
    ['alfarero', 'las vasijas'],
  ],
  lugares: [
    ['la escuela', 'aprendemos'],
    ['el hospital', 'nos curan'],
    ['el mercado', 'compramos'],
    ['la biblioteca', 'leemos'],
    ['la cancha', 'jugamos'],
  ],
  departamentos: [
    ['La Paz', 'Nuestra Señora de La Paz'],
    ['Cochabamba', 'Cochabamba'],
    ['Santa Cruz', 'Santa Cruz de la Sierra'],
    ['Oruro', 'Oruro'],
    ['Potosí', 'Potosí'],
    ['Tarija', 'Tarija'],
    ['Chuquisaca', 'Sucre'],
    ['Beni', 'Trinidad'],
    ['Pando', 'Cobija'],
  ],
  cuerpo: [
    ['los ojos', 'ver'],
    ['los oídos', 'escuchar'],
    ['la nariz', 'oler'],
    ['la lengua', 'saborear'],
    ['la piel', 'tocar'],
    ['los pulmones', 'respirar'],
    ['el corazón', 'bombear la sangre'],
    ['el estómago', 'digerir los alimentos'],
  ],
  instrumentos: [
    ['la quena', 'se sopla'],
    ['el charango', 'se rasguea'],
    ['el bombo', 'se golpea'],
    ['la matraca', 'se agita'],
  ],
  deportes: [
    ['el fútbol', 'la pelota y el arco'],
    ['el básquet', 'el aro'],
    ['el vóleibol', 'la red'],
    ['la natación', 'el agua'],
  ],
  herramientas: [
    ['el martillo', 'clavar'],
    ['la tijera', 'cortar'],
    ['la regla', 'medir'],
    ['la escoba', 'barrer'],
    ['la aguja', 'coser'],
  ],
}

// ── Generadores por asunto ──────────────────────────────────────────────────
// Cada uno devuelve UNA dinámica ya armada. Si un asunto no define un tipo, cae
// al genérico de más abajo: mejor una dinámica honesta y jugable que una
// inventada que no se entiende.

const SIGNOS = { suma: '+', resta: '−', multiplicacion: '×', division: '÷' }

/**
 * Operaciones con su resultado. `usadas` se comparte entre las cinco dinámicas
 * del tema: sin eso la misma multiplicación salía en cuatro ejercicios de la
 * misma hoja, y la hoja se notaba generada.
 */
function operaciones(asunto, grande, rnd, n, usadas = new Set()) {
  const filas = []
  let intentos = 0
  while (filas.length < n && intentos++ < 400) {
    let a, b, r
    if (asunto === 'multiplicacion') {
      a = grande ? entre(rnd, 11, 25) : entre(rnd, 2, 9)
      b = entre(rnd, 2, 9)
      r = a * b
    } else if (asunto === 'division') {
      b = entre(rnd, 2, 9)
      r = grande ? entre(rnd, 4, 20) : entre(rnd, 2, 9)
      a = b * r
    } else if (asunto === 'resta') {
      a = grande ? entre(rnd, 40, 99) : entre(rnd, 6, 20)
      b = entre(rnd, 2, Math.max(2, Math.floor(a / 2)))
      r = a - b
    } else {
      a = grande ? entre(rnd, 20, 99) : entre(rnd, 2, 12)
      b = grande ? entre(rnd, 20, 99) : entre(rnd, 2, 12)
      r = a + b
    }
    const texto = `${a} ${SIGNOS[asunto] ?? '+'} ${b}`
    if (usadas.has(texto)) continue
    usadas.add(texto)
    filas.push({ texto, resultado: r })
  }
  return filas
}

/**
 * Los números grandes no salen sólo del año: un tema que dice «de dos cifras»
 * los pide aunque sea 3° de primaria, y al revés, «hasta el 20» los limita.
 */
function magnitudDe(titulo, ciclo) {
  const t = String(titulo ?? '')
  if (/(dos|tres|varias)\s+(cifras|d[ií]gitos)/i.test(t)) return true
  if (/hasta el \d{1,2}\b|una cifra|un d[ií]gito/i.test(t)) return false
  return ciclo === 'primaria_alta'
}

function dinamicasDeOperacion(asunto, ctx) {
  const { rnd, ciclo, titulo, nombreAsunto } = ctx
  const grande = magnitudDe(titulo, ciclo)
  const usadas = new Set()
  const lote = (n) => operaciones(asunto, grande, rnd, n, usadas)

  const ops = lote(5)
  const buenas = lote(4)
  const malas = lote(4)
  const paraColorear = lote(9)
  const paraOrdenar = lote(5)
  const paraMarcar = lote(16)

  // Una fila de «marca el intruso» es una operación mal resuelta entre tres
  // bien resueltas; el error nunca es de 1 en las tablas, que se pasa por alto.
  const filas = []
  for (let f = 0; f < 4 && paraMarcar.length >= (f + 1) * 4; f++) {
    const cuatro = paraMarcar.slice(f * 4, f * 4 + 4)
    const idx = entre(rnd, 0, 3)
    filas.push({
      items: cuatro.map((o, i) => ({
        texto: `${o.texto} = ${i === idx ? o.resultado + (1 + (i % 2)) : o.resultado}`,
        intruso: i === idx,
      })),
    })
  }

  return {
    unir: {
      tipo: 'unir',
      consigna: `Une cada ${nombreAsunto} con su resultado.`,
      pares: ops.map((o) => ({ izq: { texto: o.texto }, der: { texto: String(o.resultado) } })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo las operaciones que están BIEN resueltas.',
      items: barajar(
        [
          ...buenas.map((o) => ({ texto: `${o.texto} = ${o.resultado}`, ok: true })),
          ...malas.map((o, i) => ({
            texto: `${o.texto} = ${o.resultado + 1 + (i % 3)}`,
            ok: false,
          })),
        ],
        rnd,
      ),
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Resuelve y ordena los resultados de menor a mayor: escribe 1, 2, 3, 4 y 5.',
      elementos: sinEmpates(paraOrdenar).map((o) => ({ texto: o.texto, valor: o.resultado })),
    },
    colorear: {
      tipo: 'colorear',
      consigna: 'Resuelve cada operación y colorea según el resultado.',
      clave: [
        { color: 'azul', regla: 'si el resultado es PAR' },
        { color: 'rojo', regla: 'si el resultado es IMPAR' },
      ],
      celdas: paraColorear.map((o) => ({
        texto: o.texto,
        color: o.resultado % 2 === 0 ? 'azul' : 'rojo',
      })),
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X la operación mal resuelta.',
      filas,
    },
  }
}

/** Dos resultados iguales dejarían el «ordena» sin un orden único. */
function sinEmpates(lista) {
  const vistos = new Set()
  return lista.filter((o) => {
    if (vistos.has(o.resultado)) return false
    vistos.add(o.resultado)
    return true
  })
}

function dinamicasDeNumeracion(ctx) {
  const { rnd, ciclo } = ctx
  const tope = ciclo === 'primaria_alta' ? 999 : 20
  const nums = []
  while (nums.length < 5) {
    const n = entre(rnd, ciclo === 'primaria_alta' ? 100 : 1, tope)
    if (!nums.includes(n)) nums.push(n)
  }
  const puntos = tomar([3, 4, 5, 6, 7, 8, 9], 5, rnd)
  const inicio = entre(rnd, 2, 9)
  const paso = ciclo === 'primaria_alta' ? entre(rnd, 3, 9) : entre(rnd, 1, 3)
  const serie = [0, 1, 2, 3, 4].map((i) => inicio + i * paso)

  return {
    unir:
      ciclo === 'primaria_alta'
        ? {
            tipo: 'unir',
            consigna: 'Une cada número con la forma en que se escribe.',
            pares: nums.map((n) => ({
              izq: { texto: String(n) },
              der: { texto: enLetras(n) },
            })),
          }
        : {
            tipo: 'unir',
            consigna: 'Cuenta los puntos y une cada grupo con su número.',
            pares: puntos.map((p) => ({
              izq: { figura: 'puntos', cantidad: p },
              der: { texto: String(p) },
            })),
          },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo todos los números PARES.',
      items: tomar(
        Array.from({ length: tope }, (_, i) => i + 1),
        10,
        rnd,
      ).map((n) => ({ texto: String(n), ok: n % 2 === 0 })),
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena los números de menor a mayor: escribe 1, 2, 3, 4 y 5.',
      elementos: nums.map((n) => ({ texto: String(n), valor: n })),
    },
    colorear: {
      tipo: 'colorear',
      consigna: 'Colorea los números según la clave.',
      clave: [
        { color: 'verde', regla: `si es MAYOR que ${Math.floor(tope / 2)}` },
        { color: 'amarillo', regla: `si es MENOR que ${Math.floor(tope / 2)}` },
      ],
      celdas: tomar(
        Array.from({ length: tope }, (_, i) => i + 1),
        9,
        rnd,
      ).map((n) => ({
        texto: String(n),
        color: n > Math.floor(tope / 2) ? 'verde' : 'amarillo',
      })),
    },
    marcar: {
      tipo: 'marcar',
      consigna: `En cada fila hay una serie que va de ${paso} en ${paso}. Marca con una X el número que NO corresponde.`,
      filas: [0, 1, 2, 3].map((f) => {
        const base = serie.map((n) => n + f * paso * 5)
        const idx = entre(rnd, 1, 3)
        return {
          items: base.slice(0, 4).map((n, i) => ({
            texto: String(i === idx ? n + 1 : n),
            intruso: i === idx,
          })),
        }
      }),
    },
  }
}

const UNIDADES = [
  'cero', 'uno', 'dos', 'tres', 'cuatro', 'cinco', 'seis', 'siete', 'ocho', 'nueve', 'diez',
  'once', 'doce', 'trece', 'catorce', 'quince', 'dieciséis', 'diecisiete', 'dieciocho', 'diecinueve',
]
const DECENAS = ['', '', 'veinte', 'treinta', 'cuarenta', 'cincuenta', 'sesenta', 'setenta', 'ochenta', 'noventa']

/** Sólo hasta 999: es lo que se escribe con letras en Primaria. */
export function enLetras(n) {
  if (n < 20) return UNIDADES[n]
  if (n < 100) {
    const d = Math.floor(n / 10)
    const u = n % 10
    if (n < 30) return u === 0 ? 'veinte' : `veinti${UNIDADES[u]}`
    return u === 0 ? DECENAS[d] : `${DECENAS[d]} y ${UNIDADES[u]}`
  }
  const c = Math.floor(n / 100)
  const resto = n % 100
  const cientos =
    c === 1 ? (resto === 0 ? 'cien' : 'ciento') : c === 5 ? 'quinientos' : `${UNIDADES[c]}cientos`
  return resto === 0 ? cientos : `${cientos} ${enLetras(resto)}`
}

function dinamicasDeFraccion(ctx) {
  const { rnd } = ctx
  const fracciones = tomar(
    [
      [1, 2],
      [1, 3],
      [1, 4],
      [2, 3],
      [3, 4],
      [2, 5],
      [3, 5],
      [5, 6],
    ],
    5,
    rnd,
  )
  return {
    unir: {
      tipo: 'unir',
      consigna: 'Une cada figura con la fracción que representa la parte pintada.',
      pares: fracciones.map(([a, b], i) => ({
        izq: { figura: 'fraccion', partes: b, pintar: a, forma: i % 2 ? 'circulo' : 'barra' },
        der: { texto: `${a}/${b}` },
      })),
    },
    colorear: {
      tipo: 'colorear',
      modo: 'fraccion',
      consigna: 'Colorea en cada figura la parte que indica la fracción.',
      figuras: fracciones.slice(0, 4).map(([a, b], i) => ({
        partes: b,
        pintar: a,
        forma: i % 2 ? 'circulo' : 'barra',
        etiqueta: `${a}/${b}`,
      })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo las fracciones MENORES que la unidad (menores que 1).',
      items: barajar(
        [
          ...fracciones.slice(0, 5).map(([a, b]) => ({ texto: `${a}/${b}`, ok: true })),
          ...tomar(
            [
              [5, 4],
              [7, 3],
              [9, 5],
              [8, 8],
              [6, 2],
            ],
            4,
            rnd,
          ).map(([a, b]) => ({ texto: `${a}/${b}`, ok: false })),
        ],
        rnd,
      ),
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena las fracciones de MENOR a MAYOR: escribe 1, 2, 3 y 4.',
      elementos: tomar(
        [
          [1, 8],
          [1, 4],
          [1, 3],
          [1, 2],
        ],
        4,
        rnd,
      ).map(([a, b]) => ({ texto: `${a}/${b}`, valor: a / b })),
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X la fracción que NO es equivalente a las demás.',
      filas: [
        [
          ['1/2', true],
          ['2/4', false],
          ['3/6', false],
          ['4/8', false],
        ],
        [
          ['1/3', false],
          ['2/6', false],
          ['3/9', false],
          ['3/4', true],
        ],
        [
          ['1/4', false],
          ['2/8', false],
          ['5/6', true],
          ['3/12', false],
        ],
        [
          ['2/3', false],
          ['4/6', false],
          ['1/5', true],
          ['6/9', false],
        ],
      ].map((fila) => ({ items: fila.map(([texto, intruso]) => ({ texto, intruso })) })),
    },
  }
}

function dinamicasDeGeometria(ctx) {
  const { rnd } = ctx
  const figuras = [
    ['triangulo', 'triángulo', 3],
    ['cuadrado', 'cuadrado', 4],
    ['rectangulo', 'rectángulo', 4],
    ['circulo', 'círculo', 0],
    ['rombo', 'rombo', 4],
    ['pentagono', 'pentágono', 5],
  ]
  const elegidas = tomar(figuras, 5, rnd)
  return {
    unir: {
      tipo: 'unir',
      consigna: 'Une cada figura con su nombre.',
      pares: elegidas.map(([clave, nombre]) => ({
        izq: { figura: clave },
        der: { texto: nombre },
      })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo todas las figuras que tienen 4 lados.',
      items: barajar(
        figuras.map(([clave, nombre, lados]) => ({ figura: clave, texto: nombre, ok: lados === 4 })),
        rnd,
      ),
    },
    colorear: {
      tipo: 'colorear',
      consigna: 'Colorea las figuras según su número de lados.',
      clave: [
        { color: 'rojo', regla: 'si tiene 3 lados' },
        { color: 'azul', regla: 'si tiene 4 lados' },
        { color: 'verde', regla: 'si no tiene lados rectos' },
      ],
      celdas: barajar(
        [...figuras, ...figuras.slice(0, 3)].map(([clave, nombre, lados]) => ({
          figura: clave,
          texto: nombre,
          color: lados === 3 ? 'rojo' : lados === 4 ? 'azul' : 'verde',
        })),
        rnd,
      ).slice(0, 9),
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena las figuras según su número de lados, de menos a más: 1, 2, 3 y 4.',
      elementos: tomar(
        [
          ['triangulo', 'triángulo', 3],
          ['cuadrado', 'cuadrado', 4],
          ['pentagono', 'pentágono', 5],
          ['hexagono', 'hexágono', 6],
        ],
        4,
        rnd,
      ).map(([clave, nombre, lados]) => ({ figura: clave, texto: nombre, valor: lados })),
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X la figura que no corresponde al grupo.',
      filas: [
        { items: [{ figura: 'triangulo', texto: 'triángulo' }, { figura: 'cuadrado', texto: 'cuadrado' }, { figura: 'rombo', texto: 'rombo' }, { figura: 'circulo', texto: 'círculo', intruso: true }] },
        { items: [{ figura: 'circulo', texto: 'círculo', intruso: true }, { figura: 'cuadrado', texto: 'cuadrado' }, { figura: 'rectangulo', texto: 'rectángulo' }, { figura: 'rombo', texto: 'rombo' }] },
        { items: [{ figura: 'cuadrado', texto: 'cuadrado' }, { figura: 'rectangulo', texto: 'rectángulo' }, { figura: 'triangulo', texto: 'triángulo', intruso: true }, { figura: 'rombo', texto: 'rombo' }] },
        { items: [{ figura: 'pentagono', texto: 'pentágono' }, { figura: 'hexagono', texto: 'hexágono' }, { figura: 'circulo', texto: 'círculo', intruso: true }, { figura: 'triangulo', texto: 'triángulo' }] },
      ],
    },
  }
}

function dinamicasDeMedida(ctx) {
  const { rnd } = ctx
  const pares = [
    ['el largo de la mesa', 'metros'],
    ['la leche del desayuno', 'litros'],
    ['un saco de papa', 'kilogramos'],
    ['el recreo', 'minutos'],
    ['la distancia a la ciudad', 'kilómetros'],
    ['una cuchara de sal', 'gramos'],
  ]
  const elegidos = tomar(pares, 5, rnd)
  return {
    unir: {
      tipo: 'unir',
      consigna: 'Une cada cosa con la unidad que se usa para medirla.',
      pares: elegidos.map(([a, b]) => ({ izq: { texto: a }, der: { texto: b } })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo todo lo que se mide en unidades de LONGITUD.',
      items: barajar(
        [
          { texto: 'metro', ok: true },
          { texto: 'centímetro', ok: true },
          { texto: 'kilómetro', ok: true },
          { texto: 'litro', ok: false },
          { texto: 'kilogramo', ok: false },
          { texto: 'hora', ok: false },
          { texto: 'milímetro', ok: true },
          { texto: 'gramo', ok: false },
        ],
        rnd,
      ),
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena de la medida MÁS PEQUEÑA a la más grande: 1, 2, 3 y 4.',
      elementos: [
        { texto: 'milímetro', valor: 1 },
        { texto: 'centímetro', valor: 10 },
        { texto: 'metro', valor: 1000 },
        { texto: 'kilómetro', valor: 1000000 },
      ],
    },
    colorear: {
      tipo: 'colorear',
      consigna: 'Colorea cada unidad según lo que mide.',
      clave: [
        { color: 'rojo', regla: 'si mide LONGITUD' },
        { color: 'azul', regla: 'si mide CAPACIDAD' },
        { color: 'verde', regla: 'si mide MASA' },
      ],
      celdas: [
        { texto: 'metro', color: 'rojo' },
        { texto: 'litro', color: 'azul' },
        { texto: 'gramo', color: 'verde' },
        { texto: 'centímetro', color: 'rojo' },
        { texto: 'mililitro', color: 'azul' },
        { texto: 'kilogramo', color: 'verde' },
        { texto: 'kilómetro', color: 'rojo' },
        { texto: 'arroba', color: 'verde' },
        { texto: 'botella', color: 'azul' },
      ],
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X la unidad que no pertenece al grupo.',
      filas: [
        { items: [{ texto: 'metro' }, { texto: 'centímetro' }, { texto: 'litro', intruso: true }, { texto: 'kilómetro' }] },
        { items: [{ texto: 'gramo' }, { texto: 'hora', intruso: true }, { texto: 'kilogramo' }, { texto: 'libra' }] },
        { items: [{ texto: 'litro' }, { texto: 'mililitro' }, { texto: 'metro', intruso: true }, { texto: 'botella' }] },
        { items: [{ texto: 'hora' }, { texto: 'minuto' }, { texto: 'segundo' }, { texto: 'gramo', intruso: true }] },
      ],
    },
  }
}

function dinamicasDeLetras(ctx) {
  const { rnd } = ctx
  const dibujos = tomar(
    ['luna', 'casa', 'mano', 'taza', 'nube', 'gota', 'pelota', 'corazon', 'montana', 'hoja'],
    5,
    rnd,
  )
  return {
    unir: {
      tipo: 'unir',
      consigna: 'Une cada dibujo con la sílaba con la que empieza su nombre.',
      pares: dibujos.map((d) => ({
        izq: { figura: d },
        der: { texto: FIGURAS[d].silaba.toUpperCase() },
      })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo todas las palabras que empiezan con la letra M.',
      items: barajar(
        [
          { texto: 'MANO', ok: true },
          { texto: 'MESA', ok: true },
          { texto: 'MAMÁ', ok: true },
          { texto: 'MONTAÑA', ok: true },
          { texto: 'CASA', ok: false },
          { texto: 'SOL', ok: false },
          { texto: 'PATO', ok: false },
          { texto: 'LUNA', ok: false },
        ],
        rnd,
      ),
    },
    colorear: {
      tipo: 'colorear',
      consigna: 'Colorea las letras según la clave.',
      clave: [
        { color: 'rojo', regla: 'si es VOCAL' },
        { color: 'azul', regla: 'si es CONSONANTE' },
      ],
      celdas: barajar(
        ['A', 'M', 'E', 'S', 'I', 'P', 'O', 'L', 'U'].map((l) => ({
          texto: l,
          color: 'AEIOU'.includes(l) ? 'rojo' : 'azul',
        })),
        rnd,
      ),
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena las sílabas para formar la palabra: escribe 1, 2, 3 y 4.',
      elementos: [
        { texto: 'MA', valor: 1 },
        { texto: 'RI', valor: 2 },
        { texto: 'PO', valor: 3 },
        { texto: 'SA', valor: 4 },
      ],
      pista: 'La palabra es MARIPOSA.',
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X la palabra que NO empieza con el mismo sonido.',
      filas: [
        { items: [{ texto: 'MESA' }, { texto: 'MANO' }, { texto: 'SOL', intruso: true }, { texto: 'MAÍZ' }] },
        { items: [{ texto: 'PAPA' }, { texto: 'LUNA', intruso: true }, { texto: 'PATO' }, { texto: 'PELOTA' }] },
        { items: [{ texto: 'CASA' }, { texto: 'CAMA' }, { texto: 'COCA' }, { texto: 'TAZA', intruso: true }] },
        { items: [{ texto: 'SILLA' }, { texto: 'FLOR', intruso: true }, { texto: 'SOL' }, { texto: 'SAPO' }] },
      ],
    },
  }
}

function dinamicasDePalabras(ctx) {
  const { rnd } = ctx
  const pares = tomar(
    [
      ['alegre', 'triste'],
      ['grande', 'pequeño'],
      ['alto', 'bajo'],
      ['frío', 'caliente'],
      ['limpio', 'sucio'],
      ['lleno', 'vacío'],
    ],
    5,
    rnd,
  )
  return {
    unir: {
      tipo: 'unir',
      consigna: 'Une cada palabra con su antónimo (lo contrario).',
      pares: pares.map(([a, b]) => ({ izq: { texto: a }, der: { texto: b } })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo todos los SUSTANTIVOS (nombres de personas, animales o cosas).',
      items: barajar(
        [
          { texto: 'llama', ok: true },
          { texto: 'escuela', ok: true },
          { texto: 'correr', ok: false },
          { texto: 'bonito', ok: false },
          { texto: 'cuaderno', ok: true },
          { texto: 'saltar', ok: false },
          { texto: 'maestra', ok: true },
          { texto: 'alegre', ok: false },
        ],
        rnd,
      ),
    },
    colorear: {
      tipo: 'colorear',
      consigna: 'Colorea cada palabra según su clase.',
      clave: [
        { color: 'azul', regla: 'si es SUSTANTIVO' },
        { color: 'rojo', regla: 'si es VERBO' },
        { color: 'verde', regla: 'si es ADJETIVO' },
      ],
      celdas: [
        { texto: 'papa', color: 'azul' },
        { texto: 'cocinar', color: 'rojo' },
        { texto: 'sabrosa', color: 'verde' },
        { texto: 'río', color: 'azul' },
        { texto: 'correr', color: 'rojo' },
        { texto: 'ancho', color: 'verde' },
        { texto: 'niña', color: 'azul' },
        { texto: 'estudiar', color: 'rojo' },
        { texto: 'valiente', color: 'verde' },
      ],
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena las palabras para formar una oración: escribe 1, 2, 3, 4 y 5.',
      elementos: [
        { texto: 'Mi', valor: 1 },
        { texto: 'abuela', valor: 2 },
        { texto: 'teje', valor: 3 },
        { texto: 'una', valor: 4 },
        { texto: 'chompa', valor: 5 },
      ],
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X la palabra que no es de la misma clase.',
      filas: [
        { items: [{ texto: 'perro' }, { texto: 'gato' }, { texto: 'saltar', intruso: true }, { texto: 'llama' }] },
        { items: [{ texto: 'correr' }, { texto: 'mesa', intruso: true }, { texto: 'comer' }, { texto: 'dormir' }] },
        { items: [{ texto: 'rojo' }, { texto: 'grande' }, { texto: 'suave' }, { texto: 'escuela', intruso: true }] },
        { items: [{ texto: 'papá' }, { texto: 'mamá' }, { texto: 'hermano' }, { texto: 'bonito', intruso: true }] },
      ],
    },
  }
}

function dinamicasDeTexto(ctx) {
  const { rnd } = ctx
  const pares = tomar(
    [
      ['el cuento', 'narra una historia'],
      ['la poesía', 'está escrita en versos'],
      ['la adivinanza', 'plantea un enigma'],
      ['la receta', 'indica cómo preparar algo'],
      ['la carta', 'se escribe a alguien'],
      ['la noticia', 'informa un hecho real'],
    ],
    5,
    rnd,
  )
  return {
    unir: {
      tipo: 'unir',
      consigna: 'Une cada tipo de texto con lo que hace.',
      pares: pares.map(([a, b]) => ({ izq: { texto: a }, der: { texto: b } })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo las partes que tiene TODO cuento.',
      items: barajar(
        [
          { texto: 'inicio', ok: true },
          { texto: 'nudo', ok: true },
          { texto: 'desenlace', ok: true },
          { texto: 'personajes', ok: true },
          { texto: 'ingredientes', ok: false },
          { texto: 'precio', ok: false },
          { texto: 'resultado', ok: false },
          { texto: 'operación', ok: false },
        ],
        rnd,
      ),
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena las partes del cuento: escribe 1, 2, 3 y 4.',
      elementos: [
        { texto: 'Había una vez…', valor: 1 },
        { texto: 'Aparece el problema', valor: 2 },
        { texto: 'Los personajes lo resuelven', valor: 3 },
        { texto: 'Y colorín colorado…', valor: 4 },
      ],
    },
    colorear: {
      tipo: 'colorear',
      consigna: 'Colorea cada palabra según a qué parte del cuento pertenece.',
      clave: [
        { color: 'verde', regla: 'si es del INICIO' },
        { color: 'amarillo', regla: 'si es del NUDO' },
        { color: 'rojo', regla: 'si es del DESENLACE' },
      ],
      celdas: [
        { texto: 'Había una vez', color: 'verde' },
        { texto: 'de pronto', color: 'amarillo' },
        { texto: 'finalmente', color: 'rojo' },
        { texto: 'vivía en', color: 'verde' },
        { texto: 'el problema', color: 'amarillo' },
        { texto: 'por fin', color: 'rojo' },
        { texto: 'hace mucho', color: 'verde' },
        { texto: 'entonces', color: 'amarillo' },
        { texto: 'colorín colorado', color: 'rojo' },
      ],
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X lo que NO corresponde.',
      filas: [
        { items: [{ texto: 'cuento' }, { texto: 'fábula' }, { texto: 'leyenda' }, { texto: 'receta', intruso: true }] },
        { items: [{ texto: 'inicio' }, { texto: 'nudo' }, { texto: 'sumando', intruso: true }, { texto: 'desenlace' }] },
        { items: [{ texto: 'personaje' }, { texto: 'lugar' }, { texto: 'tiempo' }, { texto: 'litro', intruso: true }] },
        { items: [{ texto: 'leer' }, { texto: 'escribir' }, { texto: 'escuchar' }, { texto: 'medir', intruso: true }] },
      ],
    },
  }
}

/**
 * Los asuntos «de lista»: los que se arman con pares del banco. Naturales,
 * Sociales, Artes, Educación Física y Técnica funcionan igual, sólo cambia la
 * lista, y con esto no se repiten cinco veces las mismas veinte líneas.
 */
function dinamicasDeLista(ctx, cfg) {
  const { rnd } = ctx
  const pares = tomar(cfg.pares, 5, rnd)
  return {
    unir: {
      tipo: 'unir',
      consigna: cfg.consignaUnir,
      pares: pares.map(([a, b]) => ({ izq: { texto: a }, der: { texto: b } })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: cfg.consignaEncerrar,
      items: barajar(cfg.encerrar, rnd),
    },
    colorear: {
      tipo: 'colorear',
      consigna: cfg.consignaColorear,
      clave: cfg.clave,
      celdas: cfg.celdas,
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: cfg.consignaOrdenar,
      elementos: cfg.ordenar,
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X el que no corresponde al grupo.',
      filas: cfg.marcar.map((fila) => ({
        items: fila.map(([texto, intruso]) => ({ texto, intruso: Boolean(intruso) })),
      })),
    },
  }
}

const LISTAS = {
  seresvivos: {
    pares: [
      ['la llama', 'pasto'],
      ['el cóndor', 'carne'],
      ['la abeja', 'néctar'],
      ['la vaca', 'alfalfa'],
      ['el pez', 'algas'],
      ['la hormiga', 'hojas'],
    ],
    consignaUnir: 'Une cada animal con lo que come.',
    consignaEncerrar: 'Encierra en un círculo todos los SERES VIVOS.',
    encerrar: [
      { texto: 'llama', ok: true },
      { texto: 'piedra', ok: false },
      { texto: 'árbol', ok: true },
      { texto: 'silla', ok: false },
      { texto: 'cóndor', ok: true },
      { texto: 'agua', ok: false },
      { texto: 'quinua', ok: true },
      { texto: 'cuaderno', ok: false },
    ],
    consignaColorear: 'Colorea según sea animal o planta.',
    clave: [
      { color: 'rojo', regla: 'si es ANIMAL' },
      { color: 'verde', regla: 'si es PLANTA' },
    ],
    celdas: [
      { texto: 'llama', color: 'rojo' },
      { texto: 'papa', color: 'verde' },
      { texto: 'cóndor', color: 'rojo' },
      { texto: 'quinua', color: 'verde' },
      { texto: 'vicuña', color: 'rojo' },
      { texto: 'maíz', color: 'verde' },
      { texto: 'pez', color: 'rojo' },
      { texto: 'eucalipto', color: 'verde' },
      { texto: 'oveja', color: 'rojo' },
    ],
    consignaOrdenar: 'Ordena cómo crece una planta: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'la semilla', valor: 1 },
      { texto: 'el brote', valor: 2 },
      { texto: 'la planta con hojas', valor: 3 },
      { texto: 'la planta con frutos', valor: 4 },
    ],
    marcar: [
      [['llama'], ['oveja'], ['piedra', true], ['vaca']],
      [['papa'], ['quinua'], ['maíz'], ['perro', true]],
      [['raíz'], ['tallo'], ['hoja'], ['pluma', true]],
      [['pez'], ['rana'], ['silla', true], ['pato']],
    ],
  },
  cuerpo: {
    pares: BANCO.cuerpo,
    consignaUnir: 'Une cada parte del cuerpo con lo que nos permite hacer.',
    consignaEncerrar: 'Encierra en un círculo todo lo que cuida tu salud.',
    encerrar: [
      { texto: 'lavarse las manos', ok: true },
      { texto: 'comer frutas', ok: true },
      { texto: 'dormir bien', ok: true },
      { texto: 'hacer deporte', ok: true },
      { texto: 'comer solo dulces', ok: false },
      { texto: 'no bañarse', ok: false },
      { texto: 'tomar agua', ok: true },
      { texto: 'ver pantalla todo el día', ok: false },
    ],
    consignaColorear: 'Colorea cada palabra según el sentido al que pertenece.',
    clave: [
      { color: 'azul', regla: 'si es de la VISTA' },
      { color: 'rojo', regla: 'si es del OÍDO' },
      { color: 'verde', regla: 'si es del GUSTO' },
    ],
    celdas: [
      { texto: 'ojos', color: 'azul' },
      { texto: 'oídos', color: 'rojo' },
      { texto: 'lengua', color: 'verde' },
      { texto: 'colores', color: 'azul' },
      { texto: 'música', color: 'rojo' },
      { texto: 'dulce', color: 'verde' },
      { texto: 'luz', color: 'azul' },
      { texto: 'ruido', color: 'rojo' },
      { texto: 'salado', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena el camino de los alimentos: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'la boca', valor: 1 },
      { texto: 'el esófago', valor: 2 },
      { texto: 'el estómago', valor: 3 },
      { texto: 'el intestino', valor: 4 },
    ],
    marcar: [
      [['ojos'], ['nariz'], ['oídos'], ['mesa', true]],
      [['frutas'], ['verduras'], ['gaseosa', true], ['agua']],
      [['brazo'], ['pierna'], ['mano'], ['zapato', true]],
      [['corazón'], ['pulmones'], ['estómago'], ['cuaderno', true]],
    ],
  },
  naturaleza: {
    pares: [
      ['el agua', 'la usamos para beber'],
      ['el aire', 'lo respiramos'],
      ['el suelo', 'da alimentos'],
      ['el sol', 'da luz y calor'],
      ['el árbol', 'da sombra y oxígeno'],
      ['la lluvia', 'riega los sembradíos'],
    ],
    consignaUnir: 'Une cada elemento de la naturaleza con lo que nos da.',
    consignaEncerrar: 'Encierra en un círculo todo lo que CUIDA el medio ambiente.',
    encerrar: [
      { texto: 'reciclar', ok: true },
      { texto: 'plantar árboles', ok: true },
      { texto: 'cerrar el grifo', ok: true },
      { texto: 'quemar basura', ok: false },
      { texto: 'botar plástico al río', ok: false },
      { texto: 'separar la basura', ok: true },
      { texto: 'talar árboles', ok: false },
      { texto: 'apagar la luz', ok: true },
    ],
    consignaColorear: 'Colorea cada residuo según el contenedor donde va.',
    clave: [
      { color: 'azul', regla: 'si es PAPEL' },
      { color: 'amarillo', regla: 'si es PLÁSTICO' },
      { color: 'verde', regla: 'si es ORGÁNICO' },
    ],
    celdas: [
      { texto: 'cuaderno viejo', color: 'azul' },
      { texto: 'botella', color: 'amarillo' },
      { texto: 'cáscara de papa', color: 'verde' },
      { texto: 'periódico', color: 'azul' },
      { texto: 'bolsa', color: 'amarillo' },
      { texto: 'restos de comida', color: 'verde' },
      { texto: 'caja de cartón', color: 'azul' },
      { texto: 'envase', color: 'amarillo' },
      { texto: 'hojas secas', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena el ciclo del agua: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'el sol calienta el agua', valor: 1 },
      { texto: 'el agua se evapora', valor: 2 },
      { texto: 'se forman las nubes', valor: 3 },
      { texto: 'llueve', valor: 4 },
    ],
    marcar: [
      [['río'], ['lago'], ['mar'], ['silla', true]],
      [['reciclar'], ['plantar'], ['quemar', true], ['cuidar']],
      [['sol'], ['viento'], ['agua'], ['plástico', true]],
      [['papel'], ['cartón'], ['periódico'], ['botella', true]],
    ],
  },
  comunidad: {
    pares: BANCO.oficios,
    consignaUnir: 'Une cada oficio con lo que produce.',
    consignaEncerrar: 'Encierra en un círculo todo lo que hace una buena convivencia.',
    encerrar: [
      { texto: 'saludar', ok: true },
      { texto: 'compartir', ok: true },
      { texto: 'pelear', ok: false },
      { texto: 'escuchar', ok: true },
      { texto: 'burlarse', ok: false },
      { texto: 'ayudar', ok: true },
      { texto: 'gritar', ok: false },
      { texto: 'respetar el turno', ok: true },
    ],
    consignaColorear: 'Colorea según sea un DERECHO o un DEBER.',
    clave: [
      { color: 'verde', regla: 'si es un DERECHO' },
      { color: 'azul', regla: 'si es un DEBER' },
    ],
    celdas: [
      { texto: 'estudiar', color: 'verde' },
      { texto: 'cuidar mi escuela', color: 'azul' },
      { texto: 'jugar', color: 'verde' },
      { texto: 'respetar a los demás', color: 'azul' },
      { texto: 'ser atendido si me enfermo', color: 'verde' },
      { texto: 'hacer mis tareas', color: 'azul' },
      { texto: 'tener un nombre', color: 'verde' },
      { texto: 'cumplir los acuerdos', color: 'azul' },
      { texto: 'ser escuchado', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena de lo más cercano a lo más amplio: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'mi familia', valor: 1 },
      { texto: 'mi escuela', valor: 2 },
      { texto: 'mi comunidad', valor: 3 },
      { texto: 'mi país', valor: 4 },
    ],
    marcar: [
      [['papá'], ['mamá'], ['hermana'], ['director', true]],
      [['panadero'], ['albañil'], ['carpintero'], ['cuaderno', true]],
      [['escuela'], ['hospital'], ['mercado'], ['nube', true]],
      [['respetar'], ['compartir'], ['ayudar'], ['pelear', true]],
    ],
  },
  geografia: {
    pares: BANCO.departamentos,
    consignaUnir: 'Une cada departamento con su capital.',
    consignaEncerrar: 'Encierra en un círculo los departamentos de Bolivia.',
    encerrar: [
      { texto: 'Oruro', ok: true },
      { texto: 'Potosí', ok: true },
      { texto: 'Lima', ok: false },
      { texto: 'Beni', ok: true },
      { texto: 'Cusco', ok: false },
      { texto: 'Tarija', ok: true },
      { texto: 'Salta', ok: false },
      { texto: 'Pando', ok: true },
    ],
    consignaColorear: 'Colorea cada departamento según su región.',
    clave: [
      { color: 'amarillo', regla: 'si está en el ALTIPLANO' },
      { color: 'verde', regla: 'si está en los VALLES' },
      { color: 'rojo', regla: 'si está en los LLANOS' },
    ],
    celdas: [
      { texto: 'La Paz', color: 'amarillo' },
      { texto: 'Oruro', color: 'amarillo' },
      { texto: 'Potosí', color: 'amarillo' },
      { texto: 'Cochabamba', color: 'verde' },
      { texto: 'Chuquisaca', color: 'verde' },
      { texto: 'Tarija', color: 'verde' },
      { texto: 'Santa Cruz', color: 'rojo' },
      { texto: 'Beni', color: 'rojo' },
      { texto: 'Pando', color: 'rojo' },
    ],
    consignaOrdenar: 'Ordena de lo más pequeño a lo más grande: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'mi barrio', valor: 1 },
      { texto: 'mi ciudad', valor: 2 },
      { texto: 'mi departamento', valor: 3 },
      { texto: 'Bolivia', valor: 4 },
    ],
    marcar: [
      [['La Paz'], ['Oruro'], ['Potosí'], ['Beni', true]],
      [['Santa Cruz'], ['Beni'], ['Pando'], ['Oruro', true]],
      [['altiplano'], ['valle'], ['llano'], ['ciudad', true]],
      [['lago Titicaca'], ['salar de Uyuni'], ['río Mamoré'], ['océano', true]],
    ],
  },
  historia: {
    pares: [
      ['6 de agosto', 'Independencia de Bolivia'],
      ['16 de julio', 'Revolución de La Paz'],
      ['25 de mayo', 'Primer grito libertario'],
      ['12 de octubre', 'Día de la Descolonización'],
      ['2 de agosto', 'Día de la Educación Rural'],
      ['22 de enero', 'Día del Estado Plurinacional'],
    ],
    consignaUnir: 'Une cada fecha con lo que recordamos ese día.',
    consignaEncerrar: 'Encierra en un círculo lo que pertenece a la historia de Bolivia.',
    encerrar: [
      { texto: 'Tiwanaku', ok: true },
      { texto: 'Warisata', ok: true },
      { texto: 'la Colonia', ok: true },
      { texto: 'los faraones', ok: false },
      { texto: 'la Guerra del Chaco', ok: true },
      { texto: 'los vikingos', ok: false },
      { texto: 'la fundación de La Paz', ok: true },
      { texto: 'el Coliseo romano', ok: false },
    ],
    consignaColorear: 'Colorea cada hecho según el tiempo al que pertenece.',
    clave: [
      { color: 'verde', regla: 'si es ANTES de la Colonia' },
      { color: 'amarillo', regla: 'si es de la COLONIA' },
      { color: 'rojo', regla: 'si es de la REPÚBLICA' },
    ],
    celdas: [
      { texto: 'Tiwanaku', color: 'verde' },
      { texto: 'los incas', color: 'verde' },
      { texto: 'los ayllus', color: 'verde' },
      { texto: 'la mita', color: 'amarillo' },
      { texto: 'el Cerro Rico', color: 'amarillo' },
      { texto: 'las encomiendas', color: 'amarillo' },
      { texto: '6 de agosto de 1825', color: 'rojo' },
      { texto: 'la Guerra del Chaco', color: 'rojo' },
      { texto: 'la escuela de Warisata', color: 'rojo' },
    ],
    consignaOrdenar: 'Ordena en el tiempo, del más antiguo al más reciente: 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'Tiwanaku', valor: 1 },
      { texto: 'el Incario', valor: 2 },
      { texto: 'la Colonia', valor: 3 },
      { texto: 'la Independencia', valor: 4 },
    ],
    marcar: [
      [['Tiwanaku'], ['Incario'], ['ayllu'], ['internet', true]],
      [['1825'], ['1809'], ['1932'], ['2050', true]],
      [['Juana Azurduy'], ['Pedro Domingo Murillo'], ['Túpac Katari'], ['Cristóbal Colón', true]],
      [['mita'], ['encomienda'], ['Cerro Rico'], ['computadora', true]],
    ],
  },
  artes: {
    pares: BANCO.instrumentos,
    consignaUnir: 'Une cada instrumento con la forma en que se toca.',
    consignaEncerrar: 'Encierra en un círculo los COLORES PRIMARIOS.',
    encerrar: [
      { texto: 'rojo', ok: true },
      { texto: 'azul', ok: true },
      { texto: 'amarillo', ok: true },
      { texto: 'verde', ok: false },
      { texto: 'naranja', ok: false },
      { texto: 'violeta', ok: false },
      { texto: 'café', ok: false },
      { texto: 'rosado', ok: false },
    ],
    consignaColorear: 'Colorea cada recuadro del color que dice su nombre.',
    clave: [
      { color: 'rojo', regla: 'donde diga ROJO' },
      { color: 'azul', regla: 'donde diga AZUL' },
      { color: 'amarillo', regla: 'donde diga AMARILLO' },
      { color: 'verde', regla: 'donde diga VERDE' },
    ],
    celdas: [
      { texto: 'ROJO', color: 'rojo' },
      { texto: 'AZUL', color: 'azul' },
      { texto: 'AMARILLO', color: 'amarillo' },
      { texto: 'VERDE', color: 'verde' },
      { texto: 'AZUL', color: 'azul' },
      { texto: 'ROJO', color: 'rojo' },
      { texto: 'VERDE', color: 'verde' },
      { texto: 'AMARILLO', color: 'amarillo' },
      { texto: 'ROJO', color: 'rojo' },
    ],
    consignaOrdenar: 'Ordena los pasos para hacer un dibujo: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'pensar qué voy a dibujar', valor: 1 },
      { texto: 'trazar con lápiz', valor: 2 },
      { texto: 'colorear', valor: 3 },
      { texto: 'mostrar mi trabajo', valor: 4 },
    ],
    marcar: [
      [['rojo'], ['azul'], ['amarillo'], ['martillo', true]],
      [['zampoña'], ['charango'], ['quena'], ['cuchara', true]],
      [['pintar'], ['dibujar'], ['modelar'], ['sumar', true]],
      [['morenada'], ['caporales'], ['tinku'], ['fútbol', true]],
    ],
  },
  fisica: {
    pares: BANCO.deportes,
    consignaUnir: 'Une cada deporte con lo que se usa para jugarlo.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace ANTES de hacer deporte.',
    encerrar: [
      { texto: 'calentar', ok: true },
      { texto: 'estirar', ok: true },
      { texto: 'tomar agua', ok: true },
      { texto: 'comer mucho', ok: false },
      { texto: 'correr sin parar', ok: false },
      { texto: 'ponerse ropa cómoda', ok: true },
      { texto: 'dormir en la cancha', ok: false },
      { texto: 'amarrarse los zapatos', ok: true },
    ],
    consignaColorear: 'Colorea cada acción según lo que trabaja.',
    clave: [
      { color: 'rojo', regla: 'si es FUERZA' },
      { color: 'azul', regla: 'si es EQUILIBRIO' },
      { color: 'verde', regla: 'si es VELOCIDAD' },
    ],
    celdas: [
      { texto: 'levantar', color: 'rojo' },
      { texto: 'caminar en la línea', color: 'azul' },
      { texto: 'correr 30 m', color: 'verde' },
      { texto: 'empujar', color: 'rojo' },
      { texto: 'pararse en un pie', color: 'azul' },
      { texto: 'esprintar', color: 'verde' },
      { texto: 'cargar', color: 'rojo' },
      { texto: 'girar sin caer', color: 'azul' },
      { texto: 'perseguir', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena la clase de Educación Física: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'calentamiento', valor: 1 },
      { texto: 'ejercicio principal', valor: 2 },
      { texto: 'juego', valor: 3 },
      { texto: 'vuelta a la calma', valor: 4 },
    ],
    marcar: [
      [['correr'], ['saltar'], ['lanzar'], ['leer', true]],
      [['pelota'], ['red'], ['aro'], ['cuaderno', true]],
      [['fútbol'], ['básquet'], ['vóleibol'], ['ajedrez', true]],
      [['calentar'], ['estirar'], ['hidratarse'], ['gritar', true]],
    ],
  },
  tecnica: {
    pares: BANCO.herramientas,
    consignaUnir: 'Une cada herramienta con lo que sirve para hacer.',
    consignaEncerrar: 'Encierra en un círculo lo que protege tu seguridad al trabajar.',
    encerrar: [
      { texto: 'guantes', ok: true },
      { texto: 'lentes de protección', ok: true },
      { texto: 'correr con tijeras', ok: false },
      { texto: 'mandil', ok: true },
      { texto: 'jugar con el cuchillo', ok: false },
      { texto: 'ordenar las herramientas', ok: true },
      { texto: 'dejar todo tirado', ok: false },
      { texto: 'pedir ayuda al adulto', ok: true },
    ],
    consignaColorear: 'Colorea cada material según de qué está hecho.',
    clave: [
      { color: 'verde', regla: 'si es de MADERA' },
      { color: 'azul', regla: 'si es de METAL' },
      { color: 'amarillo', regla: 'si es de TELA' },
    ],
    celdas: [
      { texto: 'tabla', color: 'verde' },
      { texto: 'clavo', color: 'azul' },
      { texto: 'chompa', color: 'amarillo' },
      { texto: 'silla', color: 'verde' },
      { texto: 'martillo', color: 'azul' },
      { texto: 'aguayo', color: 'amarillo' },
      { texto: 'lápiz', color: 'verde' },
      { texto: 'tijera', color: 'azul' },
      { texto: 'hilo', color: 'amarillo' },
    ],
    consignaOrdenar: 'Ordena los pasos de un trabajo bien hecho: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'planificar qué haré', valor: 1 },
      { texto: 'reunir los materiales', valor: 2 },
      { texto: 'construir', valor: 3 },
      { texto: 'revisar y limpiar', valor: 4 },
    ],
    marcar: [
      [['martillo'], ['serrucho'], ['clavo'], ['manzana', true]],
      [['medir'], ['cortar'], ['unir'], ['dormir', true]],
      [['madera'], ['metal'], ['tela'], ['nube', true]],
      [['guantes'], ['mandil'], ['lentes'], ['sombrilla', true]],
    ],
  },
  general: {
    pares: BANCO.lugares,
    consignaUnir: 'Une cada lugar con lo que hacemos allí.',
    consignaEncerrar: 'Encierra en un círculo lo que ayuda a aprender mejor.',
    encerrar: [
      { texto: 'preguntar', ok: true },
      { texto: 'practicar', ok: true },
      { texto: 'copiar sin leer', ok: false },
      { texto: 'escuchar', ok: true },
      { texto: 'distraerse', ok: false },
      { texto: 'trabajar en grupo', ok: true },
      { texto: 'dejar todo para el final', ok: false },
      { texto: 'revisar mi trabajo', ok: true },
    ],
    consignaColorear: 'Colorea cada acción según cuándo la haces.',
    clave: [
      { color: 'amarillo', regla: 'si es en la MAÑANA' },
      { color: 'azul', regla: 'si es en la TARDE' },
      { color: 'verde', regla: 'si es en la NOCHE' },
    ],
    celdas: [
      { texto: 'desayunar', color: 'amarillo' },
      { texto: 'almorzar', color: 'azul' },
      { texto: 'cenar', color: 'verde' },
      { texto: 'levantarme', color: 'amarillo' },
      { texto: 'hacer tareas', color: 'azul' },
      { texto: 'dormir', color: 'verde' },
      { texto: 'ir a la escuela', color: 'amarillo' },
      { texto: 'jugar', color: 'azul' },
      { texto: 'lavarme los dientes', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena tu día: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'me levanto', valor: 1 },
      { texto: 'voy a la escuela', valor: 2 },
      { texto: 'hago mis tareas', valor: 3 },
      { texto: 'me voy a dormir', valor: 4 },
    ],
    marcar: [
      [['escuela'], ['aula'], ['pizarra'], ['cocina', true]],
      [['leer'], ['escribir'], ['estudiar'], ['pelear', true]],
      [['mañana'], ['tarde'], ['noche'], ['lunes', true]],
      [['maestra'], ['estudiante'], ['director'], ['cóndor', true]],
    ],
  },
}

const GENERADORES = {
  suma: (ctx) => dinamicasDeOperacion('suma', { ...ctx, nombreAsunto: 'suma' }),
  resta: (ctx) => dinamicasDeOperacion('resta', { ...ctx, nombreAsunto: 'resta' }),
  multiplicacion: (ctx) => dinamicasDeOperacion('multiplicacion', { ...ctx, nombreAsunto: 'multiplicación' }),
  division: (ctx) => dinamicasDeOperacion('division', { ...ctx, nombreAsunto: 'división' }),
  numeracion: dinamicasDeNumeracion,
  fraccion: dinamicasDeFraccion,
  geometria: dinamicasDeGeometria,
  medida: dinamicasDeMedida,
  letras: dinamicasDeLetras,
  palabras: dinamicasDePalabras,
  texto: dinamicasDeTexto,
}

// ── La solución, que es lo que hace corregible la hoja ───────────────────────
function solucionDe(d) {
  if (d.tipo === 'unir') {
    return d.pares.map((p) => `${etiquetaFigura(p.izq)} — ${p.der.texto}`).join('  ·  ')
  }
  if (d.tipo === 'encerrar') {
    return d.items.filter((i) => i.ok).map((i) => i.texto).join('  ·  ')
  }
  if (d.tipo === 'marcar') {
    return d.filas
      .map((f, i) => `Fila ${i + 1}: ${f.items.find((it) => it.intruso)?.texto ?? '—'}`)
      .join('  ·  ')
  }
  if (d.tipo === 'colorear') {
    if (d.modo === 'fraccion') return d.figuras.map((f) => `${f.etiqueta}: ${f.pintar} de ${f.partes} partes`).join('  ·  ')
    return d.celdas.map((c) => `${c.texto}: ${c.color}`).join('  ·  ')
  }
  if (d.tipo === 'ordenar') {
    return [...d.elementos]
      .map((e, i) => ({ ...e, i }))
      .sort((a, b) => a.valor - b.valor)
      .map((e, i) => `${i + 1}. ${e.texto}`)
      .join('  ·  ')
  }
  return ''
}

const etiquetaFigura = (x) =>
  x.texto !== undefined
    ? x.texto
    : x.figura === 'puntos'
      ? `${x.cantidad} puntos`
      : x.figura === 'fraccion'
        ? `${x.pintar}/${x.partes}`
        : (FIGURAS[x.figura]?.palabra ?? x.figura)

/**
 * Las cinco dinámicas de UN tema, en el orden en que se imprimen.
 * `{ nivel, grado, area }` salen del PDC.
 */
export function dinamicasDeTema(tema, { area, nivel = 'Primaria', grado } = {}) {
  const titulo = typeof tema === 'string' ? tema : (tema?.titulo ?? '')
  const ciclo = cicloDe(nivel, grado)
  const { familia, asunto } = asuntoDeTema(area, titulo, ciclo)
  const rnd = generador(semillaDe(`${titulo}|${area}|${grado}`))
  const ctx = { rnd, ciclo, titulo, area }

  const generador_ = GENERADORES[asunto]
  const armadas = generador_
    ? generador_(ctx)
    : dinamicasDeLista(ctx, LISTAS[asunto] ?? LISTAS[familia] ?? LISTAS.general)

  return TIPOS.filter((t) => armadas[t]).map((t) => {
    const d = { ...armadas[t], asunto, tema: titulo }
    if (d.tipo === 'unir') {
      // Dos filas con la misma respuesta dejan la flecha sin destino único, y
      // pasa fácil: la llama y la vaca comen las dos «pasto».
      d.pares = sinRepetidos(d.pares)
      // La derecha se desordena aquí y no en cada generador: si saliera en el
      // mismo orden que la izquierda, las flechas serían cinco rayas paralelas
      // y el niño acertaría sin leer.
      d.ordenDerecha = desordenar(d.pares.length, rnd)
    }
    d.respuesta = solucionDe(d)
    return d
  })
}

/** Sólo pares con izquierda y derecha únicas: es lo que hace la flecha unívoca. */
function sinRepetidos(pares) {
  const izq = new Set()
  const der = new Set()
  return pares.filter((p) => {
    const a = etiquetaFigura(p.izq)
    const b = etiquetaFigura(p.der)
    if (izq.has(a) || der.has(b)) return false
    izq.add(a)
    der.add(b)
    return true
  })
}

/** Un orden distinto del natural: ninguna posición se queda en su sitio. */
function desordenar(n, rnd) {
  if (n < 2) return [0]
  let intento = []
  for (let i = 0; i < 30; i++) {
    intento = barajar(
      Array.from({ length: n }, (_, k) => k),
      rnd,
    )
    if (intento.every((v, k) => v !== k)) return intento
  }
  // Salida garantizada: una rotación deja a todos fuera de su sitio.
  return Array.from({ length: n }, (_, k) => (k + 1) % n)
}

/** Los temas del área en formato documento, iguales que en las actividades. */
function temasDeArea(area) {
  const vistos = new Set()
  const temas = []
  for (const s of area?.semanas ?? []) {
    const titulo = String(s?.contenido ?? '').split('\n')[0]?.trim()
    if (titulo && !vistos.has(titulo)) {
      vistos.add(titulo)
      temas.push(titulo)
    }
  }
  return temas
}

/**
 * Todas las hojas del PDC: [{ area, temas: [{ tema, dinamicas }] }].
 * `areas` se pasa ya resuelto (`areasDePDC`) para no importar evaluación aquí.
 */
export function dinamicasDePDC(pdc, areas) {
  return (areas ?? [])
    .map((a) => ({
      area: a.area,
      temas: temasDeArea(a).map((tema) => ({
        tema,
        dinamicas: dinamicasDeTema(tema, { area: a.area, nivel: pdc?.nivel, grado: pdc?.grado }),
      })),
    }))
    .filter((a) => a.temas.length > 0)
}

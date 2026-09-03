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
// Sólo datos: qué se puede señalar en cada diagrama. El dibujo en sí vive allá
// y necesita el documento; esto no.
import { puntosDiagrama } from './dinamicasDiagramas.js'

export const TIPOS = [
  'senalar',
  'unir',
  'encerrar',
  'marcar',
  'colorear',
  'ordenar',
  'opcion',
]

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
  fisica: [
    ['deporte', /f[uú]tbol|futsal|b[aá]squet|baloncesto|voleibol|v[oó]ley|voleo|tenis de mesa|paleta|deporte de conjunto|t[aá]ctica|dribling|finta|pase|recepci[oó]n|conducci[oó]n|saque|remate|bloqueo/i],
    ['atletismo', /atletism|carrera|salto|lanzamiento|velocidad|resistencia|arrancada|relevo|marcha/i],
    ['gimnasia', /gimnas|equilibri|coordinaci|flexibilidad|elasticidad|postura|acrobac|rol adelante|antropom/i],
    ['salud', /higien|aliment|salud|nutrici|hidrata|descanso|primeros auxilios|lesion|frecuencia card|respiraci|relajaci/i],
    ['juegos', /juego|ronda|tradicional|popular|recreativ|cooperativ|pre.?deportiv/i],
  ],
  artes: [
    ['notacion', /nota|pentagrama|clave de sol|figura musical|ritmo|comp[aá]s|solfeo|lectura musical|melod|canto|cancion/i],
    ['instrumento', /instrumento|quena|zampo|charango|flauta|bombo|tarka|pinkillo|ejecuci[oó]n|tocar/i],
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
  fisica: { primaria_baja: 'juegos', primaria_alta: 'deporte' },
  artes: { primaria_baja: 'artes', primaria_alta: 'artes' },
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

// ── Educación Física: el gesto técnico, no generalidades ────────────────────
// Los 274 temas del área son gestos concretos —«dribling en movimiento», «golpe
// de revés», «voleo de dedos»—, y su desglose oficial habla de pase, recepción,
// conducción, bote, arrancada y juego limpio. Una hoja que preguntara «une el
// deporte con su pelota» no serviría para ninguno de ellos: por eso el DEPORTE
// del título decide los ítems, y la dinámica de ordenar son los PASOS del gesto,
// que es como se enseña y como se corrige.
const DEPORTES = {
  futbol: {
    patron: /f[uú]tbol|futsal/i,
    nombre: 'fútbol',
    gestos: [
      ['el pase', 'con el interior del pie'],
      ['la conducción', 'llevando el balón cerca del pie'],
      ['el remate', 'con el empeine'],
      ['la recepción', 'amortiguando el balón'],
      ['el saque de banda', 'con las dos manos'],
      ['el cabeceo', 'con la frente'],
    ],
    pasos: [
      ['Miro a mi compañero', 1],
      ['Apoyo el pie de base', 2],
      ['Golpeo el balón con el interior', 3],
      ['Acompaño el movimiento', 4],
    ],
    pasosDe: 'pase',
    propios: ['el arco', 'el balón', 'el árbitro', 'la cancha', 'el arquero', 'el córner', 'la tarjeta amarilla'],
    ajenos: ['el aro', 'la red', 'la raqueta', 'la mesa'],
    ataque: ['el remate', 'el pase al área', 'el desmarque'],
    defensa: ['el achique', 'la marca', 'el despeje'],
    preguntas: [
      { texto: 'El pase con el interior se hace con…', opciones: ['la punta', 'el interior del pie', 'el talón'], correcta: 1 },
      { texto: 'El saque de banda se hace con…', opciones: ['una mano', 'las dos manos', 'el pie'], correcta: 1 },
      { texto: 'Un equipo de futsal juega con…', opciones: ['5 jugadores', '9 jugadores', '11 jugadores'], correcta: 0 },
      { texto: 'Tocar el balón con la mano (sin ser arquero) es…', opciones: ['gol', 'falta', 'saque'], correcta: 1 },
    ],
  },
  basquet: {
    patron: /b[aá]squet|baloncesto|mini b[aá]squet/i,
    nombre: 'básquet',
    gestos: [
      ['el bote (dribling)', 'con la palma y los dedos'],
      ['el pase de pecho', 'con las dos manos desde el pecho'],
      ['el tiro', 'soltando con la muñeca'],
      ['la finta', 'cambiando de dirección'],
      ['la recepción', 'con las manos listas'],
      ['el rebote', 'saltando con los dos pies'],
    ],
    pasos: [
      ['Boto el balón sin mirarlo', 1],
      ['Me detengo con los dos pies', 2],
      ['Apunto al aro', 3],
      ['Suelto con la muñeca', 4],
    ],
    pasosDe: 'tiro al aro',
    propios: ['el aro', 'el tablero', 'la línea de tiro libre', 'el balón', 'la zona de tres puntos', 'el pivote', 'la canasta'],
    ajenos: ['el arco', 'la red', 'la paleta', 'el testimonio'],
    ataque: ['el tiro', 'el pase al pivote', 'la entrada a canasta'],
    defensa: ['la marca al hombre', 'el rebote defensivo', 'el bloqueo'],
    diagrama: 'canchaBasquet',
    zonas: [
      { color: 'rojo', regla: 'la ZONA de tiro libre' },
      { color: 'azul', regla: 'el ARO y el tablero' },
      { color: 'verde', regla: 'lo que queda FUERA de la línea de tres' },
    ],
    preguntas: [
      { texto: 'Un tiro desde fuera del arco grande vale…', opciones: ['1 punto', '2 puntos', '3 puntos'], correcta: 2 },
      { texto: 'Botar el balón se llama…', opciones: ['dribling', 'saque', 'remate'], correcta: 0 },
      { texto: 'Un equipo de básquet juega con…', opciones: ['5 jugadores', '7 jugadores', '11 jugadores'], correcta: 0 },
      { texto: 'Caminar sin botar el balón es…', opciones: ['legal', 'falta', 'punto'], correcta: 1 },
    ],
  },
  voley: {
    patron: /voleibol|v[oó]ley|voleo/i,
    nombre: 'voleibol',
    gestos: [
      ['el voleo de dedos', 'con los dedos sobre la frente'],
      ['el voleo de antebrazos', 'con los brazos juntos y extendidos'],
      ['el saque', 'golpeando con la palma'],
      ['el remate', 'saltando y golpeando arriba'],
      ['el bloqueo', 'con las manos sobre la red'],
    ],
    pasos: [
      ['Me ubico debajo del balón', 1],
      ['Flexiono las rodillas', 2],
      ['Toco con los dedos sobre la frente', 3],
      ['Extiendo brazos y piernas', 4],
    ],
    pasosDe: 'voleo de dedos',
    propios: ['la red', 'la zona de saque', 'el balón', 'la rotación', 'el líbero', 'los tres toques', 'la línea de ataque'],
    ajenos: ['el arco', 'el aro', 'la mesa', 'el testimonio'],
    ataque: ['el remate', 'el saque potente', 'la colocación'],
    defensa: ['el bloqueo', 'la recepción del saque', 'la cobertura'],
    preguntas: [
      { texto: 'El voleo de dedos se toca…', opciones: ['con la palma', 'con los dedos', 'con el puño'], correcta: 1 },
      { texto: 'Cada equipo puede tocar el balón…', opciones: ['una vez', 'dos veces', 'tres veces'], correcta: 2 },
      { texto: 'La pelota se juega por encima de…', opciones: ['la red', 'el arco', 'la mesa'], correcta: 0 },
      { texto: 'Un equipo de voleibol tiene en cancha…', opciones: ['6 jugadores', '5 jugadores', '11 jugadores'], correcta: 0 },
    ],
  },
  tenisMesa: {
    patron: /tenis de mesa|ping|paleta|raqueta/i,
    nombre: 'tenis de mesa',
    gestos: [
      ['el golpe de derecha (drive)', 'con la cara delantera de la paleta'],
      ['el golpe de revés', 'cruzando el brazo al otro lado'],
      ['el saque', 'lanzando la pelota antes de golpear'],
      ['el efecto', 'rozando la pelota al golpear'],
      ['la posición de espera', 'con las rodillas flexionadas'],
    ],
    pasos: [
      ['Sostengo la paleta con firmeza', 1],
      ['Espero con las rodillas flexionadas', 2],
      ['Giro el tronco hacia la pelota', 3],
      ['Golpeo y vuelvo al centro', 4],
    ],
    pasosDe: 'golpe de derecha',
    propios: ['la paleta', 'la mesa', 'la red baja', 'la pelota liviana', 'el bote en la mesa', 'los once puntos', 'el saque cruzado'],
    ajenos: ['el arco', 'el aro', 'el testimonio', 'la valla'],
    ataque: ['el remate', 'el saque con efecto', 'el golpe cruzado'],
    defensa: ['el bloqueo', 'la devolución alta', 'el corte'],
    preguntas: [
      { texto: 'El golpe de revés cruza el brazo…', opciones: ['al otro lado del cuerpo', 'hacia atrás', 'hacia arriba'], correcta: 0 },
      { texto: 'Un set de tenis de mesa se gana con…', opciones: ['11 puntos', '15 puntos', '21 puntos'], correcta: 0 },
      { texto: 'La pelota debe botar…', opciones: ['en la red', 'en la mesa del rival', 'fuera'], correcta: 1 },
      { texto: 'Se juega con…', opciones: ['raqueta grande', 'paleta', 'guante'], correcta: 1 },
    ],
  },
}

/** El deporte del que habla el tema; si no lo dice, se trabaja el que sea. */
function deporteDe(titulo) {
  for (const d of Object.values(DEPORTES)) if (d.patron.test(String(titulo ?? ''))) return d
  return DEPORTES.futbol
}

function dinamicasDeDeporte(ctx) {
  const { rnd, titulo } = ctx
  const d = deporteDe(titulo)
  const gestos = tomar(d.gestos, 5, rnd)

  return {
    unir: {
      tipo: 'unir',
      consigna: `Une cada movimiento del ${d.nombre} con la forma correcta de hacerlo.`,
      pares: gestos.map(([a, b]) => ({ izq: { texto: a }, der: { texto: b } })),
    },
    // El desglose oficial insiste en «juego limpio, cooperación y respeto a las
    // reglas»: es contenido del área, no un añadido moral.
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo lo que es JUEGO LIMPIO.',
      items: barajar(
        [
          { texto: 'saludar al rival', ok: true },
          { texto: 'respetar al árbitro', ok: true },
          { texto: 'pasar el balón al compañero', ok: true },
          { texto: 'aceptar la derrota', ok: true },
          { texto: 'ayudar a quien se cayó', ok: true },
          { texto: 'empujar al rival', ok: false },
          { texto: 'reclamar a gritos', ok: false },
          { texto: 'hacer trampa', ok: false },
          { texto: 'burlarse del que falla', ok: false },
        ],
        rnd,
      ),
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: `Ordena los pasos del ${d.pasosDe}: escribe 1, 2, 3 y 4.`,
      elementos: d.pasos.map(([texto, valor]) => ({ texto, valor })),
    },
    senalar: d.diagrama
      ? {
          tipo: 'senalar',
          consigna: `Escribe el número de cada parte en su casilla de la cancha de ${d.nombre}.`,
          diagrama: d.diagrama,
        }
      : undefined,
    opcion: d.preguntas?.length
      ? {
          tipo: 'opcion',
          consigna: 'Encierra el inciso correcto.',
          preguntas: d.preguntas,
        }
      : undefined,
    colorear: d.diagrama
      ? {
          tipo: 'colorear',
          modo: 'diagrama',
          consigna: 'Colorea la cancha siguiendo la clave.',
          diagrama: d.diagrama,
          clave: d.zonas ?? [],
        }
      : {
      tipo: 'colorear',
      consigna: `Colorea cada acción del ${d.nombre} según para qué sirve.`,
      clave: [
        { color: 'rojo', regla: 'si es de ATAQUE' },
        { color: 'azul', regla: 'si es de DEFENSA' },
      ],
      celdas: barajar(
        [
          ...d.ataque.map((t) => ({ texto: t, color: 'rojo' })),
          ...d.defensa.map((t) => ({ texto: t, color: 'azul' })),
        ],
        rnd,
      ),
    },
    marcar: {
      tipo: 'marcar',
      consigna: `En cada fila, marca con una X lo que NO es del ${d.nombre}.`,
      filas: [0, 1, 2, 3].map((f) => {
        const propios = barajar(d.propios, generador(semillaDe(d.nombre + f))).slice(0, 3)
        const ajeno = d.ajenos[f % d.ajenos.length]
        return {
          items: barajar(
            [...propios.map((t) => ({ texto: t })), { texto: ajeno, intruso: true }],
            rnd,
          ),
        }
      }),
    },
  }
}

// ── Música: el pentagrama y el instrumento ──────────────────────────────────
// De los 38 diagnósticos oficiales, la notación aparece en 7 y el instrumento
// con su ejecución en 12: son LO que se evalúa en el área. Y la consigna «PINTA
// SOLO LA CLAVE DE SOL» está literalmente en uno de ellos, así que la hoja
// tiene que poder dibujar un pentagrama de verdad.
const PULSOS = [
  ['la redonda', '4 pulsos'],
  ['la blanca', '2 pulsos'],
  ['la negra', '1 pulso'],
  ['la corchea', 'medio pulso'],
]

function dinamicasDeNotacion(ctx) {
  const { rnd } = ctx
  return {
    senalar: {
      tipo: 'senalar',
      consigna: 'Escribe el número de cada parte en su casilla del pentagrama.',
      diagrama: 'pentagrama',
      opcionesDiagrama: {
        notas: [
          { x: 0.35, grado: 2, figura: 'negra' },
          { x: 0.5, grado: 4, figura: 'blanca' },
          { x: 0.66, grado: 6, figura: 'redonda' },
        ],
      },
    },
    unir: {
      tipo: 'unir',
      consigna: 'Une cada figura musical con lo que dura.',
      pares: PULSOS.map(([a, b]) => ({ izq: { texto: a }, der: { texto: b } })),
    },
    // La consigna del diagnóstico oficial, tal cual.
    colorear: {
      tipo: 'colorear',
      modo: 'diagrama',
      consigna: 'Colorea sobre el pentagrama siguiendo la clave.',
      diagrama: 'pentagrama',
      opcionesDiagrama: {
        notas: [
          { x: 0.32, grado: 3, figura: 'negra' },
          { x: 0.45, grado: 5, figura: 'negra' },
          { x: 0.58, grado: 2, figura: 'blanca' },
          { x: 0.72, grado: 7, figura: 'redonda' },
        ],
      },
      clave: [
        { color: 'rojo', regla: 'la CLAVE DE SOL' },
        { color: 'azul', regla: 'las figuras NEGRAS (1 pulso)' },
        { color: 'verde', regla: 'la figura que dura 4 pulsos' },
      ],
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena las figuras de la que MÁS dura a la que menos: 1, 2, 3 y 4.',
      elementos: [
        { texto: 'la redonda', valor: 1 },
        { texto: 'la blanca', valor: 2 },
        { texto: 'la negra', valor: 3 },
        { texto: 'la corchea', valor: 4 },
      ],
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X lo que NO pertenece al grupo.',
      filas: [
        { items: [{ texto: 'redonda' }, { texto: 'blanca' }, { texto: 'negra' }, { texto: 'trompeta', intruso: true }] },
        { items: [{ texto: 'do' }, { texto: 're' }, { texto: 'mi' }, { texto: 'rojo', intruso: true }] },
        { items: [{ texto: 'pentagrama' }, { texto: 'clave de sol' }, { texto: 'compás' }, { texto: 'cancha', intruso: true }] },
        { items: [{ texto: 'quena' }, { texto: 'zampoña' }, { texto: 'charango' }, { texto: 'pelota', intruso: true }] },
      ],
    },
    opcion: {
      tipo: 'opcion',
      consigna: 'Encierra el inciso correcto.',
      preguntas: barajar(
        [
          {
            texto: '¿Cuántas líneas tiene el pentagrama?',
            opciones: ['cuatro', 'cinco', 'seis'],
            correcta: 1,
          },
          {
            texto: 'La figura que dura 1 pulso es…',
            opciones: ['la negra', 'la redonda', 'la blanca'],
            correcta: 0,
          },
          {
            texto: '¿Dónde se escribe la clave de sol?',
            opciones: ['al final', 'al principio', 'en el medio'],
            correcta: 1,
          },
          {
            texto: 'La quena es un instrumento de…',
            opciones: ['cuerda', 'percusión', 'viento'],
            correcta: 2,
          },
        ],
        rnd,
      ),
    },
  }
}

function dinamicasDeInstrumento(ctx) {
  const { rnd } = ctx
  return {
    senalar: {
      tipo: 'senalar',
      consigna: 'Escribe el número de cada parte en su casilla de la quena.',
      diagrama: 'quena',
      opcionesDiagrama: { tapados: [1, 2, 3] },
    },
    unir: {
      tipo: 'unir',
      consigna: 'Une cada instrumento con la forma de hacerlo sonar.',
      pares: tomar(
        [
          ['la quena', 'soplando por la embocadura'],
          ['el charango', 'rasgueando las cuerdas'],
          ['el bombo', 'golpeando el parche'],
          ['la zampoña', 'soplando sus tubos'],
          ['la matraca', 'agitándola'],
          ['el piano', 'pulsando las teclas'],
        ],
        5,
        rnd,
      ).map(([a, b]) => ({ izq: { texto: a }, der: { texto: b } })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo los instrumentos de VIENTO.',
      items: barajar(
        [
          { texto: 'quena', ok: true },
          { texto: 'zampoña', ok: true },
          { texto: 'pinkillo', ok: true },
          { texto: 'tarka', ok: true },
          { texto: 'charango', ok: false },
          { texto: 'bombo', ok: false },
          { texto: 'guitarra', ok: false },
          { texto: 'matraca', ok: false },
        ],
        rnd,
      ),
    },
    colorear: {
      tipo: 'colorear',
      consigna: 'Colorea cada instrumento según su familia.',
      clave: [
        { color: 'azul', regla: 'si es de VIENTO' },
        { color: 'rojo', regla: 'si es de CUERDA' },
        { color: 'verde', regla: 'si es de PERCUSIÓN' },
      ],
      celdas: [
        { texto: 'quena', color: 'azul' },
        { texto: 'charango', color: 'rojo' },
        { texto: 'bombo', color: 'verde' },
        { texto: 'zampoña', color: 'azul' },
        { texto: 'guitarra', color: 'rojo' },
        { texto: 'caja', color: 'verde' },
        { texto: 'tarka', color: 'azul' },
        { texto: 'violín', color: 'rojo' },
        { texto: 'matraca', color: 'verde' },
      ],
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena los pasos para tocar tu quena: escribe 1, 2, 3 y 4.',
      elementos: [
        { texto: 'reviso que esté limpia', valor: 1 },
        { texto: 'tapo los agujeros que indica la nota', valor: 2 },
        { texto: 'soplo suave por la embocadura', valor: 3 },
        { texto: 'la guardo en su funda', valor: 4 },
      ],
    },
    opcion: {
      tipo: 'opcion',
      consigna: 'Encierra el inciso correcto.',
      preguntas: [
        {
          texto: 'La quena tiene, al frente…',
          opciones: ['cuatro agujeros', 'seis agujeros', 'ocho agujeros'],
          correcta: 1,
        },
        {
          texto: 'El agujero de atrás se tapa con…',
          opciones: ['el pulgar', 'el codo', 'la lengua'],
          correcta: 0,
        },
        {
          texto: 'El charango es un instrumento de…',
          opciones: ['viento', 'cuerda', 'percusión'],
          correcta: 1,
        },
        {
          texto: 'Para que suene más agudo, tapo…',
          opciones: ['menos agujeros', 'más agujeros', 'ninguno'],
          correcta: 0,
        },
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
  atletismo: {
    pares: [
      ['la carrera de 30 m', 'la velocidad'],
      ['la carrera de relevo', 'el trabajo en equipo'],
      ['el salto de longitud', 'la potencia de las piernas'],
      ['el lanzamiento', 'la fuerza de los brazos'],
      ['la carrera larga', 'la resistencia'],
      ['la arrancada', 'la reacción rápida'],
    ],
    consignaUnir: 'Une cada prueba del atletismo con lo que pone a prueba.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace en una carrera de relevo.',
    encerrar: [
      { texto: 'entregar el testimonio', ok: true },
      { texto: 'esperar en mi zona', ok: true },
      { texto: 'correr por mi carril', ok: true },
      { texto: 'mirar hacia atrás para recibir', ok: true },
      { texto: 'salir antes del disparo', ok: false },
      { texto: 'empujar al del carril de al lado', ok: false },
      { texto: 'cortar camino', ok: false },
      { texto: 'soltar el testimonio al piso', ok: false },
    ],
    consignaColorear: 'Colorea cada prueba según su tipo.',
    clave: [
      { color: 'rojo', regla: 'si es CARRERA' },
      { color: 'azul', regla: 'si es SALTO' },
      { color: 'verde', regla: 'si es LANZAMIENTO' },
    ],
    celdas: [
      { texto: '30 metros', color: 'rojo' },
      { texto: 'salto largo', color: 'azul' },
      { texto: 'lanzar la pelota', color: 'verde' },
      { texto: 'relevo 4x50', color: 'rojo' },
      { texto: 'salto alto', color: 'azul' },
      { texto: 'lanzar el disco', color: 'verde' },
      { texto: 'carrera larga', color: 'rojo' },
      { texto: 'salto de rana', color: 'azul' },
      { texto: 'lanzar la bala', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena la arrancada y la carrera: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: '«A sus puestos»', valor: 1 },
      { texto: '«Listos»', valor: 2 },
      { texto: 'el disparo y la salida', valor: 3 },
      { texto: 'la llegada a la meta', valor: 4 },
    ],
    marcar: [
      [['correr'], ['saltar'], ['lanzar'], ['leer', true]],
      [['arrancada'], ['relevo'], ['meta'], ['aro', true]],
      [['velocidad'], ['resistencia'], ['potencia'], ['ortografía', true]],
      [['pista'], ['carril'], ['testimonio'], ['paleta', true]],
    ],
  },
  gimnasia: {
    pares: [
      ['pararse en un pie', 'el equilibrio'],
      ['el rol adelante', 'la coordinación'],
      ['tocarme los pies', 'la flexibilidad'],
      ['caminar sobre la línea', 'el equilibrio dinámico'],
      ['saltar la cuerda', 'el ritmo'],
      ['la vela', 'la fuerza del abdomen'],
    ],
    consignaUnir: 'Une cada ejercicio con la capacidad que desarrolla.',
    consignaEncerrar: 'Encierra en un círculo la postura CORRECTA al hacer gimnasia.',
    encerrar: [
      { texto: 'espalda recta', ok: true },
      { texto: 'rodillas flexionadas al caer', ok: true },
      { texto: 'mirada al frente', ok: true },
      { texto: 'calentar antes', ok: true },
      { texto: 'espalda encorvada', ok: false },
      { texto: 'caer con las piernas rígidas', ok: false },
      { texto: 'girar el cuello de golpe', ok: false },
      { texto: 'empezar sin calentar', ok: false },
    ],
    consignaColorear: 'Colorea cada ejercicio según lo que trabaja.',
    clave: [
      { color: 'azul', regla: 'si es EQUILIBRIO' },
      { color: 'verde', regla: 'si es FLEXIBILIDAD' },
      { color: 'rojo', regla: 'si es FUERZA' },
    ],
    celdas: [
      { texto: 'pararse en un pie', color: 'azul' },
      { texto: 'tocarme los pies', color: 'verde' },
      { texto: 'la plancha', color: 'rojo' },
      { texto: 'la viga', color: 'azul' },
      { texto: 'abrir las piernas', color: 'verde' },
      { texto: 'trepar', color: 'rojo' },
      { texto: 'caminar en la línea', color: 'azul' },
      { texto: 'el puente', color: 'verde' },
      { texto: 'colgarse de la barra', color: 'rojo' },
    ],
    consignaOrdenar: 'Ordena los pasos del rol adelante: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'me agacho y apoyo las manos', valor: 1 },
      { texto: 'esconde la cabeza (mentón al pecho)', valor: 2 },
      { texto: 'ruedo sobre la espalda', valor: 3 },
      { texto: 'me levanto sin usar las manos', valor: 4 },
    ],
    marcar: [
      [['equilibrio'], ['flexibilidad'], ['coordinación'], ['multiplicación', true]],
      [['colchoneta'], ['barra'], ['viga'], ['balón de fútbol', true]],
      [['calentar'], ['estirar'], ['respirar'], ['gritar', true]],
      [['rol adelante'], ['la vela'], ['el puente'], ['el penal', true]],
    ],
  },
  juegos: {
    // Juegos tradicionales bolivianos: están en el desglose oficial («juegos
    // motores, tradicionales y populares») y son los que el niño reconoce.
    pares: [
      ['el wichi wichi', 'una cuerda'],
      ['la thunkuña', 'una piedrita y tiza'],
      ['el trompo', 'un cordel'],
      ['las canicas', 'bolitas de vidrio'],
      ['la liga', 'una liga larga'],
      ['la pesca pesca', 'sólo las manos'],
    ],
    consignaUnir: 'Une cada juego tradicional con lo que se necesita para jugarlo.',
    consignaEncerrar: 'Encierra en un círculo lo que hace un buen compañero de juego.',
    encerrar: [
      { texto: 'esperar su turno', ok: true },
      { texto: 'invitar a quien está solo', ok: true },
      { texto: 'cumplir la regla acordada', ok: true },
      { texto: 'avisar si alguien se lastima', ok: true },
      { texto: 'hacer trampa', ok: false },
      { texto: 'dejar afuera al que juega mal', ok: false },
      { texto: 'cambiar la regla a mitad del juego', ok: false },
      { texto: 'burlarse del que pierde', ok: false },
    ],
    consignaColorear: 'Colorea cada juego según lo que se hace en él.',
    clave: [
      { color: 'rojo', regla: 'si hay que CORRER' },
      { color: 'azul', regla: 'si hay que SALTAR' },
      { color: 'verde', regla: 'si hay que tener PUNTERÍA' },
    ],
    celdas: [
      { texto: 'pesca pesca', color: 'rojo' },
      { texto: 'thunkuña', color: 'azul' },
      { texto: 'canicas', color: 'verde' },
      { texto: 'las chapadas', color: 'rojo' },
      { texto: 'la liga', color: 'azul' },
      { texto: 'el trompo', color: 'verde' },
      { texto: 'la carrera de costales', color: 'rojo' },
      { texto: 'el wichi wichi', color: 'azul' },
      { texto: 'tumbar latas', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena cómo se organiza un juego: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'nos ponemos de acuerdo en las reglas', valor: 1 },
      { texto: 'formamos los equipos', valor: 2 },
      { texto: 'jugamos respetando los turnos', valor: 3 },
      { texto: 'guardamos el material', valor: 4 },
    ],
    marcar: [
      [['wichi wichi'], ['thunkuña'], ['trompo'], ['tarea', true]],
      [['turno'], ['regla'], ['equipo'], ['nota', true]],
      [['cuerda'], ['canicas'], ['tiza'], ['cuaderno', true]],
      [['correr'], ['saltar'], ['esconderse'], ['dormir', true]],
    ],
  },
  salud: {
    // Vocabulario del desglose oficial: lavado de manos, aseo después de clase,
    // hábitos de consumo de alimentos, hidratación.
    pares: [
      ['lavarse las manos', 'evitar enfermedades'],
      ['tomar agua', 'reponer lo que sudamos'],
      ['calentar antes', 'no lesionarse'],
      ['dormir bien', 'recuperar fuerzas'],
      ['desayunar', 'tener energía para la clase'],
      ['asearse después de clase', 'volver limpio al aula'],
    ],
    consignaUnir: 'Une cada hábito con para qué sirve.',
    consignaEncerrar: 'Encierra en un círculo lo que cuida tu cuerpo al hacer deporte.',
    encerrar: [
      { texto: 'calentar', ok: true },
      { texto: 'hidratarse', ok: true },
      { texto: 'usar ropa cómoda', ok: true },
      { texto: 'avisar si me duele algo', ok: true },
      { texto: 'jugar con el estómago muy lleno', ok: false },
      { texto: 'tomar gaseosa en el recreo', ok: false },
      { texto: 'seguir jugando lastimado', ok: false },
      { texto: 'quedarme con la ropa sudada', ok: false },
    ],
    consignaColorear: 'Colorea cada alimento según lo que le da a tu cuerpo.',
    clave: [
      { color: 'amarillo', regla: 'si da ENERGÍA' },
      { color: 'rojo', regla: 'si ayuda a CRECER' },
      { color: 'verde', regla: 'si PROTEGE (vitaminas)' },
    ],
    celdas: [
      { texto: 'papa', color: 'amarillo' },
      { texto: 'huevo', color: 'rojo' },
      { texto: 'naranja', color: 'verde' },
      { texto: 'arroz', color: 'amarillo' },
      { texto: 'queso', color: 'rojo' },
      { texto: 'zanahoria', color: 'verde' },
      { texto: 'chuño', color: 'amarillo' },
      { texto: 'carne', color: 'rojo' },
      { texto: 'manzana', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena tu clase de Educación Física: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'calentamiento', valor: 1 },
      { texto: 'el juego o ejercicio', valor: 2 },
      { texto: 'vuelta a la calma e hidratación', valor: 3 },
      { texto: 'aseo antes de volver al aula', valor: 4 },
    ],
    marcar: [
      [['agua'], ['fruta'], ['verdura'], ['gaseosa', true]],
      [['lavarse las manos'], ['bañarse'], ['peinarse'], ['ensuciarse', true]],
      [['calentar'], ['estirar'], ['hidratarse'], ['fumar', true]],
      [['dormir 8 horas'], ['desayunar'], ['jugar al aire libre'], ['trasnochar', true]],
    ],
  },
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
  deporte: dinamicasDeDeporte,
  notacion: dinamicasDeNotacion,
  instrumento: dinamicasDeInstrumento,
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
    // Sobre un diagrama la clave YA es la respuesta: se corrige mirando qué
    // zona quedó de cada color.
    if (d.modo === 'diagrama') return d.clave.map((c) => `${c.regla} → ${c.color}`).join('  ·  ')
    return d.celdas.map((c) => `${c.texto}: ${c.color}`).join('  ·  ')
  }
  if (d.tipo === 'senalar') {
    return puntosDiagrama(d.diagrama)
      .map((p, i) => `${i + 1} = ${p.nombre}`)
      .join('  ·  ')
  }
  if (d.tipo === 'opcion') {
    return d.preguntas
      .map((p, i) => `${i + 1}. ${'abc'[p.correcta]}) ${p.opciones[p.correcta]}`)
      .join('  ·  ')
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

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
import { DEPARTAMENTOS } from './mapaBolivia.js'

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
  // Artes Plásticas comparte familia con Música pero no comparte nada más: sus
  // 136 temas hablan de color, trazo y volumen. El orden importa —«instrumentos
  // geométricos» tiene que llegar a `geometrico` antes de que `instrumento` lo
  // mande a la quena— y por eso el dibujo técnico va primero.
  plastica: [
    ['geometrico', /escuadra|comp[aá]s|transportador|regla|[aá]ngulo|pol[ií]gono|tangram|geom[eé]tric|caligraf|letras? molde|car[aá]tula|dibujo t[eé]cnico|instrumentos? (geom|del? dibujo)|l[ií]neas? (horizontal|vertical|inclinada|recta|curva|ondulada)|tipos de l[ií]nea/i],
    ['luzsombra', /luz|sombra|volumen|sombread|claroscuro|follaje|celaje|difumin|puntillism|achurad|jaspead|degradaci|tonal/i],
    ['color', /color|crom[aá]tic|tono|saturaci|contraste|armon[ií]a|pigment/i],
    ['modelado', /escultura|modelad|maqueter|maquetism|plastilina|arcilla|greda|tallado|orfebrer|volum[eé]tric|tridimensional|relieve/i],
    ['pintura', /pintura|pintad|pict[oó]ric|t[eé]mpera|acr[ií]lico|bod[eé]g[oó]n|pincel|sorbete|acuarela/i],
    ['manualidades', /collage|origami|manualidad|reciclab|reciclaje|en desuso|papel|trenzado|tejido|recortad|decoraci/i],
    ['culturas', /pictograma|petroglifo|aymara|quechua|guaran[ií]|abya yala|colonial|pueblos (ind[ií]gena|originario)|artistas bolivian|patrimoni|ancestral|historia del arte/i],
    ['dibujo', /dibuj|garabato|silueta|dintorno|contorno|paisaje|figura humana|encuadre|encaje|psicomotricidad|expresi[oó]n facial|historieta|composici/i],
  ],
  // Técnica Tecnológica no tenía NINGÚN asunto: sus 110 temas —de las partes de
  // la computadora al robot con Arduino— recibían todos la misma lista fija.
  tecnica: [
    ['robotica', /rob[oó]t|arduino|electr[oó]nic|led|semáforo|sem[aá]foro|programaci[oó]n por bloques|scratch jr|tinkercad|robomint|s4a|mbloc|motor|circuito|pila|bater[ií]a/i],
    ['internet', /internet|navegador|correo|gmail|blog|nube|drive|jamboard|zoom|meet|classroom|moodle|plataforma|kahoot|khan|red(es)? social|whatsapp|telegram|facebook|tiktok|en l[ií]nea/i],
    ['seguridad', /seguridad inform|antivirus|cortafuego|firewall|uso responsable|empleo adecuado|uso adecuado de las red|contrase[nñ]a|privacidad/i],
    ['programas', /word|excel|powerpoint|paint|scratch|gcompris|sebran|procesador de texto|hoja de c[aá]lculo|hojas electr[oó]nicas|programa(s)? sencillo|edici[oó]n de im[aá]genes|kinemaster|canva|movie maker/i],
    ['computadora', /computador|teclado|monitor|cpu|mouse|hardware|partes de la|productos tecnol|dispositivo|celular|tablet|tecnolog[ií]a en la comunicaci|tics?\b/i],
    ['juguetes', /juguete|origami|lego|t[ií]teres|jugue/i],
    ['alimentos', /aliment|deshidrataci|conservaci|plantas medicinal|cosecha de agua|riego|transformaci[oó]n de (producto|aliment)|agricultura|cocina/i],
    ['tecnologiaspropias', /tecnolog[ií]as? (propia|de los pueblos)|artesan[ií]a|nypios|saberes|ancestral|textil|cer[aá]mica/i],
    ['herramientas', /herramienta|artefacto|utilidad|precauci[oó]n|material(es)? para/i],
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
  artes: { primaria_baja: 'notacion', primaria_alta: 'notacion' },
  plastica: { primaria_baja: 'dibujo', primaria_alta: 'color' },
  tecnica: { primaria_baja: 'herramientas', primaria_alta: 'computadora' },
}

// Música y Artes Plásticas comparten familia y no se parecen en nada: hasta
// ahora las dos caían en la misma lista fija, así que un tema de canto podía
// salir preguntando por los colores primarios. Se separan por el ÁREA, que es
// el dato fiable, y no por el título.
const ES_MUSICAL = /m[uú]sic|danza|teatro|canto|coral|banda/i

/** El asunto concreto que trata el tema, dentro de la familia de su área. */
export function asuntoDeTema(area, titulo, ciclo = 'primaria_baja') {
  const base = familiaDeArea(area)
  const familia = base === 'artes' && !ES_MUSICAL.test(String(area ?? '')) ? 'plastica' : base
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
 * La geografía de Bolivia, que es el asunto con más temas de toda Primaria:
 * 306 de Ciencias Sociales hablan de departamentos, regiones o límites.
 *
 * Se apoya en el mapa porque es el material propio del área: un listado de
 * nueve nombres no enseña dónde está cada uno, y «señala Santa Cruz» sólo se
 * puede preguntar sobre un dibujo.
 */
// Un rasgo por departamento, de los que un niño de Primaria reconoce y puede
// comprobar en su texto: la capital cuando se llama distinto, y si no, aquello
// por lo que el departamento es conocido.
const RASGOS_DEPARTAMENTO = [
  ['Pando', 'Cobija, su capital, en la frontera norte'],
  ['Beni', 'Trinidad, su capital, entre llanuras y ríos'],
  ['Chuquisaca', 'Sucre, la capital de Bolivia'],
  ['Potosí', 'el Cerro Rico y el salar de Uyuni'],
  ['Oruro', 'su Carnaval, Patrimonio de la Humanidad'],
  ['La Paz', 'la sede de gobierno y el lago Titicaca'],
  ['Santa Cruz', 'el departamento más extenso del país'],
  ['Cochabamba', 'el Cristo de la Concordia'],
  ['Tarija', 'los viñedos y el extremo sur'],
]

function dinamicasDeGeografia(ctx) {
  const { rnd } = ctx
  const deps = Object.values(DEPARTAMENTOS)
  // De norte a sur: en el mapa la y crece hacia abajo, que es hacia el sur.
  const norteASur = [...deps].sort((a, b) => a.centro[1] - b.centro[1])

  return {
    senalar: {
      tipo: 'senalar',
      consigna: 'Escribe el número de cada departamento en su casilla del mapa.',
      diagrama: 'mapaBolivia',
      opcionesDiagrama: { nombresVisibles: false },
    },
    unir: {
      tipo: 'unir',
      // NO se une con la capital a secas: en cinco de los nueve el
      // departamento y su capital se llaman igual, y el mismo nombre en las
      // dos columnas parece un error de la hoja. Se une con lo que de verdad
      // lo distingue, y la capital entra ahí cuando su nombre es otro.
      consigna: 'Une cada departamento con lo que le corresponde.',
      pares: tomar(RASGOS_DEPARTAMENTO, 5, rnd).map(([a, b]) => ({
        izq: { texto: a },
        der: { texto: b },
      })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo los departamentos del ALTIPLANO.',
      items: barajar(
        deps.map((d) => ({ texto: d.nombre, ok: d.region === 'altiplano' })),
        rnd,
      ),
    },
    colorear: {
      tipo: 'colorear',
      consigna: 'Colorea cada departamento según la región donde está.',
      clave: [
        { color: 'rojo', regla: 'si está en el ALTIPLANO' },
        { color: 'verde', regla: 'si está en el VALLE' },
        { color: 'amarillo', regla: 'si está en el LLANO' },
      ],
      celdas: deps.map((d) => ({
        texto: d.nombre,
        color: { altiplano: 'rojo', valle: 'verde', llano: 'amarillo' }[d.region],
      })),
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena estos departamentos de NORTE a SUR: escribe 1, 2, 3 y 4.',
      elementos: tomar(norteASur, 4, rnd)
        .sort((a, b) => a.centro[1] - b.centro[1])
        .map((d, i) => ({ texto: d.nombre, valor: i + 1 })),
    },
    opcion: {
      tipo: 'opcion',
      consigna: 'Encierra el inciso correcto.',
      preguntas: [
        {
          texto: 'Bolivia tiene…',
          opciones: ['siete departamentos', 'nueve departamentos', 'doce departamentos'],
          correcta: 1,
        },
        {
          texto: 'El departamento más al norte es…',
          opciones: ['Pando', 'Tarija', 'Oruro'],
          correcta: 0,
        },
        {
          texto: 'La capital de Chuquisaca es…',
          opciones: ['Potosí', 'Sucre', 'Tarija'],
          correcta: 1,
        },
        {
          texto: 'Santa Cruz, Beni y Pando están en…',
          opciones: ['el altiplano', 'el valle', 'el llano'],
          correcta: 2,
        },
      ],
    },
    marcar: {
      tipo: 'marcar',
      consigna: 'En cada fila, marca con una X el que no corresponde al grupo.',
      filas: [
        [['La Paz'], ['Oruro'], ['Potosí'], ['Beni', true]],
        [['Cobija'], ['Trinidad'], ['Sucre'], ['Bolivia', true]],
        [['altiplano'], ['valle'], ['llano'], ['océano', true]],
        [['Pando'], ['Beni'], ['Santa Cruz'], ['Cusco', true]],
      ].map((fila) => ({
        items: fila.map(([texto, intruso]) => ({ texto, intruso: Boolean(intruso) })),
      })),
    },
  }
}

/**
 * El color, que es el asunto más repetido de Artes Plásticas (nueve temas lo
 * nombran en el título) y el único del área que tiene un dibujo canónico: el
 * círculo cromático. Se apoya en él porque una hoja que sólo escribe «rojo +
 * amarillo = naranja» no enseña a ver el color; el círculo sí, y además se
 * colorea.
 */
function dinamicasDeColor(ctx) {
  const { rnd } = ctx
  return {
    senalar: {
      tipo: 'senalar',
      consigna:
        'Los colores primarios ya están escritos. Escribe el número de cada color secundario en su casilla.',
      diagrama: 'circuloCromatico',
    },
    unir: {
      tipo: 'unir',
      consigna: 'Une cada mezcla con el color que sale.',
      pares: tomar(
        [
          ['rojo + amarillo', 'naranja'],
          ['azul + amarillo', 'verde'],
          ['rojo + azul', 'violeta'],
          ['blanco + rojo', 'rosado'],
          ['negro + blanco', 'gris'],
          ['rojo + verde', 'café'],
        ],
        5,
        rnd,
      ).map(([a, b]) => ({ izq: { texto: a }, der: { texto: b } })),
    },
    encerrar: {
      tipo: 'encerrar',
      consigna: 'Encierra en un círculo los colores PRIMARIOS.',
      items: barajar(
        [
          { texto: 'rojo', ok: true },
          { texto: 'amarillo', ok: true },
          { texto: 'azul', ok: true },
          { texto: 'naranja', ok: false },
          { texto: 'verde', ok: false },
          { texto: 'violeta', ok: false },
          { texto: 'café', ok: false },
          { texto: 'rosado', ok: false },
        ],
        rnd,
      ),
    },
    colorear: {
      tipo: 'colorear',
      // Las reglas tienen que EXCLUIRSE entre sí. La primera versión mezclaba
      // temperatura con origen —«cálido» y «primario» a la vez—, y entonces el
      // rojo admitía dos colores: una hoja que el maestro no puede corregir.
      consigna: 'Colorea cada nombre según el tipo de color que sea.',
      clave: [
        { color: 'rojo', regla: 'si es PRIMARIO' },
        { color: 'azul', regla: 'si es SECUNDARIO' },
        { color: 'verde', regla: 'si sale de mezclar con BLANCO o NEGRO' },
      ],
      celdas: [
        { texto: 'rojo', color: 'rojo' },
        { texto: 'azul', color: 'rojo' },
        { texto: 'amarillo', color: 'rojo' },
        { texto: 'naranja', color: 'azul' },
        { texto: 'verde', color: 'azul' },
        { texto: 'violeta', color: 'azul' },
        { texto: 'rosado', color: 'verde' },
        { texto: 'celeste', color: 'verde' },
        { texto: 'gris', color: 'verde' },
      ],
    },
    ordenar: {
      tipo: 'ordenar',
      consigna: 'Ordena los pasos para obtener el color naranja: escribe 1, 2, 3 y 4.',
      elementos: [
        { texto: 'pongo un poco de rojo en el plato', valor: 1 },
        { texto: 'agrego amarillo', valor: 2 },
        { texto: 'mezclo con el pincel', valor: 3 },
        { texto: 'pruebo el color en una hoja', valor: 4 },
      ],
    },
    opcion: {
      tipo: 'opcion',
      consigna: 'Encierra el inciso correcto.',
      preguntas: [
        {
          texto: 'Los colores primarios son…',
          opciones: ['rojo, amarillo y azul', 'verde, café y gris', 'blanco y negro'],
          correcta: 0,
        },
        {
          texto: 'Un color secundario sale de mezclar…',
          opciones: ['un color con agua', 'dos colores primarios', 'tres colores iguales'],
          correcta: 1,
        },
        {
          texto: 'En el círculo cromático, el verde está entre…',
          opciones: ['el rojo y el azul', 'el amarillo y el azul', 'el rojo y el amarillo'],
          correcta: 1,
        },
        {
          texto: 'Si a un color le agrego blanco, el color queda…',
          opciones: ['más claro', 'más oscuro', 'igual'],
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
  // ── Artes Plásticas y Visuales ───────────────────────────────────────────
  dibujo: {
    pares: [
      ['el punto', 'marca un lugar'],
      ['la línea', 'une dos puntos'],
      ['el contorno', 'la orilla de la figura'],
      ['la silueta', 'la figura rellena, como una sombra'],
      ['el dintorno', 'lo que va dentro de la figura'],
      ['el boceto', 'el primer trazo suave a lápiz'],
    ],
    consignaUnir: 'Une cada elemento del dibujo con lo que significa.',
    consignaEncerrar: 'Encierra en un círculo lo que sirve para DIBUJAR.',
    encerrar: [
      { texto: 'lápiz', ok: true },
      { texto: 'goma de borrar', ok: true },
      { texto: 'hoja blanca', ok: true },
      { texto: 'carboncillo', ok: true },
      { texto: 'martillo', ok: false },
      { texto: 'cuchara', ok: false },
      { texto: 'olla', ok: false },
      { texto: 'serrucho', ok: false },
    ],
    consignaColorear: 'Colorea cada palabra según lo que sea.',
    clave: [
      { color: 'rojo', regla: 'si es una LÍNEA' },
      { color: 'azul', regla: 'si es una FIGURA' },
      { color: 'verde', regla: 'si es un MATERIAL' },
    ],
    celdas: [
      { texto: 'recta', color: 'rojo' },
      { texto: 'curva', color: 'rojo' },
      { texto: 'ondulada', color: 'rojo' },
      { texto: 'círculo', color: 'azul' },
      { texto: 'cuadrado', color: 'azul' },
      { texto: 'triángulo', color: 'azul' },
      { texto: 'lápiz', color: 'verde' },
      { texto: 'papel', color: 'verde' },
      { texto: 'goma', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para dibujar lo que observas: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'observo con calma el objeto', valor: 1 },
      { texto: 'trazo el boceto suave', valor: 2 },
      { texto: 'marco el contorno', valor: 3 },
      { texto: 'borro las líneas de guía', valor: 4 },
    ],
    marcar: [
      [['lápiz'], ['goma'], ['regla'], ['tenedor', true]],
      [['punto'], ['línea'], ['contorno'], ['ruido', true]],
      [['rostro'], ['mano'], ['pie'], ['nube', true]],
      [['boceto'], ['trazo'], ['dibujo'], ['receta', true]],
    ],
  },
  geometrico: {
    pares: [
      ['la regla', 'trazar líneas rectas'],
      ['la escuadra', 'trazar líneas perpendiculares'],
      ['el compás', 'trazar circunferencias'],
      ['el transportador', 'medir ángulos'],
      ['el lápiz duro', 'trazar líneas finas'],
      ['la plantilla', 'repetir la misma forma'],
    ],
    consignaUnir: 'Une cada instrumento con lo que sirve para hacer.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace en un trazado LIMPIO.',
    encerrar: [
      { texto: 'apoyar bien la regla', ok: true },
      { texto: 'sacar punta al lápiz', ok: true },
      { texto: 'medir antes de trazar', ok: true },
      { texto: 'trazar de una sola pasada', ok: true },
      { texto: 'apretar hasta romper la hoja', ok: false },
      { texto: 'trazar a pulso', ok: false },
      { texto: 'borrar con el dedo', ok: false },
      { texto: 'doblar la hoja para marcar', ok: false },
    ],
    consignaColorear: 'Colorea cada palabra según lo que se traza o se mide.',
    clave: [
      { color: 'rojo', regla: 'si tiene que ver con el ÁNGULO' },
      { color: 'azul', regla: 'si tiene que ver con la RECTA' },
      { color: 'verde', regla: 'si tiene que ver con el CÍRCULO' },
    ],
    celdas: [
      { texto: 'transportador', color: 'rojo' },
      { texto: 'ángulo recto', color: 'rojo' },
      { texto: 'ángulo agudo', color: 'rojo' },
      { texto: 'regla', color: 'azul' },
      { texto: 'escuadra', color: 'azul' },
      { texto: 'línea vertical', color: 'azul' },
      { texto: 'compás', color: 'verde' },
      { texto: 'circunferencia', color: 'verde' },
      { texto: 'radio', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para trazar un círculo con el compás: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'marco el centro con un punto', valor: 1 },
      { texto: 'abro el compás a la medida del radio', valor: 2 },
      { texto: 'apoyo la punta en el centro', valor: 3 },
      { texto: 'giro sin mover la punta', valor: 4 },
    ],
    marcar: [
      [['regla'], ['escuadra'], ['compás'], ['cuchillo', true]],
      [['ángulo recto'], ['ángulo agudo'], ['ángulo obtuso'], ['ángulo redondo', true]],
      [['triángulo'], ['cuadrado'], ['rombo'], ['nube', true]],
      [['trazar'], ['medir'], ['marcar'], ['cantar', true]],
    ],
  },
  luzsombra: {
    pares: [
      ['el liso', 'el gris parejo, sin rayas'],
      ['el achurado', 'muchas rayas paralelas'],
      ['el puntillismo', 'muchos puntitos juntos'],
      ['el circulismo', 'muchos circulitos pequeños'],
      ['el difuminado', 'el gris frotado hasta suavizarlo'],
      ['el garabateado', 'rayas sueltas en todas las direcciones'],
    ],
    consignaUnir: 'Une cada técnica de sombreado con la marca que deja.',
    consignaEncerrar: 'Si la luz viene de la IZQUIERDA, encierra lo que ocurre.',
    encerrar: [
      { texto: 'la sombra cae a la derecha', ok: true },
      { texto: 'el lado izquierdo se ve más claro', ok: true },
      { texto: 'el lado derecho se ve más oscuro', ok: true },
      { texto: 'hay una sombra sobre la mesa', ok: true },
      { texto: 'la sombra cae a la izquierda', ok: false },
      { texto: 'todo se ve igual de claro', ok: false },
      { texto: 'no hay ninguna sombra', ok: false },
      { texto: 'el objeto brilla por detrás', ok: false },
    ],
    consignaColorear: 'Colorea cada parte del objeto según le dé la luz.',
    clave: [
      { color: 'rojo', regla: 'si es LUZ' },
      { color: 'azul', regla: 'si es SOMBRA' },
      { color: 'verde', regla: 'si es MEDIO TONO' },
    ],
    celdas: [
      { texto: 'el lado del sol', color: 'rojo' },
      { texto: 'el brillo', color: 'rojo' },
      { texto: 'lo más claro', color: 'rojo' },
      { texto: 'el lado de atrás', color: 'azul' },
      { texto: 'la sombra en la mesa', color: 'azul' },
      { texto: 'lo más oscuro', color: 'azul' },
      { texto: 'el borde entre los dos', color: 'verde' },
      { texto: 'el gris suave', color: 'verde' },
      { texto: 'ni claro ni oscuro', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para sombrear una fruta: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'miro de dónde viene la luz', valor: 1 },
      { texto: 'dejo en blanco la parte iluminada', valor: 2 },
      { texto: 'sombreo el lado contrario', valor: 3 },
      { texto: 'difumino el borde entre los dos', valor: 4 },
    ],
    marcar: [
      [['liso'], ['achurado'], ['puntillismo'], ['cantado', true]],
      [['luz'], ['sombra'], ['brillo'], ['ruido', true]],
      [['lápiz 2B'], ['carboncillo'], ['difumino'], ['tijera', true]],
      [['claro'], ['oscuro'], ['medio tono'], ['salado', true]],
    ],
  },
  modelado: {
    pares: [
      ['la plastilina', 'se amasa con las manos y no se seca'],
      ['la arcilla', 'se endurece al secarse'],
      ['la greda', 'se saca de la tierra del lugar'],
      ['el papel maché', 'se hace con papel y engrudo'],
      ['el jabón', 'se talla con un palito'],
      ['la masa', 'se prepara con harina y agua'],
    ],
    consignaUnir: 'Une cada material con lo que lo caracteriza.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace ANTES de modelar.',
    encerrar: [
      { texto: 'amasar hasta ablandar', ok: true },
      { texto: 'cubrir la mesa', ok: true },
      { texto: 'tener agua cerca', ok: true },
      { texto: 'pensar la forma', ok: true },
      { texto: 'mojar hasta que chorree', ok: false },
      { texto: 'comer la masa', ok: false },
      { texto: 'dejarla al sol todo el día', ok: false },
      { texto: 'modelar con las manos sucias', ok: false },
    ],
    consignaColorear: 'Colorea cada material según cómo se trabaja.',
    clave: [
      { color: 'rojo', regla: 'si SE AMASA' },
      { color: 'azul', regla: 'si SE TALLA' },
      { color: 'verde', regla: 'si SE PEGA' },
    ],
    celdas: [
      { texto: 'plastilina', color: 'rojo' },
      { texto: 'greda', color: 'rojo' },
      { texto: 'masa', color: 'rojo' },
      { texto: 'jabón', color: 'azul' },
      { texto: 'vela', color: 'azul' },
      { texto: 'tiza', color: 'azul' },
      { texto: 'papel maché', color: 'verde' },
      { texto: 'cartón y goma', color: 'verde' },
      { texto: 'palitos y goma', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para modelar una llamita: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'amaso hasta que se ablande', valor: 1 },
      { texto: 'formo el cuerpo', valor: 2 },
      { texto: 'pongo las patas y el cuello', valor: 3 },
      { texto: 'la dejo secar sin moverla', valor: 4 },
    ],
    marcar: [
      [['plastilina'], ['arcilla'], ['greda'], ['azúcar', true]],
      [['amasar'], ['tallar'], ['pegar'], ['leer', true]],
      [['escultura'], ['maqueta'], ['figura'], ['canción', true]],
      [['llama'], ['vasija'], ['cóndor'], ['teclado', true]],
    ],
  },
  pintura: {
    pares: [
      ['la témpera', 'se aclara con agua y cubre bien'],
      ['el acrílico', 'seca rápido y ya no se borra'],
      ['la acuarela', 'deja ver el papel por debajo'],
      ['el pincel grueso', 'pintar el fondo'],
      ['el pincel fino', 'pintar los detalles'],
      ['el bodegón', 'pintar frutas y vasijas sobre la mesa'],
    ],
    consignaUnir: 'Une cada palabra de la pintura con lo que le corresponde.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace AL TERMINAR de pintar.',
    encerrar: [
      { texto: 'lavar los pinceles', ok: true },
      { texto: 'tapar los frascos', ok: true },
      { texto: 'secar el pincel', ok: true },
      { texto: 'guardar todo en su lugar', ok: true },
      { texto: 'dejar el pincel parado en el agua', ok: false },
      { texto: 'botar la pintura al piso', ok: false },
      { texto: 'guardar el pincel con pintura', ok: false },
      { texto: 'limpiarse en la ropa', ok: false },
    ],
    consignaColorear: 'Colorea cada color según su temperatura.',
    clave: [
      { color: 'rojo', regla: 'si es un color CÁLIDO' },
      { color: 'azul', regla: 'si es un color FRÍO' },
      { color: 'verde', regla: 'si es un color NEUTRO' },
    ],
    celdas: [
      { texto: 'rojo', color: 'rojo' },
      { texto: 'naranja', color: 'rojo' },
      { texto: 'amarillo', color: 'rojo' },
      { texto: 'azul', color: 'azul' },
      { texto: 'verde', color: 'azul' },
      { texto: 'violeta', color: 'azul' },
      { texto: 'gris', color: 'verde' },
      { texto: 'café', color: 'verde' },
      { texto: 'blanco', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para pintar un paisaje: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'preparo el papel y la pintura', valor: 1 },
      { texto: 'pinto el cielo y el fondo', valor: 2 },
      { texto: 'pinto los cerros y los árboles', valor: 3 },
      { texto: 'pongo los detalles al final', valor: 4 },
    ],
    marcar: [
      [['témpera'], ['acrílico'], ['acuarela'], ['harina', true]],
      [['pincel'], ['paleta'], ['frasco'], ['martillo', true]],
      [['cielo'], ['cerro'], ['árbol'], ['teclado', true]],
      [['rojo'], ['azul'], ['amarillo'], ['dulce', true]],
    ],
  },
  manualidades: {
    pares: [
      ['el collage', 'recortes de papel y de revistas'],
      ['el origami', 'una hoja cuadrada doblada'],
      ['el trenzado', 'fibras de paja o de lana'],
      ['la maqueta', 'cartón y cajas en desuso'],
      ['el móvil', 'hilos y palitos que cuelgan'],
      ['el reciclado', 'botellas y tapas usadas'],
    ],
    consignaUnir: 'Une cada trabajo con el material del que se hace.',
    consignaEncerrar: 'Encierra en un círculo lo que SÍ se puede reusar para una manualidad.',
    encerrar: [
      { texto: 'botellas plásticas', ok: true },
      { texto: 'cajas de cartón', ok: true },
      { texto: 'tapas de colores', ok: true },
      { texto: 'retazos de tela', ok: true },
      { texto: 'pilas usadas', ok: false },
      { texto: 'vidrios rotos', ok: false },
      { texto: 'jeringas', ok: false },
      { texto: 'envases de veneno', ok: false },
    ],
    consignaColorear: 'Colorea cada material según de qué está hecho.',
    clave: [
      { color: 'rojo', regla: 'si es PAPEL' },
      { color: 'azul', regla: 'si es TELA O FIBRA' },
      { color: 'verde', regla: 'si es PLÁSTICO' },
    ],
    celdas: [
      { texto: 'revista vieja', color: 'rojo' },
      { texto: 'caja de cartón', color: 'rojo' },
      { texto: 'periódico', color: 'rojo' },
      { texto: 'retazo de tela', color: 'azul' },
      { texto: 'lana', color: 'azul' },
      { texto: 'paja', color: 'azul' },
      { texto: 'botella', color: 'verde' },
      { texto: 'tapitas', color: 'verde' },
      { texto: 'bolsa', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para hacer un collage: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'elijo el tema de mi collage', valor: 1 },
      { texto: 'busco y recorto las figuras', valor: 2 },
      { texto: 'las acomodo sin pegar todavía', valor: 3 },
      { texto: 'pego y dejo secar', valor: 4 },
    ],
    marcar: [
      [['recortar'], ['pegar'], ['doblar'], ['hervir', true]],
      [['tijera'], ['goma'], ['regla'], ['cuchara', true]],
      [['botella'], ['caja'], ['tapita'], ['vidrio roto', true]],
      [['collage'], ['origami'], ['maqueta'], ['dictado', true]],
    ],
  },
  culturas: {
    pares: [
      ['Tiwanaku', 'la Puerta del Sol, tallada en piedra'],
      ['los aymaras', 'los tejidos con figuras escalonadas'],
      ['los quechuas', 'las vasijas y los queros'],
      ['los guaraníes', 'las máscaras y la cerámica pintada'],
      ['los pictogramas', 'las figuras pintadas sobre la roca'],
      ['los petroglifos', 'las figuras talladas en la roca'],
    ],
    consignaUnir: 'Une cada pueblo o palabra con lo que le corresponde.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace al visitar un sitio con arte rupestre.',
    encerrar: [
      { texto: 'mirar sin tocar', ok: true },
      { texto: 'tomar fotografías', ok: true },
      { texto: 'avisar al guía si veo un daño', ok: true },
      { texto: 'caminar por el sendero', ok: true },
      { texto: 'rayar encima', ok: false },
      { texto: 'llevarme un pedazo de piedra', ok: false },
      { texto: 'escribir mi nombre', ok: false },
      { texto: 'romper la señalización', ok: false },
    ],
    consignaColorear: 'Colorea cada pieza según el material del que está hecha.',
    clave: [
      { color: 'rojo', regla: 'si es TEJIDO' },
      { color: 'azul', regla: 'si es CERÁMICA' },
      { color: 'verde', regla: 'si es PIEDRA' },
    ],
    celdas: [
      { texto: 'aguayo', color: 'rojo' },
      { texto: 'chuspa', color: 'rojo' },
      { texto: 'poncho', color: 'rojo' },
      { texto: 'quero', color: 'azul' },
      { texto: 'vasija', color: 'azul' },
      { texto: 'plato de barro', color: 'azul' },
      { texto: 'Puerta del Sol', color: 'verde' },
      { texto: 'monolito', color: 'verde' },
      { texto: 'petroglifo', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para estudiar una pieza de arte de nuestros pueblos: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'la observo con calma', valor: 1 },
      { texto: 'describo sus formas y colores', valor: 2 },
      { texto: 'averiguo de qué pueblo viene', valor: 3 },
      { texto: 'la dibujo en mi cuaderno', valor: 4 },
    ],
    marcar: [
      [['aguayo'], ['poncho'], ['chuspa'], ['celular', true]],
      [['Tiwanaku'], ['Samaipata'], ['Copacabana'], ['el supermercado', true]],
      [['pictograma'], ['petroglifo'], ['mural'], ['mensaje de texto', true]],
      [['arcilla'], ['piedra'], ['lana'], ['plástico', true]],
    ],
  },
  // ── Técnica Tecnológica ──────────────────────────────────────────────────
  computadora: {
    pares: [
      ['el monitor', 'muestra lo que la computadora hace'],
      ['el teclado', 'sirve para escribir'],
      ['el mouse', 'mueve el puntero en la pantalla'],
      ['el CPU', 'es donde la computadora piensa'],
      ['los parlantes', 'dejan escuchar el sonido'],
      ['la cámara', 'permite verse en una videollamada'],
    ],
    consignaUnir: 'Une cada parte de la computadora con lo que hace.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace para CUIDAR la computadora.',
    encerrar: [
      { texto: 'apagarla desde el menú', ok: true },
      { texto: 'limpiar el polvo', ok: true },
      { texto: 'usarla con las manos limpias', ok: true },
      { texto: 'taparla al terminar', ok: true },
      { texto: 'comer sobre el teclado', ok: false },
      { texto: 'jalar los cables', ok: false },
      { texto: 'mojar la pantalla', ok: false },
      { texto: 'apagarla desenchufándola', ok: false },
    ],
    consignaColorear: 'Colorea cada parte según para qué sirve.',
    clave: [
      { color: 'rojo', regla: 'si sirve para METER información' },
      { color: 'azul', regla: 'si sirve para SACAR información' },
      { color: 'verde', regla: 'si va DENTRO de la máquina' },
    ],
    celdas: [
      { texto: 'teclado', color: 'rojo' },
      { texto: 'mouse', color: 'rojo' },
      { texto: 'micrófono', color: 'rojo' },
      { texto: 'monitor', color: 'azul' },
      { texto: 'parlantes', color: 'azul' },
      { texto: 'impresora', color: 'azul' },
      { texto: 'CPU', color: 'verde' },
      { texto: 'memoria', color: 'verde' },
      { texto: 'disco duro', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para usar la computadora: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'reviso que esté enchufada', valor: 1 },
      { texto: 'enciendo el CPU', valor: 2 },
      { texto: 'espero a que aparezca la pantalla', valor: 3 },
      { texto: 'al terminar, la apago desde el menú', valor: 4 },
    ],
    marcar: [
      [['teclado'], ['mouse'], ['monitor'], ['cuchara', true]],
      [['encender'], ['escribir'], ['guardar'], ['hervir', true]],
      [['celular'], ['radio'], ['televisión'], ['ladrillo', true]],
      [['pantalla'], ['parlante'], ['cámara'], ['sartén', true]],
    ],
  },
  programas: {
    pares: [
      ['Word', 'escribir un texto'],
      ['Excel', 'hacer cuentas en una tabla'],
      ['PowerPoint', 'preparar una exposición'],
      ['Paint', 'dibujar y pintar'],
      ['Scratch', 'programar por bloques'],
      ['Canva', 'diseñar un afiche'],
    ],
    consignaUnir: 'Une cada programa con lo que sirve para hacer.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace ANTES de cerrar un programa.',
    encerrar: [
      { texto: 'guardar el archivo', ok: true },
      { texto: 'ponerle un nombre', ok: true },
      { texto: 'revisar lo escrito', ok: true },
      { texto: 'elegir dónde guardarlo', ok: true },
      { texto: 'cerrar sin guardar', ok: false },
      { texto: 'apagar de golpe', ok: false },
      { texto: 'borrar todo', ok: false },
      { texto: 'desenchufar la máquina', ok: false },
    ],
    consignaColorear: 'Colorea cada palabra según para qué sirve el programa.',
    clave: [
      { color: 'rojo', regla: 'si es para ESCRIBIR' },
      { color: 'azul', regla: 'si es para CALCULAR' },
      { color: 'verde', regla: 'si es para DIBUJAR' },
    ],
    celdas: [
      { texto: 'Word', color: 'rojo' },
      { texto: 'procesador de textos', color: 'rojo' },
      { texto: 'una carta', color: 'rojo' },
      { texto: 'Excel', color: 'azul' },
      { texto: 'hoja de cálculo', color: 'azul' },
      { texto: 'suma de celdas', color: 'azul' },
      { texto: 'Paint', color: 'verde' },
      { texto: 'pincel', color: 'verde' },
      { texto: 'balde de pintura', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para guardar tu trabajo: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'hago clic en Archivo', valor: 1 },
      { texto: 'elijo Guardar como', valor: 2 },
      { texto: 'escribo el nombre del archivo', valor: 3 },
      { texto: 'elijo la carpeta y acepto', valor: 4 },
    ],
    marcar: [
      [['Word'], ['Excel'], ['Paint'], ['tenedor', true]],
      [['guardar'], ['abrir'], ['imprimir'], ['freír', true]],
      [['negrita'], ['cursiva'], ['subrayado'], ['salado', true]],
      [['celda'], ['fila'], ['columna'], ['pierna', true]],
    ],
  },
  internet: {
    pares: [
      ['el navegador', 'abre las páginas de internet'],
      ['el buscador', 'encuentra lo que se le pregunta'],
      ['el correo electrónico', 'manda mensajes con archivos'],
      ['la nube', 'guarda archivos fuera de la computadora'],
      ['la videollamada', 'permite verse y hablar a distancia'],
      ['el blog', 'publica lo que uno escribe'],
    ],
    consignaUnir: 'Une cada servicio de internet con lo que hace.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace para BUSCAR BIEN en internet.',
    encerrar: [
      { texto: 'escribir palabras claras', ok: true },
      { texto: 'mirar de dónde viene la página', ok: true },
      { texto: 'comparar dos páginas', ok: true },
      { texto: 'preguntar al maestro si dudo', ok: true },
      { texto: 'creer lo primero que sale', ok: false },
      { texto: 'copiar sin leer', ok: false },
      { texto: 'entrar a cualquier enlace', ok: false },
      { texto: 'dar mis datos para seguir', ok: false },
    ],
    consignaColorear: 'Colorea cada cosa según para qué la uso.',
    clave: [
      { color: 'rojo', regla: 'si es para BUSCAR' },
      { color: 'azul', regla: 'si es para COMUNICARME' },
      { color: 'verde', regla: 'si es para GUARDAR' },
    ],
    celdas: [
      { texto: 'buscador', color: 'rojo' },
      { texto: 'una pregunta', color: 'rojo' },
      { texto: 'enciclopedia en línea', color: 'rojo' },
      { texto: 'correo', color: 'azul' },
      { texto: 'videollamada', color: 'azul' },
      { texto: 'mensaje', color: 'azul' },
      { texto: 'la nube', color: 'verde' },
      { texto: 'carpeta en línea', color: 'verde' },
      { texto: 'copia de respaldo', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para enviar un correo: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'entro a mi cuenta', valor: 1 },
      { texto: 'escribo la dirección de quien lo recibe', valor: 2 },
      { texto: 'escribo el asunto y el mensaje', valor: 3 },
      { texto: 'reviso y envío', valor: 4 },
    ],
    marcar: [
      [['Google'], ['Firefox'], ['Chrome'], ['martillo', true]],
      [['correo'], ['videollamada'], ['mensaje'], ['sartén', true]],
      [['buscar'], ['enviar'], ['descargar'], ['masticar', true]],
      [['página'], ['enlace'], ['dirección'], ['cuchara', true]],
    ],
  },
  seguridad: {
    pares: [
      ['la contraseña', 'no se le presta a nadie'],
      ['el antivirus', 'revisa y limpia la computadora'],
      ['el cortafuegos', 'bloquea lo que quiere entrar'],
      ['la copia de seguridad', 'salva el trabajo si algo falla'],
      ['un desconocido en línea', 'no se acepta ni se le contesta'],
      ['una foto mía', 'no se publica sin permiso'],
    ],
    consignaUnir: 'Une cada cosa con lo que hay que hacer con ella.',
    consignaEncerrar: 'Si alguien te escribe cosas feas por internet, encierra lo que debes hacer.',
    encerrar: [
      { texto: 'avisar a un adulto de confianza', ok: true },
      { texto: 'guardar la conversación', ok: true },
      { texto: 'no contestar', ok: true },
      { texto: 'bloquear a esa persona', ok: true },
      { texto: 'contestarle peor', ok: false },
      { texto: 'darle mi dirección', ok: false },
      { texto: 'quedarme callado y aguantar', ok: false },
      { texto: 'borrar todo sin avisar', ok: false },
    ],
    consignaColorear: 'Colorea cada situación según lo que corresponde hacer.',
    clave: [
      { color: 'rojo', regla: 'si es SEGURO' },
      { color: 'azul', regla: 'si es PELIGROSO' },
      { color: 'verde', regla: 'si hay que AVISAR A UN ADULTO' },
    ],
    celdas: [
      { texto: 'usar una clave larga', color: 'rojo' },
      { texto: 'cerrar la sesión', color: 'rojo' },
      { texto: 'tener antivirus', color: 'rojo' },
      { texto: 'dar mi dirección', color: 'azul' },
      { texto: 'abrir un archivo raro', color: 'azul' },
      { texto: 'prestar mi clave', color: 'azul' },
      { texto: 'me piden fotos', color: 'verde' },
      { texto: 'un desconocido me escribe', color: 'verde' },
      { texto: 'me insultan en el grupo', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para crear una contraseña segura: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'pienso una frase que sólo yo sé', valor: 1 },
      { texto: 'cambio algunas letras por números', valor: 2 },
      { texto: 'reviso que sea larga', valor: 3 },
      { texto: 'no se la cuento a nadie', valor: 4 },
    ],
    marcar: [
      [['contraseña'], ['antivirus'], ['candado'], ['cuchara', true]],
      [['avisar'], ['bloquear'], ['denunciar'], ['callarme', true]],
      [['mi dirección'], ['mi colegio'], ['mi teléfono'], ['mi color favorito', true]],
      [['virus'], ['troyano'], ['gusano'], ['arcoíris', true]],
    ],
  },
  robotica: {
    pares: [
      ['el motor', 'hace girar las ruedas'],
      ['el LED', 'se enciende y da luz'],
      ['el sensor', 'se da cuenta de lo que pasa afuera'],
      ['la pila', 'entrega la energía'],
      ['el cable', 'lleva la corriente de una parte a otra'],
      ['la placa', 'ordena lo que hace cada parte'],
    ],
    consignaUnir: 'Une cada componente del robot con lo que hace.',
    consignaEncerrar: 'Encierra en un círculo lo que necesita un robot móvil para andar.',
    encerrar: [
      { texto: 'una fuente de energía', ok: true },
      { texto: 'un motor', ok: true },
      { texto: 'ruedas', ok: true },
      { texto: 'una base o chasis', ok: true },
      { texto: 'una regla', ok: false },
      { texto: 'un cuaderno', ok: false },
      { texto: 'una taza', ok: false },
      { texto: 'un espejo', ok: false },
    ],
    consignaColorear: 'Colorea cada pieza según lo que aporta al robot.',
    clave: [
      { color: 'rojo', regla: 'si da ENERGÍA' },
      { color: 'azul', regla: 'si da MOVIMIENTO' },
      { color: 'verde', regla: 'si lleva una SEÑAL' },
    ],
    celdas: [
      { texto: 'pila', color: 'rojo' },
      { texto: 'batería', color: 'rojo' },
      { texto: 'panel solar', color: 'rojo' },
      { texto: 'motor', color: 'azul' },
      { texto: 'rueda', color: 'azul' },
      { texto: 'engranaje', color: 'azul' },
      { texto: 'sensor', color: 'verde' },
      { texto: 'LED', color: 'verde' },
      { texto: 'cable de datos', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para armar tu robot: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'dibujo el plano', valor: 1 },
      { texto: 'junto los materiales', valor: 2 },
      { texto: 'armo la base y el motor', valor: 3 },
      { texto: 'lo pruebo y corrijo', valor: 4 },
    ],
    marcar: [
      [['motor'], ['pila'], ['cable'], ['azúcar', true]],
      [['avanzar'], ['girar'], ['detenerse'], ['dormir', true]],
      [['sensor'], ['LED'], ['botón'], ['cuchara', true]],
      [['plano'], ['prueba'], ['ajuste'], ['receta', true]],
    ],
  },
  juguetes: {
    pares: [
      ['el trompo', 'madera y cuerda'],
      ['la muñeca de trapo', 'retazos de tela'],
      ['la cometa', 'papel de seda y cañahueca'],
      ['el auto de cajas', 'cartón y tapitas'],
      ['la pelota de trapo', 'medias en desuso'],
      ['el origami', 'una hoja de papel'],
    ],
    consignaUnir: 'Une cada juguete con el material del que se hace.',
    consignaEncerrar: 'Encierra en un círculo lo que hay que cuidar al hacer un juguete.',
    encerrar: [
      { texto: 'usar tijera de punta redonda', ok: true },
      { texto: 'pedir ayuda para cortar', ok: true },
      { texto: 'no llevarse piezas a la boca', ok: true },
      { texto: 'limpiar al terminar', ok: true },
      { texto: 'usar cuchillo a solas', ok: false },
      { texto: 'dejar clavos sueltos', ok: false },
      { texto: 'pegar con fuego', ok: false },
      { texto: 'jugar con la bolsa en la cabeza', ok: false },
    ],
    consignaColorear: 'Colorea cada material según cómo se trabaja.',
    clave: [
      { color: 'rojo', regla: 'si SE DOBLA' },
      { color: 'azul', regla: 'si SE CORTA' },
      { color: 'verde', regla: 'si SE AMARRA' },
    ],
    celdas: [
      { texto: 'papel de origami', color: 'rojo' },
      { texto: 'servilleta', color: 'rojo' },
      { texto: 'hoja cuadrada', color: 'rojo' },
      { texto: 'cartón', color: 'azul' },
      { texto: 'botella', color: 'azul' },
      { texto: 'tela', color: 'azul' },
      { texto: 'cuerda', color: 'verde' },
      { texto: 'lana', color: 'verde' },
      { texto: 'hilo', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para hacer un juguete: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'pienso qué juguete quiero hacer', valor: 1 },
      { texto: 'junto materiales de mi contexto', valor: 2 },
      { texto: 'lo armo por partes', valor: 3 },
      { texto: 'pruebo que funcione', valor: 4 },
    ],
    marcar: [
      [['trompo'], ['cometa'], ['muñeca'], ['licuadora', true]],
      [['papel'], ['cartón'], ['tela'], ['vidrio', true]],
      [['doblar'], ['cortar'], ['amarrar'], ['hervir', true]],
      [['tijera'], ['goma'], ['regla'], ['sartén', true]],
    ],
  },
  alimentos: {
    pares: [
      ['el chuño', 'la papa helada y secada al sol'],
      ['el charque', 'la carne salada y secada'],
      ['la mermelada', 'la fruta cocida con azúcar'],
      ['el deshidratado', 'saca el agua y el alimento dura más'],
      ['el refrigerado', 'el frío retrasa que se eche a perder'],
      ['el envasado', 'el frasco cerrado no deja entrar aire'],
    ],
    consignaUnir: 'Une cada forma de conservar con lo que significa.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace ANTES de manipular alimentos.',
    encerrar: [
      { texto: 'lavarse las manos', ok: true },
      { texto: 'amarrarse el cabello', ok: true },
      { texto: 'limpiar la mesa', ok: true },
      { texto: 'lavar la fruta', ok: true },
      { texto: 'toser sobre la comida', ok: false },
      { texto: 'usar el mismo cuchillo sin lavar', ok: false },
      { texto: 'dejarla destapada al sol', ok: false },
      { texto: 'probar con el dedo', ok: false },
    ],
    consignaColorear: 'Colorea cada alimento según cómo se conserva.',
    clave: [
      { color: 'rojo', regla: 'si SE SECA' },
      { color: 'azul', regla: 'si SE COCINA' },
      { color: 'verde', regla: 'si SE GUARDA EN FRÍO' },
    ],
    celdas: [
      { texto: 'chuño', color: 'rojo' },
      { texto: 'charque', color: 'rojo' },
      { texto: 'hierbas', color: 'rojo' },
      { texto: 'mermelada', color: 'azul' },
      { texto: 'api', color: 'azul' },
      { texto: 'jugo hervido', color: 'azul' },
      { texto: 'leche', color: 'verde' },
      { texto: 'carne fresca', color: 'verde' },
      { texto: 'queso', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para hacer mermelada: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'lavo y pelo la fruta', valor: 1 },
      { texto: 'la corto en trozos', valor: 2 },
      { texto: 'la cuezo con azúcar, revolviendo', valor: 3 },
      { texto: 'la envaso en un frasco limpio', valor: 4 },
    ],
    marcar: [
      [['chuño'], ['charque'], ['mermelada'], ['ladrillo', true]],
      [['lavar'], ['pelar'], ['cocer'], ['pintar', true]],
      [['papa'], ['oca'], ['quinua'], ['plástico', true]],
      [['frasco'], ['olla'], ['cuchillo'], ['teclado', true]],
    ],
  },
  tecnologiaspropias: {
    pares: [
      ['el aguayo', 'cargar al bebé y la carga en la espalda'],
      ['la terraza de cultivo', 'sembrar en la ladera sin perder la tierra'],
      ['el suka kollu', 'proteger el cultivo de la helada con agua'],
      ['el telar', 'tejer la tela hebra por hebra'],
      ['el horno de barro', 'cocer el pan con leña'],
      ['la balsa de totora', 'navegar el lago'],
    ],
    consignaUnir: 'Une cada tecnología de nuestros pueblos con el problema que resuelve.',
    consignaEncerrar: 'Encierra en un círculo lo que hace valiosa una tecnología de los pueblos.',
    encerrar: [
      { texto: 'usa materiales del lugar', ok: true },
      { texto: 'se aprende de los mayores', ok: true },
      { texto: 'no contamina', ok: true },
      { texto: 'resuelve un problema real', ok: true },
      { texto: 'cuesta carísimo', ok: false },
      { texto: 'hay que traerla de lejos', ok: false },
      { texto: 'nadie sabe cómo funciona', ok: false },
      { texto: 'ensucia el río', ok: false },
    ],
    consignaColorear: 'Colorea cada saber según para qué sirve.',
    clave: [
      { color: 'rojo', regla: 'si es de la AGRICULTURA' },
      { color: 'azul', regla: 'si es TEXTIL' },
      { color: 'verde', regla: 'si es del ALIMENTO' },
    ],
    celdas: [
      { texto: 'terraza', color: 'rojo' },
      { texto: 'suka kollu', color: 'rojo' },
      { texto: 'chaquitaclla', color: 'rojo' },
      { texto: 'telar', color: 'azul' },
      { texto: 'aguayo', color: 'azul' },
      { texto: 'lana hilada', color: 'azul' },
      { texto: 'horno de barro', color: 'verde' },
      { texto: 'chuño', color: 'verde' },
      { texto: 'tostado de quinua', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para aprender una técnica de tu comunidad: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'pregunto a quien la sabe', valor: 1 },
      { texto: 'observo cómo lo hace', valor: 2 },
      { texto: 'practico con su guía', valor: 3 },
      { texto: 'se la enseño a otro', valor: 4 },
    ],
    marcar: [
      [['aguayo'], ['poncho'], ['chuspa'], ['celular', true]],
      [['terraza'], ['camellón'], ['canal'], ['ascensor', true]],
      [['barro'], ['totora'], ['lana'], ['plástico', true]],
      [['la abuela'], ['el abuelo'], ['el sabio'], ['el robot', true]],
    ],
  },
  herramientas: {
    pares: [
      ['el martillo', 'clavar'],
      ['el serrucho', 'cortar madera'],
      ['la pala', 'mover tierra'],
      ['el azadón', 'aflojar la tierra del surco'],
      ['el cuchillo', 'cortar en la cocina'],
      ['la escoba', 'barrer el piso'],
    ],
    consignaUnir: 'Une cada herramienta con el trabajo que hace.',
    consignaEncerrar: 'Encierra en un círculo lo que se hace para usar una herramienta con cuidado.',
    encerrar: [
      { texto: 'pedir permiso al adulto', ok: true },
      { texto: 'sujetarla con firmeza', ok: true },
      { texto: 'mirar lo que estoy haciendo', ok: true },
      { texto: 'guardarla al terminar', ok: true },
      { texto: 'correr con ella en la mano', ok: false },
      { texto: 'apuntar a un compañero', ok: false },
      { texto: 'dejarla tirada en el piso', ok: false },
      { texto: 'usarla a escondidas', ok: false },
    ],
    consignaColorear: 'Colorea cada herramienta según dónde se usa.',
    clave: [
      { color: 'rojo', regla: 'si es de la COCINA' },
      { color: 'azul', regla: 'si es del HUERTO' },
      { color: 'verde', regla: 'si es del TALLER' },
    ],
    celdas: [
      { texto: 'cuchillo', color: 'rojo' },
      { texto: 'olla', color: 'rojo' },
      { texto: 'cuchara', color: 'rojo' },
      { texto: 'azadón', color: 'azul' },
      { texto: 'regadera', color: 'azul' },
      { texto: 'rastrillo', color: 'azul' },
      { texto: 'martillo', color: 'verde' },
      { texto: 'serrucho', color: 'verde' },
      { texto: 'destornillador', color: 'verde' },
    ],
    consignaOrdenar: 'Ordena los pasos para usar una herramienta: escribe 1, 2, 3 y 4.',
    ordenar: [
      { texto: 'la pido y reviso que esté buena', valor: 1 },
      { texto: 'me pongo en un lugar seguro', valor: 2 },
      { texto: 'hago el trabajo con calma', valor: 3 },
      { texto: 'la limpio y la guardo', valor: 4 },
    ],
    marcar: [
      [['martillo'], ['serrucho'], ['alicate'], ['cuchara', true]],
      [['pala'], ['azadón'], ['rastrillo'], ['teclado', true]],
      [['olla'], ['sartén'], ['cuchillo'], ['destornillador', true]],
      [['guantes'], ['lentes'], ['casco'], ['gorra de moda', true]],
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
  color: dinamicasDeColor,
  geografia: dinamicasDeGeografia,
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

/**
 * La medalla por saber (dueño, 30-12-2026, paquete de mejoras de CHISPA):
 * cuando el niño jugó todos los juegos de un tema de «Mi cartilla», se abre
 * la «Prueba del tema»: 10 preguntas sacadas de esos mismos juegos, mezcladas,
 * sin reloj y sin pistas. Bronce con 6, plata con 8, oro con 10.
 *
 * Antes la medalla del tema sólo decía «jugó todo»; ésta dice «lo sabe».
 *
 * Todo es de opción múltiple, para que una pantalla sola sirva a todos los
 * juegos: los de ciencias y materias chicas se pasan de su molde a preguntas
 * aquí; los del camino y los de Secundaria ya traen `pregunta`, `ops` y
 * `correcta` (cada nivel los entrega con `preguntas` en registrarCartilla).
 * Los juegos que no se pueden preguntar así (hablar, pintar, ritmo, el patio)
 * no aportan preguntas; si un tema no junta 6, no lleva prueba.
 *
 * La mejor medalla se guarda en la misma lista de la cartilla
 * (`familia-cartilla:<hijo>`, que ya se sube a `familia_cartilla`) con claves
 * `saber:<nivel>:<grado>:<materia>:<tema>:<medalla>`. Sin tabla nueva.
 */
import { leerJugados, marcarJugado, preguntasDeJuego } from './cartilla.js'
import { juegoCiencia } from './ciencias.js'

export const PREGUNTAS_PRUEBA = 10
export const MINIMO_PRUEBA = 6
export const MEDALLAS = [
  { id: 'oro', nombre: 'Oro', desde: 10 },
  { id: 'plata', nombre: 'Plata', desde: 8 },
  { id: 'bronce', nombre: 'Bronce', desde: 6 },
]

/**
 * Cuántos aciertos pide cada medalla. Con 10 preguntas: 6, 8 y 10. Un tema que
 * junta menos (de 6 a 9) pide la misma proporción: el oro siempre es todo bien.
 */
export const umbral = (m, total = PREGUNTAS_PRUEBA) =>
  Math.ceil((m.desde * total) / PREGUNTAS_PRUEBA)

/** La medalla que corresponde a tantos aciertos (null si no llega a bronce). */
export const medallaDe = (aciertos, total = PREGUNTAS_PRUEBA) =>
  MEDALLAS.find((m) => aciertos >= umbral(m, total)) ?? null

function mezclar(xs, azar = Math.random) {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(azar() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}
const partir = (s, sep = '|') =>
  String(s ?? '')
    .split(sep)
    .map((x) => x.trim())
    .filter(Boolean)

/** Una pregunta lista: la buena y hasta 3 malas, mezcladas. */
function pregunta(texto, buena, malas, azar, extra = {}) {
  const otras = mezclar(
    [...new Set(malas.map(String))].filter((m) => m !== String(buena)),
    azar,
  ).slice(0, 3)
  if (!otras.length) return null
  return {
    texto,
    buena: String(buena),
    opciones: mezclar([String(buena), ...otras], azar),
    ...extra,
  }
}
const conA = (plantilla, a, otra) => (plantilla ? plantilla.replace('{a}', a) : otra)

/**
 * Preguntas de un juego de ciencias (o de Inglés, Valores, Música…) según su
 * molde. Los moldes que no son de elegir (ritmo, pinta, reto…) no dan ninguna.
 */
export function preguntasDeCiencia(juego, azar = Math.random) {
  if (!juego) return []
  const d = juego.data ?? {}
  const sale = []
  if (juego.molde === 'canastas' || juego.molde === 'mapa') {
    const grupos = Object.entries(d.grupos ?? {})
    for (const [g, tarjetas] of grupos)
      for (const t of partir(tarjetas))
        sale.push(
          pregunta(
            conA(d.pregunta, t, `¿A dónde va ${t}?`),
            g,
            grupos.map(([x]) => x),
            azar,
          ),
        )
  } else if (juego.molde === 'parejas' || juego.molde === 'escucha') {
    if (juego.molde === 'escucha') return []
    const pares = partir(d.pares).map((p) => p.split('=').map((x) => x.trim()))
    for (const [a, b] of pares)
      sale.push(
        pregunta(
          conA(d.pregunta, a, `¿Con qué va ${a}?`),
          b,
          pares.map(([, y]) => y),
          azar,
        ),
      )
  } else if (juego.molde === 'quehacer') {
    for (const [sit, buena, ...malas] of d.casos ?? [])
      sale.push(pregunta(d.pregunta ?? '¿Qué harías?', buena, malas, azar, { contexto: sit }))
  } else if (juego.molde === 'simulacro') {
    for (const [p, buena, ...malas] of d.preguntas ?? []) sale.push(pregunta(p, buena, malas, azar))
  } else if (juego.molde === 'linea') {
    for (const l of d.lineas ?? []) {
      const pasos = partir(l.pasos, '>')
      if (pasos.length >= 3)
        sale.push(pregunta(`${l.titulo}: ¿qué va primero?`, pasos[0], pasos.slice(1), azar))
    }
  } else if (juego.molde === 'dibujo') {
    const partes = partir(d.partes).map((p) => p.split('=').map((x) => x.trim()))
    for (const [pista, nombre] of partes)
      sale.push(
        pregunta(
          `${d.titulo ? `${d.titulo}: ` : ''}¿cómo se llama ${pista}?`,
          nombre,
          partes.map(([, y]) => y),
          azar,
        ),
      )
  } else if (juego.molde === 'pasos') {
    for (const e of d.ejercicios ?? []) {
      const [buena, ...malas] = partir(e.p?.[0], '~')
      if (buena) sale.push(pregunta(`${e.e}: ¿cuál es el primer paso?`, buena, malas, azar))
    }
  }
  return sale.filter(Boolean)
}

// Campos de un ejercicio que se pueden mostrar como texto. Si trae otra cosa
// con dibujo (fichas, escenas, figuras), no se pregunta: sin su dibujo no se entiende.
const TEXTO = new Set([
  'tipo',
  'pregunta',
  'texto',
  'titulo',
  'correcta',
  'ops',
  'pista',
  'hablar',
  'id',
  'origen',
  'clase',
  'errores',
  'como',
  'explica',
  'nivelPrueba',
  // Desde el 31-12-2026 también con su dibujo (Matemática y Lenguaje usan
  // muchos): el dibujo es HTML de los generadores y la prueba lo muestra igual.
  'visual',
  'contexto',
  'largas',
  'serie',
  // El dibujo que explica DESPUÉS de responder: la prueba no da pistas, no se muestra.
  'dibujo',
])

/** Preguntas de una ronda de ejercicios (camino de Primaria, Secundaria). */
export function preguntasDeEjercicios(ronda = [], azar = Math.random) {
  return ronda
    .filter(
      (e) =>
        e &&
        typeof e.pregunta === 'string' &&
        Array.isArray(e.ops) &&
        e.ops.length >= 2 &&
        e.ops.every((o) => typeof o === 'string' || typeof o === 'number') &&
        e.ops.map(String).includes(String(e.correcta)) &&
        Object.keys(e).every((k) => TEXTO.has(k)),
    )
    .filter((e) => e.serie === undefined || Array.isArray(e.serie))
    .map((e) =>
      pregunta(e.pregunta, e.correcta, e.ops.map(String), azar, {
        ...(e.texto && e.tipo === 'lectura'
          ? { lectura: { titulo: e.titulo, texto: e.texto } }
          : {}),
        ...(typeof e.visual === 'string' ? { visual: e.visual } : {}),
        ...(typeof e.contexto === 'string' ? { contexto: e.contexto } : {}),
        ...(Array.isArray(e.serie) ? { serie: e.serie.map(String) } : {}),
      }),
    )
    .filter(Boolean)
}

// Un juego del camino trae una ronda al azar: para juntar las 10 preguntas en
// los temas de pocos juegos, se piden algunas rondas más y se quitan repetidas.
const RONDAS_POR_JUEGO = 3
// Dos preguntas con el mismo enunciado son distintas si cambia el texto que se
// lee, el dibujo o la respuesta («¿Cuál está bien escrita?» con otras palabras).
const claveDePregunta = (p) =>
  [p.contexto, p.visual, p.serie?.join(','), p.lectura?.texto, p.texto, p.buena]
    .map((x) => x ?? '')
    .join('|')

/** Las preguntas que aporta un juego de la cartilla (ya resuelto). */
export function preguntasDe(j, grado, nivel = 'Primaria', azar = Math.random) {
  if (j.ciencia) return preguntasDeCiencia(juegoCiencia(j.ciencia), azar)
  const vistas = new Set()
  const sale = []
  for (let r = 0; r < RONDAS_POR_JUEGO; r++)
    for (const p of preguntasDeEjercicios(preguntasDeJuego(j, grado, nivel), azar)) {
      const k = claveDePregunta(p)
      if (vistas.has(k)) continue
      vistas.add(k)
      sale.push(p)
    }
  return sale
}

/**
 * Las 10 preguntas del tema, repartidas entre sus juegos (cada uno pone lo
 * suyo por turnos) y mezcladas. Null si el tema no junta 6.
 */
export function armarPruebaTema(tema, grado, nivel = 'Primaria', azar = Math.random) {
  const porJuego = tema.juegos
    .filter((j) => !j.pronto)
    .map((j) =>
      mezclar(preguntasDe(j, grado, nivel, azar), azar).map((p) => ({
        ...p,
        de: j.nombre,
        clave: j.clave,
      })),
    )
    .filter((l) => l.length)
  const vistas = new Set()
  const salen = []
  for (let vuelta = 0; salen.length < PREGUNTAS_PRUEBA && vuelta < 40; vuelta++) {
    let puso = false
    for (const l of porJuego) {
      const p = l[vuelta]
      if (!p || salen.length >= PREGUNTAS_PRUEBA) continue
      const k = claveDePregunta(p)
      if (vistas.has(k)) continue
      vistas.add(k)
      salen.push(p)
      puso = true
    }
    if (!puso && porJuego.every((l) => vuelta >= l.length)) break
  }
  return salen.length >= MINIMO_PRUEBA ? mezclar(salen, azar) : null
}

// ── la mejor medalla (en la lista de la cartilla) ───────────────────────────
export const claveTema = (nivel, grado, area, tema) =>
  `saber:${nivel === 'Secundaria' ? 'sec' : 'pri'}:${Number(grado)}:${area}:${tema.n}`

/** La mejor medalla que ya ganó en ese tema (o null). */
export function medallaDelTema(jugados, clave) {
  return MEDALLAS.find((m) => jugados.has(`${clave}:${m.id}`)) ?? null
}

/** Guarda la medalla (si es mejor o igual que la que tenía, queda la mejor). */
export function guardarMedalla(hijoId, clave, medalla) {
  if (!medalla) return
  marcarJugado(hijoId, `${clave}:${medalla.id}`)
}

/** Cuántas medallas por saber tiene, de cada tipo. */
export function contarMedallas(hijoId, jugados = leerJugados(hijoId)) {
  const mejor = new Map()
  for (const c of jugados) {
    const m = /^(saber:.+):(oro|plata|bronce)$/.exec(c)
    if (!m) continue
    const orden = MEDALLAS.findIndex((x) => x.id === m[2])
    if (!mejor.has(m[1]) || orden < mejor.get(m[1])) mejor.set(m[1], orden)
  }
  const cuenta = { oro: 0, plata: 0, bronce: 0 }
  for (const o of mejor.values()) cuenta[MEDALLAS[o].id] += 1
  return cuenta
}

/**
 * El Espacio familia de Secundaria (dueño, 20-10-2026): la misma lógica de
 * recompensa que Primaria (lib/juegosFamilia/escalera.js), pero por capacidad
 * de la Estrategia Nacional para Secundaria en vez de por aprendizaje del
 * Anexo 1, que en Secundaria no existe.
 *
 * - Lectura y Pensamiento lógico-matemático se juegan en el celular de la
 *   mamá o el papá; Escritura, Comunicación oral e Indagación científica se
 *   hacen en casa (se escribe a mano, se habla, se experimenta), y lo que la
 *   familia cuenta al final mueve la escalera.
 * - Escalera 🌱 → 🌿 → ⭐ → ✅, 5 de 6 resueltas solo para subir, monedas que
 *   nunca se pierden y sólo los primeros 10 minutos del día.
 * - La colección es «Lugares de Bolivia» en vez de animales.
 *
 * El avance se guarda en `familia_juego_progreso` con el aprendizaje
 * `sec-<capacidad>` (migración 2026-10-20-familia-secundaria.sql).
 */
import { CAPACIDADES, CRITERIOS } from '../estrategiaSecundariaDatos.js'
import { bienAprendido, fechaCorta, numeroDeRepaso } from '../juegosFamilia/escalera.js'
import { CASA } from './casa.js'
import { JUEGOS_LECTURA } from './juegosLectura.js'
import { JUEGOS_LOGICA } from './juegosLogica.js'
import { LECTURAS } from './lecturas.js'
import { PROBLEMAS } from './problemas.js'

const ICONO = { lec: '📖', esc: '✍️', ora: '🗣️', log: '🧮', ind: '🔬' }
const INSIGNIA = { lec: '🔎', esc: '🖋️', ora: '🎤', log: '📐', ind: '🧪' }
const JUEGO = { lec: 'Detective de textos', log: 'Problemas de la vida real' }
const ORDEN_CAP = ['lec', 'log', 'esc', 'ora', 'ind']

export const PREFIJO = 'sec-'
export const esSecundaria = (id) => String(id ?? '').startsWith(PREFIJO)

/** Las cinco capacidades, primero las que tienen juego. */
export const CAPACIDADES_FAMILIA = ORDEN_CAP.map((k) => {
  const c = CAPACIDADES.find((x) => x.k === k)
  return {
    k,
    id: `${PREFIJO}${k}`,
    nombre: c.nombre,
    // El mismo nombre corto que usan las tarjetas y el resumen del papá.
    texto: c.nombre,
    descripcion: c.descripcion,
    criterios: CRITERIOS[k],
    icono: ICONO[k],
    insignia: INSIGNIA[k],
    modo: JUEGO[k] ? 'juego' : 'casa',
    juego: JUEGO[k] ?? null,
  }
})

export const capacidadFamilia = (id) =>
  CAPACIDADES_FAMILIA.find((c) => c.id === id || c.k === id) ?? null

/** La actividad en casa de esa capacidad y nivel, con la forma de Primaria. */
export function actividadSecundaria(id, nivel) {
  const c = capacidadFamilia(id)
  const a = c ? CASA[c.k]?.[nivel === 'OK' ? 'L' : nivel] : null
  if (!a) return null
  return { completa: true, nivel, materiales: [], explicar: [], practicar: [], ayuda: [], ...a }
}

// ── Las rondas ──────────────────────────────────────────────────────────────
function mezclar(lista, azar) {
  const a = [...lista]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(azar() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}

export const TOTAL_RONDA = 6

// Más juegos por capacidad (dueño, 31-10-2026: «20 juegos por área y curso»).
// La Estrategia de Secundaria no trae contenidos por año: los juegos nuevos
// cambian de dificultad por tramo, 1.° a 3.° ('a') y 4.° a 6.° ('b').
const MAS_JUEGOS = { lec: JUEGOS_LECTURA, log: JUEGOS_LOGICA }
export const tramoDe = (grado) => (Number(grado) >= 4 ? 'b' : 'a')

/** Los juegos de una capacidad: el de siempre (clave null) y los nuevos. */
export function juegosCap(id) {
  const c = capacidadFamilia(id)
  if (!c?.juego) return []
  return [
    { clave: null, nombre: c.juego },
    ...(MAS_JUEGOS[c.k] ?? []).map((v) => ({ clave: v.clave, nombre: v.nombre })),
  ]
}

/** Seis ejercicios distintos de un juego nuevo. */
function rondaDeJuego(v, n, tramo) {
  const vistos = new Set()
  const r = []
  for (let i = 0; r.length < TOTAL_RONDA && i < 300; i++) {
    const e = v.gen[n](tramo)
    const clave = `${e.texto ?? ''}|${e.pregunta}|${e.correcta}`
    if (vistos.has(clave)) continue
    vistos.add(clave)
    r.push({
      ...e,
      id: `${v.clave}.${r.length}`,
      origen: clave,
      tipo: e.texto ? 'lectura' : 'problema',
      clase: e.clase ?? (e.texto ? 'infiere' : 'problema'),
    })
  }
  return r
}

/**
 * Seis preguntas de un nivel. En Lectura, dos textos con sus tres preguntas
 * (en orden: localiza, infiere, evalúa); en Lógico, seis problemas distintos.
 * Las opciones salen mezcladas y `correcta` es el texto de la buena.
 * `evitar` son los textos o problemas de la ronda anterior, para no repetir.
 */
export function armarRonda(
  id,
  nivel,
  { azar = Math.random, evitar = [], variante = null, grado = 1 } = {},
) {
  const c = capacidadFamilia(id)
  const n = nivel === 'OK' ? 'L' : nivel
  const v = variante ? MAS_JUEGOS[c?.k]?.find((x) => x.clave === variante) : null
  if (v) return rondaDeJuego(v, n, tramoDe(grado))
  const elegir = (lista, cuantos) => {
    const frescos = lista.filter((x) => !evitar.includes(x.id))
    const base = frescos.length >= cuantos ? frescos : lista
    return mezclar(base, azar).slice(0, cuantos)
  }
  if (c?.k === 'lec') {
    return elegir(
      LECTURAS.filter((l) => l.nivel === n),
      2,
    ).flatMap((l) =>
      l.preguntas.map((p, k) => ({
        id: `${l.id}.${k}`,
        origen: l.id,
        tipo: 'lectura',
        clase: p.tipo,
        titulo: l.titulo,
        texto: l.texto,
        pregunta: p.q,
        ops: mezclar(p.ops, azar),
        correcta: p.ops[p.ok],
        pista: p.pista,
        como: `La respuesta es «${p.ops[p.ok]}». ${p.pista}`,
      })),
    )
  }
  if (c?.k === 'log') {
    return elegir(
      PROBLEMAS.filter((p) => p.nivel === n),
      TOTAL_RONDA,
    ).map((p) => ({
      id: p.id,
      origen: p.id,
      tipo: 'problema',
      pregunta: p.q,
      ops: mezclar(p.ops, azar),
      correcta: p.ops[0],
      pista: p.pista,
      como: p.como,
    }))
  }
  return []
}

// ── El informe para la mamá o el papá ───────────────────────────────────────
const QUE_LE_PASA = {
  localiza:
    'Le cuesta encontrar datos que están escritos en el texto: lee rápido y responde de memoria.',
  infiere: 'Le cuesta leer «entre líneas»: entender lo que el texto no dice directamente.',
  evalua:
    'Le cuesta juzgar el texto: si una razón es buena, cuál es la postura del autor o qué fuente es confiable.',
  problema:
    'Se apura en algunos problemas: elige una respuesta antes de entender bien qué se pregunta.',
}
const CONSEJO = {
  localiza:
    'Cuando lea algo en casa (un aviso, una noticia), pídale que le muestre con el dedo dónde dice la respuesta.',
  infiere:
    'Pregúntele seguido «¿por qué crees que pasó eso?» o «¿qué quiso decir con esto?», y que lo justifique con el texto.',
  evalua:
    'Ante una publicidad o un mensaje viral, pregúntele: «¿Quién lo dice? ¿Qué gana con eso? ¿Qué prueba da?».',
  problema:
    'Pídale que le cuente el problema con sus palabras antes de calcular y que, al terminar, compruebe si el resultado tiene sentido.',
}

/**
 * Lo mismo, con la forma de los errores de Primaria (escalera.js ERRORES): las
 * rondas guardan cuántas veces se trabó en cada tipo y el informe en PDF dice
 * cuáles se repitieron más.
 */
export const ERRORES_SEC = Object.fromEntries(
  Object.keys(QUE_LE_PASA).map((k) => [k, { que: QUE_LE_PASA[k], ayuda: CONSEJO[k] }]),
)

/** Los fallos de una ronda como errores contados (`historial[].err`). */
export const erroresDeFallos = (fallos = []) =>
  fallos.map((e) => ({ tipo: QUE_LE_PASA[e?.clase] ? e.clase : 'problema' }))

/** Qué le pasó en la ronda, según el tipo de pregunta en que se trabó. */
export function informeSecundaria(fallos) {
  const clases = [...new Set(fallos.map((e) => e.clase ?? 'problema'))]
  return {
    que: clases.map((k) => QUE_LE_PASA[k]).filter(Boolean),
    consejos: clases.map((k) => CONSEJO[k]).filter(Boolean),
  }
}

// ── La colección: Lugares de Bolivia ─────────────────────────────────────────
/**
 * Una tarjeta cada 20 monedas, como el álbum de Primaria. Cada lugar trae un
 * dato corto y verificable para leer juntos.
 */
export const LUGARES = [
  {
    e: '🏔️',
    n: 'Illimani',
    d: 'Es el nevado que se ve desde La Paz. Mide unos 6.438 metros y es parte de la Cordillera Real.',
  },
  {
    e: '🧂',
    n: 'Salar de Uyuni',
    d: 'Es el desierto de sal más grande del mundo: más de 10.000 km². En época de lluvia parece un espejo.',
  },
  {
    e: '🌊',
    n: 'Lago Titicaca',
    d: 'Lo compartimos con el Perú. Está a unos 3.810 metros sobre el mar y se dice que es el lago navegable más alto del mundo.',
  },
  {
    e: '🗿',
    n: 'Tiwanaku',
    d: 'Fue el centro de una gran cultura andina, cerca del lago Titicaca. Allí está la Puerta del Sol. Es Patrimonio de la Humanidad.',
  },
  {
    e: '⛪',
    n: 'Misiones de Chiquitos',
    d: 'Pueblos de Santa Cruz con iglesias de madera del siglo XVIII. Cada dos años se hace allí un festival de música barroca.',
  },
  {
    e: '🌳',
    n: 'Parque Madidi',
    d: 'Está en el norte de La Paz y va desde los nevados hasta la selva. Es una de las áreas protegidas con más especies del planeta.',
  },
  {
    e: '⛰️',
    n: 'Cerro Rico de Potosí',
    d: 'De sus minas salió muchísima plata en la época colonial. La ciudad de Potosí es Patrimonio de la Humanidad.',
  },
  {
    e: '🦕',
    n: "Cal Orck'o",
    d: 'Es una pared de roca en Sucre con miles de huellas de dinosaurios, de hace unos 68 millones de años.',
  },
  {
    e: '🌵',
    n: 'Isla Incahuasi',
    d: 'Es una isla en medio del Salar de Uyuni, llena de cactus gigantes que crecen apenas un centímetro por año.',
  },
  {
    e: '💧',
    n: 'Parque Noel Kempff Mercado',
    d: 'Está en Santa Cruz, en la frontera con Brasil. Tiene mesetas y cascadas enormes, y es Patrimonio Natural de la Humanidad.',
  },
  {
    e: '🛶',
    n: 'Río Mamoré',
    d: 'Es uno de los grandes ríos del Beni. En sus aguas vive el bufeo, el delfín rosado de río.',
  },
  {
    e: '🏛️',
    n: 'Casa de la Libertad',
    d: 'Está en Sucre. Allí se firmó el Acta de la Independencia de Bolivia el 6 de agosto de 1825.',
  },
]

// ── El camino: cuánto avanzó y qué falta para el siguiente paso ──────────────
/**
 * El dueño (20-10-2026): «no es intuitivo su avance, quiero que se note».
 * La escalera 🌱 → 🌿 → ⭐ → ✅ tiene un paso que no se veía: en ⭐ hay que
 * lograrlo en DOS días distintos. Por eso cada capacidad cuenta cuatro pasos
 * (subir a 🌿, subir a ⭐, primer día en ⭐, segundo día = ✅) y el camino de
 * las cinco son 20. Así el avance se mueve con cada logro, no sólo al final.
 */
export const PASOS_POR_CAP = 4

export function pasosDe(pr) {
  const nivel = pr?.nivel ?? 'N'
  if (nivel === 'OK') return PASOS_POR_CAP
  if (nivel === 'L') return 2 + Math.min(1, pr?.dias?.length ?? 0)
  return nivel === 'P' ? 1 : 0
}

export function caminoGeneral(lista, prog) {
  const pasos = lista.reduce((s, c) => s + pasosDe(prog?.[c.id]), 0)
  return { pasos, total: lista.length * PASOS_POR_CAP }
}

/**
 * Lo que tiene que pasar para dar el siguiente paso, dicho como meta concreta.
 * `hecho`: cuántos de `de` lleva en ese paso (sólo en ⭐, los dos días).
 */
export function siguientePaso(c, pr, hoy) {
  const nivel = pr?.nivel ?? 'N'
  const juego = c?.modo === 'juego'
  const lograr = juego
    ? 'una ronda con 5 de 6 resueltas solo'
    : 'hacer la actividad en casa y marcar «Lo hicimos»'
  if (nivel === 'OK') {
    if (pr.repasoEn && hoy >= pr.repasoEn)
      return {
        meta: `🔁 Toca el ${numeroDeRepaso(pr).toLowerCase()}`,
        detalle: `Para confirmar que no se le olvidó: ${lograr}.`,
      }
    return {
      meta: bienAprendido(pr) ? '🏆 Capacidad bien aprendida: hizo sus 3 repasos' : '✅ Capacidad superada en casa',
      detalle: pr.repasoEn
        ? `${numeroDeRepaso(pr)}, cortito: el ${fechaCorta(pr.repasoEn)}.`
        : 'Puede seguir practicando cuando quiera.',
    }
  }
  if (nivel === 'N')
    return { meta: 'Siguiente: 🌿 Va avanzando', detalle: `Para llegar: ${lograr}.` }
  if (nivel === 'P') return { meta: 'Siguiente: ⭐ Ya lo hace', detalle: `Para llegar: ${lograr}.` }
  const dias = pr?.dias ?? []
  if (dias.includes(hoy))
    return {
      meta: 'Siguiente: ✅ Superada',
      detalle: 'Hoy ya lo logró. Falta 1 día más: vuelvan otro día y repitan.',
      hecho: dias.length,
      de: 2,
    }
  return {
    meta: 'Siguiente: ✅ Superada',
    detalle: `Para llegar: ${lograr}, en 2 días distintos.`,
    hecho: dias.length,
    de: 2,
  }
}

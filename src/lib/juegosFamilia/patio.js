/**
 * El «Patio de juegos» del Espacio familia (dueño, 12-11-2026: «crea un patio
 * de juegos donde irá la tiendita y después más juegos como ese»). Son juegos
 * largos, de los que se eligen, aparte de la rotación del camino. La familia no
 * encontraba la tiendita: sólo era un chip dentro de una parada de Matemática.
 *
 * Regla: cada juego del patio cuenta para un aprendizaje fundamental del grado
 * del hijo (Anexo 1), con sus monedas y su escalera, igual que en el camino. Un
 * juego que no sume a la Estrategia sería un pasatiempo y le quitaría minutos.
 */
import { APRENDIZAJE_TIENDITA } from './tiendita.js'
import { APRENDIZAJE_PATIO_ABACO } from './abaco.js'
import { APRENDIZAJE_BALANZA } from './patio/balanza.js'
import { APRENDIZAJE_GEOPLANO } from './patio/geoplano.js'
import { APRENDIZAJE_FRACCIONES } from './patio/fracciones.js'
import { APRENDIZAJE_MEDIDAS } from './patio/medidas.js'
import { APRENDIZAJE_ENCUESTA } from './patio/encuesta.js'
import { APRENDIZAJE_TERMOMETRO } from './patio/termometro.js'
import { APRENDIZAJE_RADIO } from './patio/radio.js'
import { APRENDIZAJE_SILABAS } from './patio/silabas.js'
import { APRENDIZAJE_TREN } from './patio/tren.js'
import { APRENDIZAJE_ORDENES } from './patio/ordenes.js'
import { APRENDIZAJE_LECTOR } from './patio/lector.js'
import { APRENDIZAJE_HISTORIETAS } from './patio/historietas.js'

export const PATIO = [
  {
    id: 'tiendita',
    corto: 'La tiendita',
    nombre: 'La tiendita de doña Rosa',
    texto: 'Compra, atiende la tienda y da el cambio con billetes y monedas de verdad.',
    imagen: '/familia/tiendita/rosa.webp',
    listo: true,
    aprendizajes: APRENDIZAJE_TIENDITA,
  },
  {
    id: 'abaco',
    animal: 'vizcacha',
    corto: 'El ábaco',
    nombre: 'El ábaco japonés',
    texto: 'Mueve las cuentas del soroban para formar números, sumar y restar.',
    emoji: '🧮',
    listo: true,
    aprendizajes: APRENDIZAJE_PATIO_ABACO,
  },
  // Las siete ideas del 14-11-2026 (dueño: «crea los juegos que propusiste»).
  // El tangram quedó como geoplano: arrastrar y girar piezas en el celular
  // frustra a los chicos; tocar clavos trabaja lo mismo.
  {
    id: 'balanza',
    animal: 'jucumari',
    corto: 'La balanza',
    nombre: 'La balanza de la feria',
    texto: 'Pon pesas hasta que la balanza quede derecha y descubre cuánto pesa cada cosa.',
    emoji: '⚖️',
    listo: true,
    aprendizajes: APRENDIZAJE_BALANZA,
  },
  {
    id: 'geoplano',
    animal: 'rana',
    corto: 'El geoplano',
    nombre: 'El geoplano',
    texto: 'Tiende la liga entre los clavos para formar figuras, perímetros y áreas.',
    emoji: '📐',
    listo: true,
    aprendizajes: APRENDIZAJE_GEOPLANO,
  },
  {
    id: 'fracciones',
    animal: 'tortuga',
    corto: 'Fracciones',
    nombre: 'La feria de fracciones',
    texto: 'Pinta los cuadritos del chocolate que pide cada pedido.',
    emoji: '🍫',
    listo: true,
    aprendizajes: APRENDIZAJE_FRACCIONES,
  },
  {
    id: 'medidas',
    animal: 'flamenco',
    corto: 'A medir',
    nombre: 'El sastre y el albañil',
    texto: 'Mide con la regla, calcula más o menos y cambia de unidad.',
    emoji: '📏',
    listo: true,
    aprendizajes: APRENDIZAJE_MEDIDAS,
  },
  {
    id: 'encuesta',
    animal: 'paraba',
    corto: 'La encuesta',
    nombre: 'La encuesta del curso',
    texto: 'Arma el gráfico con los votos y responde preguntas.',
    emoji: '📊',
    listo: true,
    aprendizajes: APRENDIZAJE_ENCUESTA,
  },
  {
    id: 'termometro',
    animal: 'condor',
    corto: 'El termómetro',
    nombre: 'El termómetro del Illimani',
    texto: 'Sube y baja temperaturas, también bajo cero.',
    emoji: '🌡️',
    listo: true,
    aprendizajes: APRENDIZAJE_TERMOMETRO,
  },
  // ── Rincón de lectura (dueño, 18-11-2026: «mejora el camino de Lenguaje») ──
  // Los juegos de Lenguaje van aparte, con su propio rincón: antes la radio
  // era el único y quedaba perdida entre los de Matemática.
  {
    id: 'radio',
    area: 'cyl',
    animal: 'llama',
    corto: 'La radio',
    nombre: 'La radio de Kusi',
    texto: 'Escucha cuentos cortos y responde preguntas.',
    emoji: '📻',
    listo: true,
    aprendizajes: APRENDIZAJE_RADIO,
  },
  {
    id: 'silabas',
    area: 'cyl',
    animal: 'jaguar',
    corto: 'Sílabas',
    nombre: 'Arma la palabra',
    texto: 'Junta las sílabas para formar la palabra del dibujo, y lee para encontrar el dibujo.',
    emoji: '🧩',
    listo: true,
    // Cada modo cuenta para un aprendizaje: aquí va el primero (armar).
    aprendizajes: Object.fromEntries(
      Object.entries(APRENDIZAJE_SILABAS).map(([g, m]) => [g, m.armar]),
    ),
  },
  {
    id: 'tren',
    area: 'cyl',
    animal: 'sicuri',
    corto: 'El tren',
    nombre: 'El tren de la oración',
    texto: 'Engancha las palabras en orden: mayúscula en la locomotora y punto al final.',
    emoji: '🚂',
    listo: true,
    aprendizajes: APRENDIZAJE_TREN,
  },
  {
    id: 'ordenes',
    area: 'cyl',
    animal: 'bufeo',
    corto: 'Escucha y toca',
    nombre: 'Haz lo que te digo',
    texto: 'Escucha la orden y toca en la repisa lo que te piden.',
    emoji: '👂',
    listo: true,
    aprendizajes: APRENDIZAJE_ORDENES,
  },
  {
    id: 'lector',
    area: 'cyl',
    animal: 'karachi',
    corto: 'Cronómetro',
    nombre: 'El cronómetro lector',
    texto: 'Lee en voz alta mientras tu familia toma el tiempo y marca dónde te trabaste.',
    emoji: '⏱️',
    listo: true,
    aprendizajes: APRENDIZAJE_LECTOR,
  },
  // Dueño, 24-11-2026: «historias de mi tierra» en historieta 3D. Cuenta para la
  // comprensión lectora, así que aparece también en esa parada del camino.
  {
    id: 'historietas',
    area: 'cyl',
    animal: 'condor',
    corto: 'Historietas',
    nombre: 'Historietas de mi tierra',
    texto: 'Cuentos y leyendas de Bolivia en historieta: lee una viñeta a la vez y responde.',
    emoji: '📖',
    listo: true,
    aprendizajes: APRENDIZAJE_HISTORIETAS,
  },
]

/** Los juegos del patio de un área: 'mat' (el patio) o 'cyl' (el Rincón de lectura). */
export const delArea = (juegos, area) => juegos.filter((j) => (j.area ?? 'mat') === area)

/**
 * Los juegos del patio que cuentan para un aprendizaje: en las paradas del
 * camino que eran «sólo en casa» (la fluidez) se ofrecen con su botón.
 */
export function juegosParaAprendizaje(id) {
  return PATIO.filter((j) => j.listo && Object.values(j.aprendizajes ?? {}).includes(id)).concat(
    // «Lee y encuentra» de Arma la palabra cuenta para la comprensión lectora.
    Object.values(APRENDIZAJE_SILABAS).some((m) => m.leer === id)
      ? PATIO.filter((j) => j.id === 'silabas')
      : [],
  )
}

/** Los juegos del patio para un grado de Primaria, con el aprendizaje al que suman. */
export function juegosDelPatio(grado) {
  const g = Number(grado)
  return PATIO.map((j) => ({ ...j, aprendizaje: j.aprendizajes?.[g] ?? null })).filter(
    (j) => !j.listo || j.aprendizaje,
  )
}

/** Retos por ronda en los juegos del patio (como las rondas del camino). */
export const RETOS_PATIO = 6

/** Los cursos que el niño puede jugar en este juego: el suyo y los que ya abrió. */
export function cursosAbiertos(juego, gradoHijo, prDe) {
  const abiertos = [Number(gradoHijo)]
  for (let g = Number(gradoHijo); g < 6; g++) {
    const m = juego.modos(g)[0]?.k
    const id = m ? juego.aprendizaje(g, m) : null
    const sigM = juego.modos(g + 1)[0]?.k
    const sig = sigM ? juego.aprendizaje(g + 1, sigM) : null
    if (!id || !sig || prDe(id)?.nivel !== 'OK') break
    abiertos.push(g + 1)
  }
  return abiertos
}

const RANGO_NIVEL = { N: 1, P: 2, L: 3, OK: 4 }

/**
 * El juego del patio marcado «¡Hoy!» (dueño, 12-12-2026: mejorar el patio).
 * Es el del aprendizaje que menos avanzó: primero los que nunca jugó, después
 * los del escalón más bajo. Entre empatados rota por día, para que no salga
 * siempre el mismo. `dia` es un número que cambia una vez al día.
 */
export function juegoDeHoy(juegos, prDe, dia, puede = () => true) {
  const listos = juegos.filter((j) => j.listo && j.aprendizaje && puede(j))
  if (!listos.length) return null
  const rango = (j) => {
    const pr = prDe(j.aprendizaje)
    if (!pr?.historial?.length) return 0
    return RANGO_NIVEL[pr.nivel] ?? 1
  }
  const min = Math.min(...listos.map(rango))
  const empatados = listos.filter((j) => rango(j) === min)
  const i = ((Math.trunc(dia) % empatados.length) + empatados.length) % empatados.length
  return empatados[i].id
}

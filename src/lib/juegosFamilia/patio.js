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
  {
    id: 'radio',
    animal: 'llama',
    corto: 'La radio',
    nombre: 'La radio de Kusi',
    texto: 'Escucha cuentos cortos y responde preguntas.',
    emoji: '📻',
    listo: true,
    aprendizajes: APRENDIZAJE_RADIO,
  },
]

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

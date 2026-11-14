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

export const PATIO = [
  {
    id: 'tiendita',
    nombre: 'La tiendita de doña Rosa',
    texto: 'Compra, atiende la tienda y da el cambio con billetes y monedas de verdad.',
    imagen: '/familia/tiendita/rosa.webp',
    listo: true,
    aprendizajes: APRENDIZAJE_TIENDITA,
  },
  {
    id: 'abaco',
    nombre: 'El ábaco japonés',
    texto: 'Mueve las cuentas del soroban para formar números, sumar y restar.',
    emoji: '🧮',
    listo: true,
    aprendizajes: APRENDIZAJE_PATIO_ABACO,
  },
]

/** Los juegos del patio para un grado de Primaria, con el aprendizaje al que suman. */
export function juegosDelPatio(grado) {
  const g = Number(grado)
  return PATIO.map((j) => ({ ...j, aprendizaje: j.aprendizajes?.[g] ?? null })).filter(
    (j) => !j.listo || j.aprendizaje,
  )
}

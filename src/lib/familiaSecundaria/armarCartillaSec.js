/**
 * Ayudas para escribir la cartilla de Secundaria (dueño, 19-12-2026) con sus
 * juegos al lado de cada tema, en un solo lugar. Los juegos nuevos usan los
 * moldes de lib/juegosFamilia/ciencias.js; su id termina en `-s<grado>` para
 * no chocar con los de Primaria.
 *
 * Los juegos de Lectura y Pensamiento lógico que ya existían (FamiliaSecundaria)
 * entran tal cual: ['sec-lec', clave] y ['sec-log', clave] (clave null = el de
 * siempre). Siguen moviendo el camino de su capacidad.
 */
export function crear() {
  const juegos = []
  const J = (g, area) => (id, emoji, nombre, molde, consigna, data) => {
    const o = { id: `${id}-s${g}`, grado: g, area, emoji, nombre, molde, consigna, data }
    juegos.push(o)
    return ['ciencia', o.id]
  }
  return { juegos, J }
}

/** Un juego de Lectura que ya existe: L('sinonimo') → lec-sinonimo; L() = Detective de textos. */
export const L = (c) => ['sec-lec', c ? `lec-${c}` : null]
/** Un juego de Pensamiento lógico que ya existe: M() = Problemas de la vida real. */
export const M = (c) => ['sec-log', c ? `log-${c}` : null]
/** Un tema. `lectura`: el tema va para leer en familia (temas delicados, sin juego). */
export const T = (titulo, sub, juegos, lectura) => ({
  titulo,
  sub,
  juegos,
  ...(lectura ? { lectura } : {}),
})

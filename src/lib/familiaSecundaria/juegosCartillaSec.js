/**
 * Todo lo de la cartilla de Secundaria junto: los temas de cada materia y los
 * juegos nuevos (que ciencias.js arma con sus moldes).
 */
import { CARTILLA_LYM, JUEGOS_LYM } from './cartillaSecLyM.js'

export const JUEGOS_SEC = [...JUEGOS_LYM]

const PARTES = [CARTILLA_LYM]
export const CARTILLA_SEC = Object.fromEntries(
  [1, 2, 3, 4, 5, 6].map((g) => [g, Object.assign({}, ...PARTES.map((p) => p[g] ?? {}))]),
)

/** Las pestañas de Secundaria, en el orden del campo y como las nombra el colegio. */
export const MATERIAS_SEC = {
  lyc: { nombre: 'Lenguaje', icono: 'ic-letras', largo: 'Comunicación y Lenguajes' },
  mat: { nombre: 'Matemática', icono: 'ic-numeros' },
}

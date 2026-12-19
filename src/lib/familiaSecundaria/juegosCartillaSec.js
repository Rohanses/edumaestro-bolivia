/**
 * Todo lo de la cartilla de Secundaria junto: los temas de cada materia y los
 * juegos nuevos (que ciencias.js arma con sus moldes).
 */
import { CARTILLA_LYM, JUEGOS_LYM } from './cartillaSecLyM.js'
import { CARTILLA_CIENCIAS_SEC, JUEGOS_CIENCIAS_SEC } from './cartillaSecCiencias.js'

export const JUEGOS_SEC = [...JUEGOS_LYM, ...JUEGOS_CIENCIAS_SEC]

const PARTES = [CARTILLA_LYM, CARTILLA_CIENCIAS_SEC]
export const CARTILLA_SEC = Object.fromEntries(
  [1, 2, 3, 4, 5, 6].map((g) => [g, Object.assign({}, ...PARTES.map((p) => p[g] ?? {}))]),
)

/** Las pestañas de Secundaria, en el orden del campo y como las nombra el colegio. */
export const MATERIAS_SEC = {
  lyc: { nombre: 'Lenguaje', icono: 'ic-letras', largo: 'Comunicación y Lenguajes' },
  mat: { nombre: 'Matemática', icono: 'ic-numeros' },
  bio: { nombre: 'Biología', emoji: '🌱', largo: 'Biología - Geografía' },
  fis: { nombre: 'Física', emoji: '⚛️', largo: 'Física' },
  qui: { nombre: 'Química', emoji: '🧪', largo: 'Química' },
  cs: { nombre: 'Sociales', emoji: '🗺️', largo: 'Ciencias Sociales' },
}

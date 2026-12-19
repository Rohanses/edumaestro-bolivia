/**
 * Todo lo de la cartilla de Secundaria junto: los temas de cada materia y los
 * juegos nuevos (que ciencias.js arma con sus moldes).
 */
import { CARTILLA_LYM, JUEGOS_LYM } from './cartillaSecLyM.js'
import { CARTILLA_CIENCIAS_SEC, JUEGOS_CIENCIAS_SEC } from './cartillaSecCiencias.js'
import { CARTILLA_OTRAS_SEC, JUEGOS_OTRAS_SEC } from './cartillaSecOtras.js'

export const JUEGOS_SEC = [...JUEGOS_LYM, ...JUEGOS_CIENCIAS_SEC, ...JUEGOS_OTRAS_SEC]

const PARTES = [CARTILLA_LYM, CARTILLA_CIENCIAS_SEC, CARTILLA_OTRAS_SEC]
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
  cos: { nombre: 'Filosofía', emoji: '🤔', largo: 'Cosmovisiones, Filosofía y Psicología' },
  val: { nombre: 'Valores', emoji: '🕊️', largo: 'Valores, Espiritualidades y Religiones' },
  ing: { nombre: 'Inglés', emoji: '🔤', largo: 'Lengua Extranjera (Inglés)' },
  mus: { nombre: 'Música', emoji: '🎵', largo: 'Educación Musical' },
  art: { nombre: 'Artes', emoji: '🎨', largo: 'Artes Plásticas y Visuales' },
  ef: { nombre: 'Ed. Física', emoji: '⚽', largo: 'Educación Física y Deportes' },
  tec: { nombre: 'Técnica', emoji: '🛠️', largo: 'Técnica Tecnológica General' },
}

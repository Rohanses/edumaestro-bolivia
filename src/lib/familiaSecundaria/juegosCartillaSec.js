/**
 * Todo lo de la cartilla de Secundaria junto: los temas de cada materia y los
 * juegos nuevos (que ciencias.js arma con sus moldes).
 */
import { CARTILLA_LYM, JUEGOS_LYM } from './cartillaSecLyM.js'
import { CARTILLA_CIENCIAS_SEC, JUEGOS_CIENCIAS_SEC } from './cartillaSecCiencias.js'
import { CARTILLA_OTRAS_SEC, JUEGOS_OTRAS_SEC } from './cartillaSecOtras.js'
import { ampliar } from '../juegosFamilia/ampliar.js'
import { MAS_SEC_1, MAS_SEC_2 } from './masSec12.js'
import { MAS_SEC_3, MAS_SEC_4 } from './masSec34.js'
import { MAS_SEC_5, MAS_SEC_6 } from './masSec56.js'
import { AGREGAR_SEC_12, NUEVOS_SEC_12 } from './nuevosSec12.js'
import { AGREGAR_SEC_34, NUEVOS_SEC_34 } from './nuevosSec34.js'
import { AGREGAR_SEC_56, NUEVOS_SEC_56 } from './nuevosSec56.js'
import { JUEGOS_PRACTICA_SEC, PRACTICA_SEC } from './practicaSec.js'
import { conPractica } from '../juegosFamilia/practica.js'

// Revisión de calidad (30-12-2026): lo que se sumó a cada grado vive aparte.
export const JUEGOS_SEC = ampliar(
  [
    ...JUEGOS_LYM,
    ...JUEGOS_CIENCIAS_SEC,
    ...JUEGOS_OTRAS_SEC,
    ...NUEVOS_SEC_12,
    ...NUEVOS_SEC_34,
    ...NUEVOS_SEC_56,
    ...JUEGOS_PRACTICA_SEC,
  ],
  {
    ...MAS_SEC_1,
    ...MAS_SEC_2,
    ...MAS_SEC_3,
    ...MAS_SEC_4,
    ...MAS_SEC_5,
    ...MAS_SEC_6,
  },
)

const PARTES = [CARTILLA_LYM, CARTILLA_CIENCIAS_SEC, CARTILLA_OTRAS_SEC]
// Paquete CHISPA (30-12-2026): los juegos nuevos del 1.er trimestre se suman
// al final de su tema, sin reescribir las cartillas de origen.
const AGREGAR = [AGREGAR_SEC_12, AGREGAR_SEC_34, AGREGAR_SEC_56]
function conNuevos(g, areas) {
  const out = { ...areas }
  for (const ag of AGREGAR) {
    for (const [area, porTema] of Object.entries(ag[g] ?? {})) {
      if (!out[area]) throw new Error(`nuevos: ${g}.° no tiene la materia «${area}»`)
      const tri1 = out[area][0].map((t, i) =>
        porTema[i] ? { ...t, juegos: [...t.juegos, ...porTema[i]] } : t,
      )
      for (const i of Object.keys(porTema))
        if (!out[area][0][i]) throw new Error(`nuevos: ${g}.° ${area} no tiene el tema ${i}`)
      out[area] = [tri1, ...out[area].slice(1)]
    }
  }
  return out
}
export const CARTILLA_SEC = Object.fromEntries(
  [1, 2, 3, 4, 5, 6].map((g) => [
    g,
    // Aprender haciendo (dueño, 30-12-2026): lo práctico va primero en su tema.
    conPractica(conNuevos(g, Object.assign({}, ...PARTES.map((p) => p[g] ?? {}))), PRACTICA_SEC[g]),
  ]),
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

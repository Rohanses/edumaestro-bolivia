/**
 * «Mi cartilla» de Secundaria: sus temas y cómo se abre cada juego. Se
 * registra al cargarse (lo importa FamiliaSecundaria.jsx), así un niño de
 * Primaria no descarga los juegos de Secundaria (22-12-2026).
 */
import { CARTILLA_SEC, MATERIAS_SEC } from '../familiaSecundaria/juegosCartillaSec.js'
import { armarRonda, juegosCap } from '../familiaSecundaria/rondasSecundaria.js'
import { juegoCiencia } from './ciencias.js'
import './cienciasSecundaria.js'
import { claveJuego, registrarCartilla } from './cartilla.js'

/** En Secundaria todo el 1.er trimestre es gratis, menos Lenguaje y Matemática. */
const todoElTrimestre = (area) => area !== 'lyc' && area !== 'mat'

function resolverSecundaria(j, grado) {
  const [id, clave] = j
  if (id === 'sec-lec' || id === 'sec-log') {
    const v = juegosCap(id).find((x) => x.clave === clave)
    if (!v) return null
    return { clave: claveJuego(j), nombre: v.nombre, capacidad: id, variante: clave }
  }
  if (id !== 'ciencia') return null
  const c = juegoCiencia(clave)
  if (!c || c.grado !== Number(grado) || !c.sec) return null
  return { clave: claveJuego(j), nombre: c.nombre, ciencia: c.id, emoji: c.emoji }
}

registrarCartilla('Secundaria', {
  cartilla: CARTILLA_SEC,
  materias: MATERIAS_SEC,
  todoElTrimestre,
  resolver: resolverSecundaria,
  // Para la prueba del tema: ejercicios del juego, en su nivel del medio.
  preguntas: (j, grado) =>
    j.capacidad ? armarRonda(j.capacidad, 'P', { variante: j.variante, grado: Number(grado) }) : [],
})

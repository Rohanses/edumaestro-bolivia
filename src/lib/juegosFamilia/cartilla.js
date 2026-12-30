/**
 * La cartilla de 1.° a 3.° de Primaria (dueño, 19-12-2026: «convertir CHISPA
 * en una cartilla con juegos por grado y materia»). Los mismos juegos de
 * siempre, ordenados como los ve el niño en la escuela: grado → materia →
 * trimestre → tema. Antes estaban sólo por aprendizaje fundamental y un papá no
 * podía buscar «lo que mi hijo ve esta semana en el colegio».
 *
 * Plan: https://claude.ai/artifact/GtR3dzpif5ps1Vo4Zus3ar. Los temas de 2.° y
 * 3.° salen de los Textos de aprendizaje oficiales 2025 del Ministerio; los de
 * 1.°, del Programa de Estudio 2014 y de los aprendizajes que ya usa la app (el
 * texto 2025 de 1.° no se pudo abrir: conviene compararlo antes de 2027).
 *
 * La cartilla NO cambia el avance: cada juego sigue sumando a su aprendizaje
 * fundamental (escalera, chispas, informe del profe). Sólo cambia el orden.
 *
 * Un juego es:
 *   ['mat-1-n-f0', 'vecinos']  un juego del camino (null = el de siempre)
 *   ['patio', 'geoplano']       un juego del patio, del grado del niño
 *   ['voz', 'arma-carta']       hablar, leer en voz alta o escribir (vozYLetras.js)
 *   { pronto: 'Nombre', que: '…' }  juego nuevo del plan, todavía sin hacer
 *                                   (en 1.° a 3.° ya no queda ninguno)
 * Sólo se ponen juegos del MISMO grado: uno de otro grado movería la escalera
 * de un aprendizaje que no es el suyo.
 */

import { anotarJuego } from './semanaFamilia.js'

// Cada nivel registra sus temas al cargarse (cartillaPrimaria.js,
// cartillaSecundaria.js): este archivo es liviano y no arrastra ningún juego.
const NIVELES = {}
/** Lo llama el archivo de cada nivel al cargarse. */
export function registrarCartilla(
  nivel,
  { cartilla, materias, todoElTrimestre, resolver, preguntas },
) {
  NIVELES[nivel] = { cartilla, materias, todoElTrimestre, resolver, preguntas }
}

/**
 * Las materias de la cartilla, en el orden de las pestañas. Naturales y
 * Sociales no tienen aprendizaje del Anexo 1: sus juegos dan sólo la medalla
 * del tema (sin chispas ni escalera).
 */
export const MATERIAS_CARTILLA = {
  mat: { nombre: 'Matemática', icono: 'ic-numeros' },
  cyl: { nombre: 'Lenguaje', icono: 'ic-letras' },
  cn: { nombre: 'Naturales', emoji: '🌱', largo: 'Ciencias Naturales' },
  cs: { nombre: 'Sociales', emoji: '🗺️', largo: 'Ciencias Sociales' },
  ing: { nombre: 'Inglés', emoji: '🔤', largo: 'Inglés' },
  val: { nombre: 'Valores', emoji: '🕊️', largo: 'Valores, espiritualidades y religiones' },
  mus: { nombre: 'Música', emoji: '🎵', largo: 'Educación Musical' },
  tec: { nombre: 'Técnica', emoji: '🛠️', largo: 'Técnica Tecnológica' },
  art: { nombre: 'Artes', emoji: '🎨', largo: 'Artes Plásticas y Visuales' },
  ef: { nombre: 'Ed. Física', emoji: '⚽', largo: 'Educación Física y Deportes' },
}
const nivelDe = (nivel) => (nivel === 'Secundaria' ? 'Secundaria' : 'Primaria')
const cartillaDe = (nivel) => NIVELES[nivelDe(nivel)]?.cartilla ?? {}

/** ¿Este grado tiene cartilla? */
export const tieneCartilla = (grado, nivel = 'Primaria') =>
  Boolean(cartillaDe(nivel)[Number(grado)])

/** Las pestañas del grado: sólo las materias que tienen temas en ese grado. */
export function materiasDe(grado, nivel = 'Primaria') {
  const delGrado = cartillaDe(nivel)[Number(grado)] ?? {}
  const todas = NIVELES[nivelDe(nivel)]?.materias ?? {}
  return Object.fromEntries(Object.entries(todas).filter(([k]) => delGrado[k]?.length))
}

/**
 * Trimestre del calendario escolar boliviano por fecha (AAAA-MM-DD). Febrero a
 * mayo: 1.°; junio a agosto (con el descanso de invierno): 2.°; septiembre a
 * diciembre: 3.°. Enero son vacaciones: se muestra el 1.° para empezar.
 */
export function trimestreDe(fecha) {
  const m = Number(String(fecha).slice(5, 7))
  if (m >= 9) return 3
  if (m >= 6) return 2
  return 1
}

/** Clave estable de un juego de la cartilla (para marcarlo como jugado). */
export const claveJuego = (j) => (Array.isArray(j) ? `${j[0]}:${j[1] ?? ''}` : null)

/**
 * Un juego de la cartilla, listo para mostrar: nombre, a qué aprendizaje suma
 * y cómo se abre. Null si ya no existe (la prueba lo vigila) o si su nivel
 * todavía no se cargó.
 */
export function resolverJuego(j, grado, nivel = 'Primaria') {
  if (!Array.isArray(j)) return { clave: null, nombre: j.pronto, que: j.que, pronto: true }
  return NIVELES[nivelDe(nivel)]?.resolver(j, grado) ?? null
}

/**
 * Ejercicios de un juego del camino (Primaria) o de una capacidad (Secundaria),
 * para la prueba del tema (pruebaTema.js). Cada nivel sabe armar los suyos.
 */
export function preguntasDeJuego(j, grado, nivel = 'Primaria') {
  return NIVELES[nivelDe(nivel)]?.preguntas?.(j, grado) ?? []
}

/** Los temas de una materia y grado, numerados de corrido como en el texto. */
export function temasDe(grado, area, nivel = 'Primaria') {
  const tris = cartillaDe(nivel)[Number(grado)]?.[area] ?? []
  const todoElTrimestre = NIVELES[nivelDe(nivel)]?.todoElTrimestre(area) ?? false
  let n = 0
  return tris.map((temas, t) =>
    temas.map((tema) => {
      n += 1
      // Naturales y Sociales: el primer tema de cada grado es gratis, como en
      // lectura y matemática (allá lo decide el aprendizaje de cada juego).
      const libre = todoElTrimestre ? t === 0 : n === 1
      const juegos = tema.juegos
        .map((j) => resolverJuego(j, grado, nivel))
        .filter(Boolean)
        .map((j) => (j.ciencia || j.capacidad ? { ...j, libre } : j))
      return { ...tema, n, trimestre: t + 1, juegos }
    }),
  )
}

// ── lo jugado desde la cartilla (en el celular, como la ronda en curso) ─────
const claveLS = (hijoId) => `familia-cartilla:${hijoId}`

export function leerJugados(hijoId) {
  try {
    return new Set(JSON.parse(localStorage.getItem(claveLS(hijoId)) || '[]'))
  } catch {
    return new Set()
  }
}

// Lo que se marca aquí también va a la cuenta (progreso.js lo registra): así
// las medallas no se pierden al cambiar de celular (22-12-2026).
let alMarcar = null
/** progreso.js lo llama al cargarse para subir cada juego marcado a la cuenta. */
export function alMarcarJugado(fn) {
  alMarcar = fn
}

/** Guarda en este celular la lista completa (la usa la sincronización). */
export function guardarJugados(hijoId, jugados) {
  try {
    localStorage.setItem(claveLS(hijoId), JSON.stringify([...jugados]))
  } catch {
    /* sin almacenamiento: la cartilla igual se juega */
  }
}

// El reto de vacaciones (retoVacaciones.js) se entera de cada juego que
// termina y agrega la marca de su día a la misma lista.
let alJugar = null
export function alJugarDesdeCartilla(fn) {
  alJugar = fn
}

export function marcarJugado(hijoId, clave) {
  if (!clave) return
  // Para «La semana de…» de los papás: cada vez que juega, aunque repita.
  anotarJuego(hijoId, clave)
  const s = leerJugados(hijoId)
  const nuevas = [clave, ...(alJugar?.(hijoId, clave) ?? [])].filter((c) => !s.has(c))
  if (!nuevas.length) return
  for (const c of nuevas) s.add(c)
  guardarJugados(hijoId, s)
  alMarcar?.(hijoId, [...s])
}

/** Medalla del tema: jugó al menos una vez cada juego que ya existe. */
export function avanceTema(tema, jugados) {
  const listos = tema.juegos.filter((j) => !j.pronto)
  const hechos = listos.filter((j) => jugados.has(j.clave)).length
  return { hechos, total: listos.length, medalla: listos.length > 0 && hechos === listos.length }
}

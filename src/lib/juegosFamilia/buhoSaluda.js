/**
 * El búho saluda (paquete de mejoras CHISPAS, 30-12-2026, maqueta «Main»):
 * al entrar, el búho saluda al niño por su nombre, en voz alta, y le hace UNA
 * pregunta: qué materia vio hoy en la escuela. Tocar la materia lleva directo
 * al tema de la cartilla que toca ahora. Así el juego de la casa acompaña lo
 * que se avanzó en clase, en vez de ir por su lado.
 *
 * Todo sale de la cartilla y de la lista de juegos jugados: sin tabla nueva.
 */
import { avanceTema, materiasDe, temasDe, trimestreDe } from './cartilla.js'

/** Las cuatro de todos los días primero; las demás van en «Otra materia». */
export const MATERIAS_BUHO = ['mat', 'cyl', 'cn', 'cs', 'art']

export function saludoDeHora(hora) {
  if (hora < 12) return 'Buenos días'
  if (hora < 19) return 'Buenas tardes'
  return 'Buenas noches'
}

/**
 * Sábado, domingo y las vacaciones (diciembre y enero) no hubo clases: ahí no
 * tiene sentido preguntar qué vio en la escuela.
 */
export function huboClases(fecha) {
  const d = new Date(`${fecha}T12:00:00`)
  const dia = d.getDay()
  const mes = d.getMonth() + 1
  return dia !== 0 && dia !== 6 && mes !== 12 && mes !== 1
}

export function preguntaDelBuho(fecha, nivel = 'Primaria') {
  if (!huboClases(fecha)) return '¿Qué materia quieres repasar hoy?'
  return nivel === 'Secundaria'
    ? '¿Qué materia pasaste hoy en el colegio?'
    : '¿Qué materia viste hoy en la escuela?'
}

/** Las materias del grado que muestra el búho (con cartilla y en este orden). */
export function materiasDelBuho(grado, nivel = 'Primaria') {
  const todas = materiasDe(grado, nivel)
  const primero = MATERIAS_BUHO.filter((k) => todas[k])
  return { primero, otras: Object.keys(todas).filter((k) => !primero.includes(k)) }
}

/**
 * El tema que dejó a medias en el trimestre de ahora (empezó y no terminó),
 * para el botón «Sigue donde quedaste». Si no hay, null.
 */
export function sigueDondeQuedaste(grado, nivel, fecha, jugados) {
  const tri = trimestreDe(fecha)
  for (const area of Object.keys(materiasDe(grado, nivel))) {
    for (const tema of temasDe(grado, area, nivel)[tri - 1] ?? []) {
      const av = avanceTema(tema, jugados)
      if (av.hechos > 0 && !av.medalla) return { area, tema, ...av, tri }
    }
  }
  return null
}

/** Medallas de tema del trimestre de ahora, en todas las materias. */
export function medallasDelTrimestre(grado, nivel, fecha, jugados) {
  const tri = trimestreDe(fecha)
  let ganadas = 0
  let total = 0
  for (const area of Object.keys(materiasDe(grado, nivel))) {
    for (const tema of temasDe(grado, area, nivel)[tri - 1] ?? []) {
      const av = avanceTema(tema, jugados)
      if (!av.total) continue
      total += 1
      if (av.medalla) ganadas += 1
    }
  }
  return { ganadas, total, tri }
}

/**
 * El búho habla solo una vez al día por niño (después, con el botón 🔊): si
 * hablara cada vez que se vuelve a esta pantalla, cansaría.
 */
export function yaSaludoHoy(hijoId, fecha) {
  try {
    return localStorage.getItem(`familia-buho:${hijoId}`) === fecha
  } catch {
    return true
  }
}

export function marcarSaludo(hijoId, fecha) {
  try {
    localStorage.setItem(`familia-buho:${hijoId}`, fecha)
  } catch {
    // sin almacenamiento: volverá a saludar, no pasa nada
  }
}

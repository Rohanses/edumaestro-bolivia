/**
 * Todos los grados juntos, para las pruebas y los scripts. La app NO importa
 * este archivo: baja cada grado aparte (../porGrado.js).
 */
import { JUEGOS as C1 } from './ciencia1.js'
import { JUEGOS as C2 } from './ciencia2.js'
import { JUEGOS as C3 } from './ciencia3.js'
import { JUEGOS as C4 } from './ciencia4.js'
import { JUEGOS as C5 } from './ciencia5.js'
import { JUEGOS as C6 } from './ciencia6.js'
import { RETOS as R1 } from './retos1.js'
import { RETOS as R2 } from './retos2.js'
import { RETOS as R3 } from './retos3.js'
import { RETOS as R4 } from './retos4.js'
import { RETOS as R5 } from './retos5.js'
import { RETOS as R6 } from './retos6.js'
import { registrarCiencias } from '../ciencias.js'
import { JUEGOS_PRACTICA_PRI } from '../practicaPrimaria.js'
import { registrarRetos } from '../miniRetos.js'

/** Ciencias, Inglés, Valores, Música, Técnica, Artes y Ed. Física, 1.° a 6.°. */
export const TODOS_CIENCIA = [...C1, ...C2, ...C3, ...C4, ...C5, ...C6, ...JUEGOS_PRACTICA_PRI]
/** Sólo Ciencias Naturales y Sociales (lo que antes era cienciasDatos.js). */
export const CIENCIA_CN_CS = TODOS_CIENCIA.filter((j) => j.area === 'cn' || j.area === 'cs')
export const TODOS_RETOS = { ...R1, ...R2, ...R3, ...R4, ...R5, ...R6 }

/** Deja todo en memoria, como si el niño fuera de cada grado. */
export function registrarTodo() {
  registrarCiencias(TODOS_CIENCIA)
  registrarRetos(TODOS_RETOS)
}

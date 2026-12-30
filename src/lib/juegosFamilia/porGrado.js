/**
 * Lo de Primaria que depende del grado y se baja aparte, al entrar un niño de
 * ese grado (dueño, 22-12-2026: «haz crecer la base de CHISPA evitando
 * costos»; 25-12-2026: «avanza con lo demás»). Antes el celular bajaba los
 * juegos de Ciencias, Inglés, Valores, Música, Técnica, Artes y Ed. Física de
 * los seis grados, y los mini retos de todos, aunque el niño fuera de 2.°.
 *
 * - Juegos de ciencias y demás materias: sólo los del grado. La cartilla pone
 *   juegos del mismo grado nada más (cartillaPrimaria.js), así que no hace
 *   falta otro.
 * - Mini retos: los del grado y los de al lado, porque el camino también abre
 *   la base del grado anterior y el reto del grado siguiente.
 *
 * Cada trozo se registra en su lista al cargarse (ciencias.js, miniRetos.js);
 * cargar dos veces el mismo grado no duplica nada.
 */
import { registrarCiencias } from './ciencias.js'
import { registrarRetos } from './miniRetos.js'
import { JUEGOS_PRACTICA_PRI } from './practicaPrimaria.js'

// Rutas escritas una por una: Vite sólo parte en trozos un import() que ve.
const CIENCIA = {
  1: () => import('./porGrado/ciencia1.js'),
  2: () => import('./porGrado/ciencia2.js'),
  3: () => import('./porGrado/ciencia3.js'),
  4: () => import('./porGrado/ciencia4.js'),
  5: () => import('./porGrado/ciencia5.js'),
  6: () => import('./porGrado/ciencia6.js'),
}
const RETOS = {
  1: () => import('./porGrado/retos1.js'),
  2: () => import('./porGrado/retos2.js'),
  3: () => import('./porGrado/retos3.js'),
  4: () => import('./porGrado/retos4.js'),
  5: () => import('./porGrado/retos5.js'),
  6: () => import('./porGrado/retos6.js'),
}

const enCurso = new Map()
const listos = new Set()

/** El grado ya está en memoria: se puede dibujar sin esperar. */
export const gradoListo = (grado) => listos.has(Number(grado))

/**
 * Baja lo del grado (una sola vez). Si falla la red, se puede volver a
 * intentar: la promesa fallida no se guarda.
 */
export function cargarGrado(grado) {
  const g = Number(grado)
  if (!CIENCIA[g]) return Promise.resolve()
  if (listos.has(g)) return Promise.resolve()
  if (!enCurso.has(g)) {
    const vecinos = [g - 1, g, g + 1].filter((x) => RETOS[x])
    const p = Promise.all([
      CIENCIA[g]().then((m) => {
        registrarCiencias(m.JUEGOS)
        // Aprender haciendo (30-12-2026): los prácticos del grado, que viven aparte.
        registrarCiencias(JUEGOS_PRACTICA_PRI.filter((j) => j.grado === g))
      }),
      ...vecinos.map((x) => RETOS[x]().then((m) => registrarRetos(m.RETOS))),
    ]).then(
      () => {
        listos.add(g)
        enCurso.delete(g)
      },
      (e) => {
        enCurso.delete(g)
        throw e
      },
    )
    enCurso.set(g, p)
  }
  return enCurso.get(g)
}

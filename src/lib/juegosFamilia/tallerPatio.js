/**
 * El taller del Patio de juegos (dueño, 30-12-2026: «¿y en el patio de juegos
 * también?»). Las actividades prácticas de Artes, Ed. Física, Música y Ciencias
 * viven en la cartilla, pero el patio es lo que abre el niño que no tiene la
 * cartilla del colegio: ahí tienen que estar a la vista, sin buscar el tema.
 *
 * Sale de la misma cartilla (temasDe), no de una lista aparte, para que el
 * candado sea el mismo: lo que es gratis en la cartilla es gratis acá.
 */
import { MATERIAS_CARTILLA, temasDe } from './cartilla.js'
import { NOMBRE_MOLDE, juegoCiencia } from './ciencias.js'
import { MOLDES_PRACTICA } from './practica.js'

/** Las prácticas, y el ritmo con palmadas: también es hacer. */
const MOLDES_TALLER = [...MOLDES_PRACTICA, 'ritmo']

/** En este orden: lo que más pedía práctica primero (Artes, Ed. Física). */
export const AREAS_TALLER = ['art', 'ef', 'mus', 'cn']

/**
 * Las actividades prácticas del grado, por materia:
 * [{ area, nombre, emoji, juegos: [{ ciencia, nombre, emoji, libre, tema, tipo }] }]
 */
export function tallerDelPatio(grado) {
  return AREAS_TALLER.map((area) => {
    const juegos = temasDe(grado, area)
      .flat()
      .flatMap((t) =>
        t.juegos
          .filter((j) => j.ciencia && MOLDES_TALLER.includes(juegoCiencia(j.ciencia)?.molde))
          .map((j) => {
            const molde = juegoCiencia(j.ciencia).molde
            return { ...j, tema: t.titulo, tipo: NOMBRE_MOLDE[molde] }
          }),
      )
    const m = MATERIAS_CARTILLA[area]
    return { area, nombre: m.largo ?? m.nombre, emoji: m.emoji, juegos }
  }).filter((a) => a.juegos.length)
}

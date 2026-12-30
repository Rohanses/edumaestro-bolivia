import { describe, expect, it } from 'vitest'
import './cartillaPrimaria.js'
import { registrarTodo } from './porGrado/todos.js'
import { JUEGOS_PRACTICA_PRI } from './practicaPrimaria.js'
import { AREAS_TALLER, tallerDelPatio } from './tallerPatio.js'
import { juegoCiencia } from './ciencias.js'

registrarTodo()

/**
 * Dueño, 30-12-2026: «¿y en el patio de juegos también?». El niño sin la
 * cartilla del colegio entra por el patio: ahí tiene que encontrar TODO lo
 * práctico de su grado, y sólo de su grado.
 */
describe('taller del patio', () => {
  for (const g of [1, 2, 3, 4, 5, 6]) {
    it(`${g}.° de Primaria: todas las prácticas del grado, por materia`, () => {
      const taller = tallerDelPatio(g)
      expect(taller.map((a) => a.area)).toEqual(AREAS_TALLER)
      for (const a of taller)
        for (const j of a.juegos)
          expect(['color', 'tecnica', 'sesion', 'melodia', 'experimento', 'ritmo']).toContain(
            juegoCiencia(j.ciencia).molde,
          )
      const ids = taller.flatMap((a) => a.juegos.map((j) => j.ciencia)).sort()
      const esperados = JUEGOS_PRACTICA_PRI.filter(
        (j) => j.grado === g && AREAS_TALLER.includes(j.area) && j.molde !== 'reto',
      )
        .map((j) => j.id)
        .sort()
      // Todas las prácticas del grado, y también los ritmos con palmadas.
      for (const id of esperados) expect(ids).toContain(id)
      for (const a of taller) for (const j of a.juegos) expect(j.tipo).toBeTruthy()
    })
  }
})

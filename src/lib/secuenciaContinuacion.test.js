import { describe, expect, it } from 'vitest'
import { NOTA_CONTINUACION, esContinuacion, primeroLaInicial } from './secuenciaContinuacion.js'
import { AREAS_DOS_SEMANAS, temasDeArea, topeSugerido } from './temasSugeridos.js'

const inicial = { id: 'a', notas: '' }
const continuacion = {
  id: 'b',
  notas: `${NOTA_CONTINUACION} (segunda semana) del contenido oficial`,
}

describe('la segunda semana de un contenido de dos semanas', () => {
  it('la continuación va después de la inicial aunque se use más', () => {
    // Llegan ordenadas por uso: aquí la continuación vino primero.
    expect(primeroLaInicial([continuacion, inicial]).map((s) => s.id)).toEqual(['a', 'b'])
    expect(esContinuacion(continuacion)).toBe(true)
    expect(esContinuacion(inicial)).toBe(false)
  })

  it('en un área de dos semanas por secuencia se sugiere 1 tema por PDC; en las demás, los del PDC', () => {
    AREAS_DOS_SEMANAS.Primaria.push('Área de prueba')
    try {
      expect(topeSugerido('Área de prueba', 'Primaria', 4)).toBe(1)
      expect(topeSugerido('Área de prueba', 'Primaria', 1)).toBe(1)
      expect(topeSugerido('Matemática', 'Primaria', 4)).toBe(4)
      expect(topeSugerido('Área de prueba', 'Secundaria', 4)).toBe(4)
      const catalogo = [1, 2, 3, 4, 5].map((i) => ({
        id: `t${i}`,
        titulo: `T${i}`,
        nivel: 'Primaria',
      }))
      // El PDC 2 del trimestre lleva el 2.º tema; el 3, el 3.º.
      expect(
        temasDeArea({ area: 'Área de prueba' }, catalogo, 4, 2).temas.map((t) => t.id),
      ).toEqual(['t2'])
      expect(
        temasDeArea({ area: 'Área de prueba' }, catalogo, 4, 3).temas.map((t) => t.id),
      ).toEqual(['t3'])
      // Lo que el maestro eligió a mano no se recorta.
      const propios = catalogo.slice(0, 4)
      expect(
        temasDeArea({ area: 'Área de prueba', temas: propios }, catalogo, 4).temas,
      ).toHaveLength(4)
    } finally {
      AREAS_DOS_SEMANAS.Primaria.pop()
    }
  })
})

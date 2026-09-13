import { describe, it, expect } from 'vitest'
import { agruparPDCs, masReciente, proximoPDC } from './misPDC.js'

let n = 0
const pdc = (extra) => ({
  id: `p${++n}`,
  nivel: 'Secundaria',
  area: 'Matemática',
  grado: '2° A',
  trimestre: 3,
  num_pdc: 1,
  created_at: '2026-09-01T10:00:00Z',
  ...extra,
})

describe('Mis PDC agrupados como los piensa el maestro', () => {
  it('por trimestre, el más reciente primero, y dentro por materia y grado', () => {
    const bloques = agruparPDCs([
      pdc({ trimestre: 2, created_at: '2026-06-01T10:00:00Z' }),
      pdc({ num_pdc: 1 }),
      pdc({ num_pdc: 2, created_at: '2026-09-10T10:00:00Z' }),
      pdc({ area: 'Física', grado: '3°', created_at: '2026-09-05T10:00:00Z' }),
    ])
    expect(bloques.map((b) => b.trimestre)).toEqual([3, 2])
    expect(bloques[0].total).toBe(3)
    expect(bloques[0].filas.map((f) => f.areas[0])).toEqual(['Matemática', 'Física'])
    expect(bloques[0].filas[0].numeros.map((x) => x.num)).toEqual([1, 2])
  })

  it('el mismo N° guardado varias veces es un casillero con sus versiones', () => {
    const [bloque] = agruparPDCs([
      pdc({ num_pdc: 1, created_at: '2026-09-01T10:00:00Z' }),
      pdc({ id: 'nuevo', num_pdc: 1, created_at: '2026-09-03T10:00:00Z' }),
    ])
    const [casillero] = bloque.filas[0].numeros
    expect(casillero.versiones).toHaveLength(2)
    expect(casillero.versiones[0].id).toBe('nuevo')
  })

  it('un PDC de varias áreas no se mezcla con el de una sola', () => {
    const [bloque] = agruparPDCs([
      pdc({ nivel: 'Primaria', pdc_areas: [{ area: 'Matemática' }, { area: 'Ciencias Naturales' }] }),
      pdc({ nivel: 'Primaria', pdc_areas: [{ area: 'Matemática' }] }),
    ])
    expect(bloque.filas).toHaveLength(2)
  })
})

describe('el que sigue', () => {
  it('ofrece el N° siguiente al más alto guardado', () => {
    const [bloque] = agruparPDCs([pdc({ num_pdc: 1 }), pdc({ num_pdc: 2 })])
    expect(bloque.filas[0].siguiente.datos.num_pdc).toBe(3)
  })

  it('después del PDC 3 propone el primero del trimestre siguiente', () => {
    const [bloque] = agruparPDCs([pdc({ trimestre: 2, num_pdc: 3 })])
    expect(bloque.filas[0].siguiente.datos).toMatchObject({ trimestre: 3, num_pdc: 1 })
  })

  it('al final del año no hay siguiente', () => {
    const [bloque] = agruparPDCs([pdc({ trimestre: 3, num_pdc: 3 })])
    expect(bloque.filas[0].siguiente).toBeNull()
  })

  it('en Inicio sólo se propone lo del trimestre más reciente', () => {
    const toca = proximoPDC([
      pdc({ trimestre: 2, num_pdc: 1, created_at: '2026-06-01T10:00:00Z' }),
      pdc({ trimestre: 3, num_pdc: 3, area: 'Física' }),
    ])
    // El T3 de Física ya está completo y el año termina: nada que proponer, y
    // NO se vuelve a proponer el PDC 2 del trimestre pasado.
    expect(toca).toBeNull()
    expect(proximoPDC([pdc({ num_pdc: 1 })]).siguiente.datos.num_pdc).toBe(2)
  })

  it('el más reciente es el que se abre al entrar', () => {
    const lista = [pdc({ created_at: '2026-09-01T10:00:00Z' }), pdc({ id: 'ultimo', created_at: '2026-09-12T10:00:00Z' })]
    expect(masReciente(lista).id).toBe('ultimo')
  })
})

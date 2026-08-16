import { describe, it, expect } from 'vitest'
import { seleccionInicialTemas, areasEnBlanco, MAX_TEMAS } from './temasSugeridos.js'

// El catálogo llega ordenado por semana_sugerida (así lo pide fetchContenidos),
// así que el orden de esta lista es el orden en que se dictan.
const catalogo = {
  Matemática: [
    { id: 'm1', titulo: 'Semana 1' },
    { id: 'm2', titulo: 'Semana 2' },
    { id: 'm3', titulo: 'Semana 3' },
    { id: 'm4', titulo: 'Semana 4' },
    { id: 'm5', titulo: 'Extra' },
  ],
  'Educación Física y Deportes': [{ id: 'e1', titulo: 'Atletismo' }],
  'Lengua Originaria': [],
}

describe('seleccionInicialTemas', () => {
  it('propone los primeros temas del catálogo cuando el área está vacía', () => {
    const sel = seleccionInicialTemas([{ area: 'Matemática' }], catalogo)
    expect(sel['Matemática']).toEqual(['m1', 'm2', 'm3', 'm4'])
  })

  it('no propone más del tope aunque el catálogo tenga más', () => {
    const sel = seleccionInicialTemas([{ area: 'Matemática' }], catalogo)
    expect(sel['Matemática']).toHaveLength(MAX_TEMAS)
  })

  it('respeta lo que el maestro ya eligió en vez de pisarlo', () => {
    const areas = [{ area: 'Matemática', temas: [{ id: 'm5' }] }]
    expect(seleccionInicialTemas(areas, catalogo)['Matemática']).toEqual(['m5'])
  })

  it('propone lo que haya cuando el catálogo tiene menos que el tope', () => {
    const sel = seleccionInicialTemas([{ area: 'Educación Física y Deportes' }], catalogo)
    expect(sel['Educación Física y Deportes']).toEqual(['e1'])
  })

  it('deja vacía el área sin catálogo, sin romperse', () => {
    const sel = seleccionInicialTemas([{ area: 'Lengua Originaria' }], catalogo)
    expect(sel['Lengua Originaria']).toEqual([])
  })

  it('cubre todas las áreas de un PDC que mezcla troncales y especialidad', () => {
    const sel = seleccionInicialTemas(
      [{ area: 'Matemática' }, { area: 'Educación Física y Deportes' }],
      catalogo,
    )
    expect(Object.keys(sel)).toEqual(['Matemática', 'Educación Física y Deportes'])
  })

  it('tolera listas vacías', () => {
    expect(seleccionInicialTemas()).toEqual({})
  })
})

describe('areasEnBlanco', () => {
  const areas = [{ area: 'Matemática' }, { area: 'Lengua Originaria' }]

  it('avisa del área que el maestro dejó sin temas', () => {
    const sel = { Matemática: [], 'Lengua Originaria': [] }
    expect(areasEnBlanco(areas, catalogo, sel)).toEqual(['Matemática'])
  })

  it('NO avisa del área que simplemente no tiene catálogo', () => {
    // Lengua Originaria no aparece: sin temas que elegir, no es una decisión
    // del maestro y avisarlo sería ruido.
    const sel = { Matemática: ['m1'], 'Lengua Originaria': [] }
    expect(areasEnBlanco(areas, catalogo, sel)).toEqual([])
  })
})

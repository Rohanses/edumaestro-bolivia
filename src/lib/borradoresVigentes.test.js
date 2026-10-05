import { describe, expect, it } from 'vitest'
import { borradoresVigentes, copiasDe, hayBorradorDe } from './borradoresVigentes.js'

const borrador = (id, actualizado_en, datos = {}, areas = ['Matemática']) => ({
  id,
  actualizado_en,
  payload: {
    datos: { nivel: 'Primaria', grado: '4°', paralelo: '', trimestre: '3', num_pdc: '2', ...datos },
    pdc: { areas: areas.map((area) => ({ area })) },
  },
})
const pdc = (created_at, extra = {}) => ({
  nivel: 'Primaria',
  grado: '4° A, B y C',
  trimestre: 3,
  num_pdc: 2,
  area: 'Matemática',
  pdc_areas: [{ area: 'Matemática' }],
  created_at,
  ...extra,
})

describe('PDC sin terminar', () => {
  it('no muestra el borrador de un PDC que ya se descargó después', () => {
    const b = borrador('b1', '2026-10-01T10:00:00Z')
    expect(borradoresVigentes([b], [pdc('2026-10-01T10:00:20Z')])).toEqual([])
  })

  it('sí lo muestra si se volvió a tocar después de descargarlo', () => {
    const b = borrador('b1', '2026-10-03T10:00:00Z')
    expect(borradoresVigentes([b], [pdc('2026-10-01T10:00:00Z')])).toEqual([b])
  })

  it('un PDC de otra materia, mismo curso y N°, no lo esconde', () => {
    const b = borrador('b1', '2026-10-01T10:00:00Z', {}, ['Comunicación y Lenguajes'])
    expect(borradoresVigentes([b], [pdc('2026-10-02T00:00:00Z')])).toEqual([b])
  })

  it('de varias copias del mismo PDC queda la más reciente', () => {
    const viejo = borrador('b1', '2026-10-01T10:00:00Z')
    const nuevo = borrador('b2', '2026-10-02T10:00:00Z')
    const otro = borrador('b3', '2026-10-01T09:00:00Z', { num_pdc: '3' })
    expect(borradoresVigentes([viejo, nuevo, otro], []).map((b) => b.id)).toEqual(['b2', 'b3'])
    expect(copiasDe(nuevo, [viejo, nuevo, otro]).map((b) => b.id)).toEqual(['b1'])
  })

  it('sabe si el PDC que «toca» ya está empezado', () => {
    const b = borrador('b1', '2026-10-01T10:00:00Z')
    expect(hayBorradorDe([b], { nivel: 'Primaria', grado: '4° A', trimestre: 3, num_pdc: 2 })).toBe(
      true,
    )
    expect(hayBorradorDe([b], { nivel: 'Primaria', grado: '4°', trimestre: 3, num_pdc: 3 })).toBe(
      false,
    )
  })
})

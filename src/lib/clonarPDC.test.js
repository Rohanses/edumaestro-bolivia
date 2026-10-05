// @vitest-environment happy-dom
import { afterEach, describe, expect, it } from 'vitest'
import { clonarPDCComoBorrador } from './clonarPDC.js'

afterEach(() => localStorage.clear())

const guardado = {
  id: 'p1',
  nivel: 'Primaria',
  grado: '4° A',
  trimestre: 3,
  num_pdc: 2,
  pdc_areas: [{ area: 'Educación Física y Deportes', semanas: [] }],
  adaptaciones: { general: 'Ubicarlo adelante.', significativas: [{ tipo: 'Discapacidad' }] },
}
const leer = () => JSON.parse(localStorage.getItem('edumaestro:borrador-pdc'))

describe('volver a armar un PDC', () => {
  it('conserva sus adaptaciones (antes se borraban)', () => {
    clonarPDCComoBorrador(guardado, { reemplazar: true })
    expect(leer().pdc.adaptaciones).toEqual(guardado.adaptaciones)
    expect(leer().pdcGuardadoId).toBe('p1')
  })

  it('puede pasar a ser para varios paralelos', () => {
    clonarPDCComoBorrador(guardado, { reemplazar: true, grado: '4° A, B y C' })
    expect(leer().datos.grado).toBe('4° A, B y C')
  })
})

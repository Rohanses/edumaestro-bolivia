import { describe, expect, it } from 'vitest'
import { nombreCuaderno } from './nombreCuaderno.js'

describe('el nombre de los archivos del cuaderno', () => {
  const config = { area: 'Educación Física y Deportes', gestion: '2026' }
  const g = (grade, parallel) => ({ grade, parallel })

  it('lleva área, cursos, trimestres y gestión', () => {
    const nombre = nombreCuaderno('cuaderno-pedagogico', {
      config,
      grupos: [g('5', 'A'), g('6', 'B')],
      periodos: [{ id: 'trimestre-3' }],
    })
    expect(nombre).toBe('cuaderno-pedagogico-ed-fisica-5a-6b-T3-2026.pdf')
  })

  it('el de otro curso u otro trimestre ya no se llama igual', () => {
    const a = nombreCuaderno('cuaderno-pedagogico', {
      config,
      grupos: [g('5', 'A')],
      periodos: [{ id: 'trimestre-2' }],
    })
    const b = nombreCuaderno('cuaderno-pedagogico', {
      config,
      grupos: [g('5', 'A')],
      periodos: [{ id: 'trimestre-3' }],
    })
    const c = nombreCuaderno('cuaderno-pedagogico', {
      config,
      grupos: [g('6', 'A')],
      periodos: [{ id: 'trimestre-3' }],
    })
    expect(new Set([a, b, c]).size).toBe(3)
  })

  it('con muchos cursos no se hace eterno', () => {
    const grupos = ['A', 'B', 'C', 'D', 'E', 'F'].map((p) => g('4', p))
    const nombre = nombreCuaderno('credenciales', { config, grupos, ext: 'pdf' })
    expect(nombre).toBe('credenciales-ed-fisica-4a-4b-4c-y-3-mas-2026.pdf')
  })
})

describe('con dos unidades educativas', () => {
  it('el mismo curso de dos escuelas ya no se llama igual', () => {
    const base = { area: 'Educación Física', gestion: '2026' }
    const a = nombreCuaderno('cuaderno-pedagogico', {
      config: { ...base, institucion: 'U.E. Simón Bolívar B' },
      grupos: [{ grade: '5', parallel: 'A' }],
    })
    const b = nombreCuaderno('cuaderno-pedagogico', {
      config: { ...base, institucion: 'Unidad Educativa Junín' },
      grupos: [{ grade: '5', parallel: 'A' }],
    })
    expect(a).toBe('cuaderno-pedagogico-simon-bolivar-ed-fisica-5a-2026.pdf')
    expect(b).toBe('cuaderno-pedagogico-junin-ed-fisica-5a-2026.pdf')
  })
})

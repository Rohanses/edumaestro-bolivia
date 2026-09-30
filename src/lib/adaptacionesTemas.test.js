import { describe, expect, it } from 'vitest'
import { etiquetaFila, necesidadConCantidad } from './adaptacionesTemas.js'

describe('una fila por necesidad', () => {
  it('se rotula con cuántos la comparten, sin nombres', () => {
    expect(etiquetaFila({ tipo: 'TDAH' }, 1)).toBe('Estudiante 2')
    expect(etiquetaFila({ tipo: 'TDAH', cantidad: 3 }, 0)).toBe('3 estudiantes')
    expect(necesidadConCantidad({ tipo: 'Discapacidad', subtipo: 'Visual', cantidad: 2 })).toBe(
      'Discapacidad visual (2 estudiantes)',
    )
    expect(necesidadConCantidad({ tipo: 'TDAH' })).toBe('TDAH')
  })
})

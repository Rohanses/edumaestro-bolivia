import { describe, expect, it } from 'vitest'
import { baseDe, diasEnLeCuesta, trabado } from './base.js'

const ronda = (fecha, extra = {}) => ({ fecha, nivel: 'N', solo: 1, ayuda: 2, no: 3, ...extra })

describe('Primero la base', () => {
  it('la base es el mismo dominio del grado anterior; en 1.° no hay', () => {
    expect(baseDe('mat-3-n-f1').id).toBe('mat-2-n-f1')
    expect(baseDe('cyl-4-cl-f0').id).toBe('cyl-3-cl-f0')
    expect(baseDe('mat-1-n-f0')).toBeNull()
  })

  it('se traba con 3 días distintos en Le cuesta; la prueba y lo de casa no cuentan', () => {
    const pr = {
      nivel: 'N',
      historial: [
        { fecha: '2026-11-01', nivel: 'N', inicio: true },
        ronda('2026-11-01'),
        ronda('2026-11-01'),
        ronda('2026-11-02'),
        { fecha: '2026-11-03', nivel: 'N', casa: true, resultado: 'no' },
      ],
    }
    expect(diasEnLeCuesta(pr)).toBe(2)
    expect(trabado(pr)).toBe(false)
    pr.historial.push(ronda('2026-11-04'))
    expect(trabado(pr)).toBe(true)
    // Si ya subió, no se traba.
    expect(trabado({ ...pr, nivel: 'P' })).toBe(false)
  })
})

import { describe, expect, it } from 'vitest'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'
import { PREVIOS, baseDe, baseDeLaBase, diasEnLeCuesta, porqueBase, trabado } from './base.js'

const ronda = (fecha, extra = {}) => ({ fecha, nivel: 'N', solo: 1, ayuda: 2, no: 3, ...extra })

describe('Primero la base', () => {
  it('la base es el mismo dominio del grado anterior; en 1.° no hay', () => {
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

  it('en Matemática el mapa dice qué prepara cada aprendizaje, no el número del id', () => {
    // Antes: multiplicar (3.°) ← sumar y restar (2.°); enteros (6.°) ← fracciones (5.°).
    expect(baseDe('mat-3-n-f0').id).toBe('mat-2-n-f1') // comprensión básica de la multiplicación
    expect(baseDe('mat-6-n-f1').id).toBe('mat-5-n-f0')
    expect(baseDe('mat-3-n-f1').id).toBe('mat-2-n-f0')
    expect(porqueBase('mat-3-n-f0')).toContain('grupos iguales')
    expect(porqueBase('cyl-4-cl-f0')).toContain('3.°')
    expect(porqueBase('mat-1-n-f0')).toBe('')
  })

  it('el mapa es sano: cada previo existe, es de un grado anterior y de la misma área', () => {
    const ids = new Set(APRENDIZAJES.map((a) => a.id))
    const mat = APRENDIZAJES.filter(
      (a) => a.nivel === 'Primaria' && a.area === 'mat' && a.grado > 1,
    )
    expect(Object.keys(PREVIOS).sort()).toEqual(mat.map((a) => a.id).sort())
    for (const [id, [previo, porque]] of Object.entries(PREVIOS)) {
      expect(ids.has(previo)).toBe(true)
      expect(Number(previo.split('-')[1])).toBeLessThan(Number(id.split('-')[1]))
      expect(previo.split('-')[0]).toBe(id.split('-')[0])
      expect(porque.length).toBeGreaterThan(20)
    }
  })

  it('si la base también le cuesta, ofrece un escalón más atrás', () => {
    const pegado = {
      nivel: 'N',
      historial: ['2026-11-01', '2026-11-02', '2026-11-03'].map((f) => ronda(f)),
    }
    expect(baseDeLaBase('mat-3-n-f0', {})).toBeNull()
    expect(baseDeLaBase('mat-3-n-f0', { 'mat-2-n-f1': pegado }).id).toBe('mat-1-n-f1')
    expect(baseDeLaBase('mat-2-n-f1', { 'mat-1-n-f1': pegado })).toBeNull() // en 1.° no hay más atrás
  })
})

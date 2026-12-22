import { describe, expect, it } from 'vitest'
import { cerrarPrueba, cuentaPrueba, necesitaPrueba, ubicar } from './pruebaInicio.js'
import { armarPrueba } from './armarPrueba.js'
import { progresoVacio, rondasDeJuego } from './escalera.js'

const N6 = ['N', 'N', 'P', 'P', 'L', 'L']

describe('prueba de inicio (paso 1 de la Estrategia: identificar)', () => {
  it('sólo se pide al estrenar un aprendizaje', () => {
    expect(necesitaPrueba(progresoVacio())).toBe(true)
    expect(necesitaPrueba(undefined)).toBe(true)
    expect(
      necesitaPrueba({ ...progresoVacio(), historial: [{ fecha: '2026-11-01', solo: 2 }] }),
    ).toBe(false)
    // El papá lo subió a mano («¿Su maestro lo marcó distinto?»): no se le pregunta otra vez.
    expect(necesitaPrueba({ ...progresoVacio(), nivel: 'P' })).toBe(false)
  })

  it('trae 2 ejercicios de cada escalón en Matemática y 1 por escalón en lectura', () => {
    const mat = armarPrueba('mat-3-n-f0')
    expect(mat.map((e) => e.nivelPrueba)).toEqual(N6)
    const lec = armarPrueba('cyl-3-cl-f0')
    expect(lec.map((e) => e.nivelPrueba)).toEqual(['N', 'P', 'L'])
    expect(lec.every((e) => e.texto)).toBe(true)
  })

  it('sube un escalón por cada nivel resuelto completo, en orden', () => {
    expect(ubicar(N6, ['no', 'solo', 'solo', 'solo', 'solo', 'solo']).nivel).toBe('N')
    expect(ubicar(N6, ['solo', 'solo', 'no', 'solo', 'solo', 'solo']).nivel).toBe('P')
    expect(ubicar(N6, ['solo', 'solo', 'solo', 'solo', 'no', 'no']).nivel).toBe('L')
    // Nunca llega a ✅: «Superado en casa» pide dos días distintos.
    expect(ubicar(N6, Array(6).fill('solo')).nivel).toBe('L')
    // Con ayuda no cuenta: en la prueba no hay ayudas, pero por si acaso.
    expect(ubicar(N6, ['ayuda', 'solo', 'solo', 'solo', 'solo', 'solo']).nivel).toBe('N')
  })

  it('cuenta lo de cada escalón para mostrárselo a la familia', () => {
    expect(cuentaPrueba(N6, ['solo', 'solo', 'solo', 'no', 'no', 'no'])).toEqual({
      N: [2, 2],
      P: [1, 2],
      L: [0, 2],
    })
  })

  it('se anota en el historial sin mezclarse con las rondas que se comparan', () => {
    const { pr, nivel } = cerrarPrueba(
      progresoVacio(),
      N6,
      ['solo', 'solo', 'no', 'no', 'no', 'no'],
      '2026-11-04',
    )
    expect(nivel).toBe('P')
    expect(pr.nivel).toBe('P')
    expect(pr.historial).toHaveLength(1)
    expect(pr.historial[0]).toMatchObject({ fecha: '2026-11-04', inicio: true, nivel: 'P' })
    expect(rondasDeJuego(pr)).toHaveLength(0)
    expect(necesitaPrueba(pr)).toBe(false)
  })

  it('saltarla deja al niño en 🌱 y no la vuelve a pedir', () => {
    const { pr } = cerrarPrueba(progresoVacio(), [], [], '2026-11-04')
    expect(pr.nivel).toBe('N')
    expect(necesitaPrueba(pr)).toBe(false)
  })
})

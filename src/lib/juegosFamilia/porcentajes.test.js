import { describe, expect, it } from 'vitest'
import {
  ayudaPorcentaje,
  caminoDe,
  erroresPorcentaje,
  grupoDe,
  mensajePorcentaje,
  partesPara,
  porcentajeListo,
} from './porcentajes.js'
import { tramoTermometro } from './generadores456.js'
import { pistaDelError } from './pistasError.js'
import { VARIANTES_MAT } from './variantesMat.js'

describe('cuadrícula de 100 (porcentajes de 6.°)', () => {
  it('cada parte pinta exactamente su porcentaje de los 100 cuadritos', () => {
    for (const partes of [10, 4, 20]) {
      const cuenta = Array(partes).fill(0)
      for (let f = 0; f < 10; f++) for (let c = 0; c < 10; c++) cuenta[grupoDe(f, c, partes)]++
      expect(cuenta.every((n) => n === 100 / partes)).toBe(true)
    }
  })

  it('el 10 % va por columnas, el 25 % por cuartos y el 5 % por medias columnas', () => {
    expect(partesPara(30)).toBe(10)
    expect(partesPara(75)).toBe(4)
    expect(partesPara(5)).toBe(20)
  })

  it('las respuestas aparecen recién al pintar justo el porcentaje', () => {
    const e = ayudaPorcentaje(30, 80)
    expect(porcentajeListo(e)).toBe(false)
    const listo = { ...e, pintadas: [0, 1, 2] }
    expect(porcentajeListo(listo)).toBe(true)
    expect(mensajePorcentaje(listo).texto).toContain('3 partes de 8')
    // La ayuda guía, pero el resultado lo cuenta el niño.
    expect(mensajePorcentaje(listo).texto).not.toContain('24')
    expect(porcentajeListo({ ...e, pintadas: [0, 1, 2, 3] })).toBe(false)
  })

  it('en un descuento recuerda restar lo pintado del precio', () => {
    const e = { ...ayudaPorcentaje(25, 120, 'descuento'), pintadas: [0] }
    expect(mensajePorcentaje(e).texto).toContain('quedó sin pintar')
  })

  it('cada error típico trae su propia explicación', () => {
    const bs = (x) => `Bs. ${x.toFixed(2).replace('.', ',')}`
    const e = {
      pregunta: 'x',
      correcta: bs(160),
      errores: erroresPorcentaje(20, 200, 'descuento', bs),
    }
    expect(pistaDelError(e, bs(40)).texto).toContain('Falta restarlo')
    expect(pistaDelError(e, bs(180)).texto).toContain('no son 20 bolivianos')
    expect(pistaDelError(e, bs(160))).toBe(null)
  })

  it('la pista del ejercicio no regala la respuesta', () => {
    for (const pc of [5, 10, 20, 25, 30, 50, 75]) {
      const r = String((pc * 80) / 100).replace('.', ',')
      expect(caminoDe(pc, 80)).not.toContain(`= ${r}`)
    }
  })

  it('todas las preguntas de porcentaje de 6.° traen la cuadrícula y salen exactas', () => {
    const porc = VARIANTES_MAT['mat-6-n-f0'].find((v) => v.clave === 'porc6')
    for (const nivel of ['N', 'P', 'L'])
      for (let k = 0; k < 200; k++) {
        const e = porc.gen[nivel]()
        expect(e.ayudaTipo).toBe('porcentaje')
        expect(Number.isInteger(e.objetivo)).toBe(true)
        expect(e.ops.map(String)).toContain(String(e.correcta))
        expect(new Set(e.ops.map(String)).size).toBe(e.ops.length)
      }
  })
})

describe('termómetro con una rayita por grado', () => {
  it('muestra la temperatura (y la de llegada) con aire arriba y abajo', () => {
    for (let t = -12; t <= 28; t++)
      for (const otra of [[], [t + 9], [t - 9]]) {
        const [lo, hi] = tramoTermometro(t, otra)
        for (const v of [t, ...otra]) {
          expect(v).toBeGreaterThan(lo)
          expect(v).toBeLessThan(hi)
        }
        expect(Math.abs(lo % 5)).toBe(0)
        expect(hi - lo).toBeGreaterThanOrEqual(20)
        expect(hi - lo).toBeLessThanOrEqual(30)
      }
  })

  it('si se puede, deja el 0 a la vista', () => {
    expect(tramoTermometro(3)).toEqual([-5, 15])
    expect(tramoTermometro(-6)[1]).toBeGreaterThanOrEqual(0)
  })
})

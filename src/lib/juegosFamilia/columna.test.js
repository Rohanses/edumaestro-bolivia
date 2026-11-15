import { describe, expect, it } from 'vitest'
import {
  armar,
  casillaBien,
  cuentaDe,
  llevaA,
  porQue,
  primeraMal,
  todoBien,
  vaEnColumna,
} from './columna.js'
import { armarRonda } from './generadores.js'

describe('operaciones en columna', () => {
  it('sólo van en columna las que llevan, prestan o multiplican por una cifra', () => {
    expect(vaEnColumna([48, 27], '+')).toBe(true)
    expect(vaEnColumna([13, 5], '+')).toBe(false) // no lleva: cálculo mental
    expect(vaEnColumna([8, 8], '+')).toBe(false) // de una cifra: se sabe de memoria
    expect(vaEnColumna([54, 10], '+')).toBe(false)
    expect(vaEnColumna([52, 17], '-')).toBe(true)
    expect(vaEnColumna([58, 17], '-')).toBe(false) // no presta
    expect(vaEnColumna([36, 4], '×')).toBe(true)
    expect(vaEnColumna([63, 100], '×')).toBe(false)
    expect(vaEnColumna([3, 4], '×')).toBe(false)
    expect(vaEnColumna([1.5, 2], '+')).toBe(false) // con centavos se sigue eligiendo
  })

  it('reconoce la operación escrita y la de los problemas, nunca fracciones', () => {
    expect(cuentaDe({ pregunta: '48 + 27 = ?', correcta: 75 })).toEqual({ nums: [48, 27], op: '+' })
    expect(cuentaDe({ pregunta: '52 − 17 = ?', correcta: 35 })).toEqual({ nums: [52, 17], op: '-' })
    expect(cuentaDe({ pregunta: '29 × 4 = ?', correcta: 116 })).toEqual({ nums: [29, 4], op: '×' })
    expect(cuentaDe({ pregunta: '6 + 7 × 4 = ?', correcta: 34 })).toBeNull()
    expect(
      cuentaDe({
        pregunta: '3 × <span class="frac"><b>2</b><span>6</span></span> = ?',
        correcta: '6/6',
      }),
    ).toBeNull()
    expect(cuentaDe({ pregunta: '48 + 27 = ?', correcta: 75, ayudaTipo: 'maple' })).toBeNull()
    expect(
      cuentaDe({ pregunta: 'x', correcta: 41, columna: { nums: [26, 15], op: '+', elegir: true } }),
    ).toEqual({ nums: [26, 15], op: '+', elegir: true })
  })

  it('revisa sólo el resultado: delante del número vale vacío o 0', () => {
    const c = armar([102, 17], '-')
    expect(c.R).toEqual([null, 8, 5])
    expect(casillaBien(c, 0, null)).toBe(true)
    expect(casillaBien(c, 0, 0)).toBe(true)
    expect(todoBien(c, [null, 8, 5])).toBe(true)
    expect(primeraMal(c, [null, 9, 5])).toBe(1)
  })

  it('sabe lo que se lleva en la suma de varios precios y al multiplicar', () => {
    const s = armar([48, 27, 9], '+')
    expect(s.r).toBe(84)
    expect(llevaA(s, 0)).toBe(2) // 8 + 7 + 9 = 24
    const m = armar([36, 4], '×')
    expect(m.R).toEqual([1, 4, 4])
    expect(llevaA(m, 1)).toBe(2)
    expect(llevaA(m, 0)).toBe(1)
  })

  it('cuando se equivoca dice dónde mirar, sin dar la respuesta', () => {
    const c = armar([48, 27], '+')
    const t = porQue(c, 0)
    expect(t).toContain('decenas')
    expect(t).toContain('llevabas')
    expect(t).not.toContain('75')
    expect(porQue(armar([52, 17], '-'), 1)).toContain('prestar')
  })

  it('los problemas del micro y las figuritas (2.°) traen su cuenta', () => {
    let con = 0
    for (let k = 0; k < 30; k++)
      for (const e of armarRonda('mat-2-n-f0', 'P')) if (cuentaDe(e)) con++
    expect(con).toBeGreaterThan(0)
    for (let k = 0; k < 10; k++)
      for (const e of armarRonda('mat-4-n-f0', 'N')) {
        const c = cuentaDe(e)
        if (c) expect(String(c.nums[0] * c.nums[1])).toBe(String(e.correcta))
      }
  })
})

import { describe, expect, it } from 'vitest'
import {
  armar,
  armarDelCuaderno,
  cuentaDelProblema,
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

  it('un problema de una sola cuenta: el niño elige el signo', () => {
    expect(
      cuentaDelProblema({
        pregunta: 'En la feria había 41 llamas y se fueron 19. ¿Cuántas quedan?',
        correcta: 22,
      }),
    ).toEqual({ nums: [41, 19], op: '-', elegir: true })
    expect(
      cuentaDelProblema({
        pregunta: 'Compra 3 cajas de 24 huevos. ¿Cuántos huevos?',
        correcta: 72,
      }),
    ).toEqual({ nums: [24, 3], op: '×', elegir: true })
    // Negativos, porcentajes, tres números o decimales: no.
    expect(
      cuentaDelProblema({ pregunta: 'La mínima fue −7 °C y la máxima 15 °C.', correcta: 22 }),
    ).toBeNull()
    expect(cuentaDelProblema({ pregunta: 'El 50 % de 100 = ?', correcta: 50 })).toBeNull()
    expect(
      cuentaDelProblema({ pregunta: 'Tenía 40, gastó 12 y 9. ¿Cuánto queda?', correcta: 19 }),
    ).toBeNull()
    expect(cuentaDelProblema({ pregunta: 'Cuesta Bs 1,50 y compra 12.', correcta: 18 })).toBeNull()
  })

  it('el cuaderno de cuentas pide el número grande arriba y multiplicar por una cifra', () => {
    expect(armarDelCuaderno('125', '+', '78')).toEqual({ cuenta: { nums: [125, 78], op: '+' } })
    expect(armarDelCuaderno('17', '-', '52').error).toContain('más grande')
    expect(armarDelCuaderno('36', '×', '12').error).toContain('una cifra')
    expect(armarDelCuaderno('', '+', '3').error).toContain('dos números')
  })
})

describe('sirveCuaderno (dueño, 21-12-2026: sólo donde sirve)', () => {
  it('sale en cuentas de enteros con números grandes', async () => {
    const { sirveCuaderno } = await import('./columna.js')
    expect(sirveCuaderno('¿Cuánto es 347 + 285?')).toBe(true)
    expect(sirveCuaderno('¿Cuánto es 347 − 285?')).toBe(true)
    expect(sirveCuaderno('Tenía 1.250 y gastó 380. ¿Cuánto le queda?')).toBe(true)
  })
  it('no sale en signos, coordenadas, fracciones ni cuentas de una cifra', async () => {
    const { sirveCuaderno } = await import('./columna.js')
    expect(sirveCuaderno('¿Cuánto es (−4) × 7?')).toBe(false)
    expect(sirveCuaderno('¿Cuánto es -12 + 5?')).toBe(false)
    expect(sirveCuaderno('¿En qué punto está? (3, 4) o (4, 3)')).toBe(false)
    expect(sirveCuaderno('¿Cuánto es 3/4 + 1/4?')).toBe(false)
    expect(sirveCuaderno('¿Cuánto es 3 + 4?')).toBe(false)
  })
})

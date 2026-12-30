// @vitest-environment happy-dom
import { beforeEach, describe, expect, it } from 'vitest'
import { armarRonda } from './generadores.js'
import { cargarGrado } from './porGrado.js'
import { armarCiencia, juegoCiencia } from './ciencias.js'
import { cuadrosMirame, marcarMirame, saltosDeVuelto, vioMirame } from './explicaDibujo.js'

describe('Los saltos del vuelto', () => {
  it('de uno en uno hasta la decena, de diez en diez y el resto de uno en uno', () => {
    expect(saltosDeVuelto(6, 10)).toEqual([
      [6, 7],
      [7, 8],
      [8, 9],
      [9, 10],
    ])
    const s = saltosDeVuelto(27, 50)
    expect(s[0]).toEqual([27, 28])
    expect(s.filter(([a, b]) => b - a === 10)).toHaveLength(2)
    expect(s.reduce((t, [a, b]) => t + b - a, 0)).toBe(23)
    expect(s.at(-1)[1]).toBe(50)
  })
})

describe('Mírame primero', () => {
  beforeEach(() => localStorage.clear())
  it.each(['recta', 'billetes', 'torta'])('%s: son 3 cuadros con texto corto', (tipo) => {
    const cs = cuadrosMirame({ tipo })
    expect(cs).toHaveLength(3)
    for (const c of cs) expect(c.texto.split(' ').length).toBeLessThanOrEqual(12)
  })
  it('el ejemplo del vuelto cuenta bien: 6 a 10 son 4', () => {
    expect(cuadrosMirame({ tipo: 'recta' })[2].texto).toContain('Bs 4')
  })
  it('se ve una vez por niño y juego', () => {
    expect(vioMirame('h1', 'vuelto')).toBe(false)
    marcarMirame('h1', 'vuelto')
    expect(vioMirame('h1', 'vuelto')).toBe(true)
    expect(vioMirame('h2', 'vuelto')).toBe(false)
  })
})

describe('Los juegos que traen el dibujo', () => {
  it('vuelto, paga justo y fracciones con tiras (2.°) y la parte pintada (3.°)', async () => {
    await cargarGrado(2)
    await cargarGrado(3)
    for (const n of ['N', 'P', 'L']) {
      for (const e of armarRonda('mat-2-n-f0', n, false, 'vuelto')) {
        expect(e.dibujo.tipo).toBe('recta')
        expect(e.correcta).toBe(`Bs ${e.dibujo.hasta - e.dibujo.desde}`)
      }
      for (const e of armarRonda('mat-2-n-f0', n, false, 'paga-justo')) {
        expect(e.dibujo.partes.reduce((s, b) => s + b, 0)).toBe(e.dibujo.precio)
      }
      for (const e of armarRonda('mat-2-n-f1', n, false, 'tiras2'))
        expect(e.correcta).toBe(`${e.dibujo.pintadas}/${e.dibujo.partes}`)
    }
    for (const e of armarRonda('mat-3-n-f1', 'N', false, 'pintada3'))
      expect(e.correcta).toBe(`${e.dibujo.pintadas}/${e.dibujo.partes}`)
  })
  it('canastas: la tabla trae el grupo bueno entre las opciones y ejemplos sin la misma tarjeta', async () => {
    await cargarGrado(3)
    for (let k = 0; k < 20; k++) {
      for (const p of armarCiencia(juegoCiencia('huesos-3')).pasos.filter((x) => x.dibujo)) {
        const d = p.dibujo
        expect(d.grupos).toEqual(p.ops)
        expect(d.grupos).toContain(d.grupo)
        for (const ej of Object.values(d.ejemplos)) expect(ej).not.toContain(d.tarjeta)
      }
    }
  })
})

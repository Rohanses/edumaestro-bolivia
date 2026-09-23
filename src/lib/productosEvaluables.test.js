import { describe, it, expect } from 'vitest'
import {
  catalogoDeArea,
  cicloDeGrado,
  comoSeMarca,
  productosParaClase,
} from './productosEvaluables.js'

const EF = 'Educación Física y Deportes'

describe('qué se evalúa en cada clase', () => {
  it('cada clase trae algo de cuerpo, algo de cuaderno y algo de actitud', () => {
    const [hacer, saber, ser] = productosParaClase({ area: EF, grado: '5', tema: 'Voleibol: el voleo' })
    expect(hacer.dimension).toBe('hacer')
    expect(saber.dimension).toBe('saber')
    expect(ser.dimension).toBe('ser')
    // Lo que pidió el usuario: la nota no sale sólo de los ejercicios.
    expect(saber.donde).toBe('cuaderno')
  })

  it('prefiere el producto que habla del tema del día', () => {
    const [hacer] = productosParaClase({ area: EF, grado: '5', tema: 'Voleibol: sistemas de ataque' })
    expect(hacer.temas.test('Voleibol')).toBe(true)
    const [otro] = productosParaClase({ area: EF, grado: '4', tema: 'Ajedrez: movimiento del caballo' })
    expect(otro.id).toBe('ef-ajedrez-mov')
  })

  it('no repite lo mismo las cuatro semanas del mes', () => {
    const usados = []
    const ids = []
    for (let semana = 0; semana < 4; semana += 1) {
      const [hacer] = productosParaClase({ area: EF, grado: '5', tema: 'Circuito general', usados })
      ids.push(hacer.id)
      usados.push(hacer.id)
    }
    expect(new Set(ids).size).toBe(4)
  })

  it('respeta el ciclo: a 1° no se le pide la tabla de pulsaciones', () => {
    expect(cicloDeGrado('1°')).toBe(1)
    expect(cicloDeGrado('6° A')).toBe(3)
    const dePrimero = catalogoDeArea(EF).filter((p) => p.ciclos.includes(1)).map((p) => p.id)
    expect(dePrimero).not.toContain('ef-cuaderno-pulsaciones')
    expect(dePrimero).toContain('ef-juego-limpio')
  })

  it('las áreas que aún no tienen catálogo propio salen con lo común, nunca vacías', () => {
    const [hacer, saber, ser] = productosParaClase({ area: 'Matemática', grado: '3', tema: 'Fracciones' })
    expect([hacer, saber, ser].every(Boolean)).toBe(true)
    expect(hacer.id).toMatch(/^gen-/)
  })

  it('dice cómo se marca cada casilla en la hoja', () => {
    expect(comoSeMarca({ medicion: 'conteo', meta: 10 })).toBe('de 10')
    expect(comoSeMarca({ medicion: 'cotejo' })).toBe('S / P / N')
    expect(comoSeMarca({ medicion: 'niveles' })).toBe('1 · 2 · 3')
    expect(comoSeMarca(null)).toBe('')
  })
})

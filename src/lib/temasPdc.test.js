import { describe, expect, it } from 'vitest'
import { resumenTemas, temasAbreviados, temasParaArchivo } from './temasPdc.js'

const voley = [
  'Voleibol: el saque bajo',
  'Voleibol: voleo de dedos y antebrazo',
  'Voleibol: voleo alto, bajo y saques',
  'Mini torneo de vóley: cooperación y normas',
]

describe('los temas de un PDC, abreviados', () => {
  it('el prefijo que se repite se dice una vez y quedan las palabras con contenido', () => {
    expect(temasAbreviados(voley)).toEqual({
      prefijo: 'Voleibol',
      partes: ['saque bajo', 'voleo dedos', 'voleo alto', 'Mini torneo'],
    })
  })

  it('para la lista del cuaderno', () => {
    expect(resumenTemas(voley)).toBe('Voleibol: saque bajo, voleo dedos, voleo alto, Mini torneo')
  })

  it('dos PDC del mismo número se distinguen', () => {
    const futbol = [
      'Fútbol: el cabeceo técnico',
      'Fútbol: remate y técnica de finalización',
      'Ajedrez: jaque y cómo evitarlo',
    ]
    expect(resumenTemas(futbol)).toBe('Fútbol: cabeceo técnico, remate técnica, Ajedrez jaque')
    expect(resumenTemas(futbol)).not.toBe(resumenTemas(voley))
  })

  it('una lista larga se corta en una palabra entera, con «…»', () => {
    const r = resumenTemas(voley, 30)
    expect(r.length).toBeLessThanOrEqual(30)
    expect(r.endsWith('…')).toBe(true)
    expect(r).not.toMatch(/\s…$/)
  })

  it('para el nombre del archivo: sin tildes ni espacios, y corto', () => {
    expect(temasParaArchivo(voley)).toBe('Voleibol-saque-voleo-torneo')
    expect(temasParaArchivo(['Técnica de carrera de velocidad'])).toBe('carrera')
    expect(temasParaArchivo(voley).length).toBeLessThanOrEqual(40)
  })

  it('los módulos de BTH en mayúsculas no gritan', () => {
    expect(temasParaArchivo(['MOTORES A GASOLINA III\n• 1. DESGASTE Y AVERÍAS'])).toBe('Motores')
    expect(resumenTemas(['MOTORES A GASOLINA III'])).toBe('Motores Gasolina')
  })

  it('sin temas, nada', () => {
    expect(resumenTemas([])).toBe('')
    expect(temasParaArchivo([{ titulo: '' }])).toBe('')
  })
})

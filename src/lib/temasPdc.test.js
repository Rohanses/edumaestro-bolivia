import { describe, expect, it } from 'vitest'
import {
  resumenTemas,
  sufijoPDC,
  temasAbreviados,
  temasDeDatos,
  temasParaArchivo,
} from './temasPdc.js'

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

describe('los temas de un PDC en cada forma en que llega', () => {
  const semanas = voley.map((contenido) => ({ contenido }))

  it('la fila guardada, los datos del editor y el formato plano dan lo mismo', () => {
    const fila = { num_pdc: 2, pdc_areas: [{ area: 'EF', semanas }] }
    const editor = { num_pdc: 2, areas: [{ area: 'EF', semanas }] }
    const plano = { num_pdc: 2, semanas }
    for (const d of [fila, editor, plano])
      expect(sufijoPDC(d)).toBe('_N2_Voleibol-saque-voleo-torneo')
  })

  it('el modular trae sus contenidos por año; el multigrado, su núcleo común', () => {
    const modular = { areas: [{ porAnio: { '1°': { contenidos: ['La célula y sus partes'] } } }] }
    expect(temasDeDatos(modular)).toEqual(['La célula y sus partes'])
    expect(sufijoPDC({ num_pdc: 1, nucleo: 'El agua en nuestra comunidad' })).toBe('_N1_agua')
  })

  it('pdc_areas como objeto (modular, especial) no rompe nada', () => {
    expect(temasDeDatos({ pdc_areas: { modular: {} } })).toEqual([])
    expect(sufijoPDC({ num_pdc: 3, pdc_areas: { especial: {} } })).toBe('_N3')
  })
})

describe('el nombre del archivo con formas raras de PDC', () => {
  // 05-10-2026: en multigrado `semanas` es un número; el nombre del archivo
  // reventaba y con él la vista previa y la descarga.
  it('multigrado: `semanas` es un número y sale el núcleo común', () => {
    const d = {
      num_pdc: 1,
      semanas: 4,
      nucleo: 'El agua que usamos',
      areas: [{ area: 'Matemática', semanas: 4, porAnio: { '1°': { contenidos: 'no lista' } } }],
    }
    expect(() => sufijoPDC(d)).not.toThrow()
    expect(temasDeDatos(d)).toEqual(['El agua que usamos'])
  })
})

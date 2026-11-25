import { describe, expect, it } from 'vitest'
import {
  adaptarPregunta,
  esChiquito,
  festejo,
  opcionParaOir,
  oirTextoEsAyuda,
  paraOir,
  recortarOpciones,
  sonRotulos,
  textoAlAparecer,
} from './modoChiquito.js'
import { VARIANTES } from './variantes.js'

describe('modo chiquito (1.° y 2.° de Primaria)', () => {
  it('sólo 1.° y 2.°', () => {
    expect(esChiquito(1)).toBe(true)
    expect(esChiquito('2')).toBe(true)
    expect(esChiquito(3)).toBe(false)
    expect(esChiquito(6)).toBe(false)
  })

  it('deja 3 opciones con la correcta, en el mismo orden', () => {
    const e = { pregunta: '¿Cuál va?', ops: ['el', 'la', 'los', 'las'], correcta: 'los' }
    for (let k = 0; k < 30; k++) {
      const r = recortarOpciones(e)
      expect(r.ops).toHaveLength(3)
      expect(r.ops).toContain('los')
      const orden = r.ops.map((o) => e.ops.indexOf(o))
      expect([...orden].sort((x, y) => x - y)).toEqual(orden)
    }
  })

  it('no toca ordenar, imágenes ni las que ya tienen 3', () => {
    const ordena = { tipo: 'ordena', ops: ['a', 'b', 'c', 'd'], correcta: 'a' }
    expect(recortarOpciones(ordena)).toBe(ordena)
    const img = { ops: [1, 2, 3, 4], correcta: 1, imagenes: { 1: '<svg/>' } }
    expect(recortarOpciones(img)).toBe(img)
    const tres = { ops: [1, 2, 3], correcta: 2 }
    expect(recortarOpciones(tres)).toBe(tres)
  })

  it('todos los juegos de 1.° y 2.° quedan con 3 opciones o menos (salvo las marcas del dibujo) y con su correcta', () => {
    for (const [id, juegos] of Object.entries(VARIANTES)) {
      if (!/^[a-z]+-[12]-/.test(id)) continue
      for (const j of juegos)
        for (const n of ['N', 'P', 'L']) {
          const e = recortarOpciones(j.gen[n]())
          if (e.tipo === 'ordena' || e.imagenes || sonRotulos(e.ops)) continue
          expect(e.ops.length, `${id} ${j.nombre}`).toBeLessThanOrEqual(3)
          expect(e.ops.map(String), `${id} ${j.nombre}`).toContain(String(e.correcta))
        }
    }
  })

  it('lee sin etiquetas y dice las fracciones', () => {
    expect(paraOir('Completa: Pedro abre su <b>_____</b>.')).toBe('Completa: Pedro abre su ... .')
    expect(paraOir('<span class="frac"><b>1</b><span>2</span></span>')).toBe('1 sobre 2')
    expect(opcionParaOir('3/4')).toBe('3 sobre 4')
    expect(textoAlAparecer({ pregunta: '<b>7</b> + 2', hablar: 'Siete más dos' })).toBe(
      'Siete más dos',
    )
  })

  it('en 🌱 «Lee» pasa a «Escucha o lee»; en 🌿 queda igual', () => {
    const e = { pregunta: 'Lee las oraciones y tócalas.', hablar: 'Lee las oraciones y tócalas.' }
    expect(adaptarPregunta(e, 'N').pregunta).toBe('Escucha o lee las oraciones y tócalas.')
    expect(adaptarPregunta(e, 'N').hablar).toBe('Escucha o lee las oraciones y tócalas.')
    expect(adaptarPregunta(e, 'P')).toBe(e)
  })

  it('oír el texto es gratis en 🌱 y cuenta como ayuda en 🌿 y ⭐', () => {
    expect(oirTextoEsAyuda('N')).toBe(false)
    expect(oirTextoEsAyuda('P')).toBe(true)
    expect(oirTextoEsAyuda('L')).toBe(true)
  })

  it('festeja con el nombre y cuenta la racha', () => {
    expect(festejo('Ana', 1, 0)).toBe('¡Muy bien, Ana!')
    expect(festejo('Ana', 4)).toBe('¡Ya van 4 seguidas, Ana!')
  })
})

describe('rótulos del dibujo (25-11-2026)', () => {
  it('no saca la «D» de la recta ni la figura 1 del intruso', () => {
    const recta = { pregunta: '¿Dónde va el 5?', ops: ['A', 'B', 'C', 'D'], correcta: 'B' }
    expect(recortarOpciones(recta).ops).toEqual(['A', 'B', 'C', 'D'])
    const intruso = { pregunta: '¿Cuál no va?', ops: ['3', '1', '4', '2'], correcta: '4' }
    expect(recortarOpciones(intruso).ops).toHaveLength(4)
  })
  it('las demás respuestas sí se recortan a 3', () => {
    const e = { pregunta: '2 + 3', ops: ['5', '6', '7', '4'], correcta: '5' }
    expect(recortarOpciones(e).ops).toHaveLength(3)
  })
})

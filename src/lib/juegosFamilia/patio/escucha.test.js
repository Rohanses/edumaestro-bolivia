import { describe, expect, it } from 'vitest'
import {
  hastaDonde,
  normalizar,
  palabrasLeidas,
  parecidas,
  reconocedor,
  terminoDeLeer,
  trabasPropuestas,
} from './escucha.js'
import { palabrasDe } from './lector.js'

const TEXTO = palabrasDe(
  'Sara fue a la plaza con su perrita Pelusa. Pelusa corría detrás de las palomas.',
)

describe('Que el celular escuche (cronómetro lector)', () => {
  it('compara sin tildes, signos ni mayúsculas', () => {
    expect(normalizar('¡Qué')).toBe('que')
    expect(normalizar('Pelusa,')).toBe('pelusa')
    expect(normalizar('corría.')).toBe('corria')
    expect(normalizar('niño')).toBe('nino')
  })

  it('perdona una letra sólo en palabras largas', () => {
    expect(parecidas('palomas', 'paloma')).toBe(true)
    expect(parecidas('el', 'al')).toBe(false)
    expect(parecidas('tres', '3')).toBe(true)
  })

  it('si leyó todo, no propone ninguna traba', () => {
    const oido = 'sara fue a la plaza con su perrita pelusa pelusa corría detrás de las palomas'
    expect(trabasPropuestas(TEXTO, oido)).toEqual([])
    expect(terminoDeLeer(TEXTO, oido)).toBe(true)
  })

  it('marca como traba la palabra que no se oyó', () => {
    const oido = 'sara fue a la plaza con su pelusa pelusa corría detrás de las palomas'
    expect(trabasPropuestas(TEXTO, oido).map((k) => TEXTO[k])).toEqual(['perrita'])
  })

  it('una palabra repetida no se da por leída dos veces', () => {
    // Dijo «Pelusa» una sola vez: una de las dos queda como traba.
    const oido = 'sara fue a la plaza con su perrita pelusa corría detrás de las palomas'
    expect(trabasPropuestas(TEXTO, oido).map((k) => TEXTO[k])).toEqual(['Pelusa'])
  })

  it('a mitad del texto todavía no terminó, y sabe hasta dónde va', () => {
    const oido = 'sara fue a la plaza con su'
    expect(terminoDeLeer(TEXTO, oido)).toBe(false)
    expect(TEXTO[hastaDonde(TEXTO, oido)]).toBe('su')
  })

  it('no termina sólo por decir la última palabra', () => {
    expect(terminoDeLeer(TEXTO, 'palomas')).toBe(false)
  })

  it('sin nada oído, todas son trabas y no avanzó', () => {
    expect(palabrasLeidas(TEXTO, '')).toEqual([])
    expect(hastaDonde(TEXTO, '')).toBe(-1)
    expect(trabasPropuestas(TEXTO, '')).toHaveLength(TEXTO.length)
  })

  it('sin reconocimiento de voz en el navegador, no ofrece escuchar', () => {
    expect(reconocedor({})).toBeNull()
    const W = function () {}
    expect(reconocedor({ webkitSpeechRecognition: W })).toBe(W)
  })
})

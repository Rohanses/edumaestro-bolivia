import { describe, expect, it } from 'vitest'
import { errorPdcOtro, esPdcOtro, MENSAJE_PDC_OTRO } from './pdcEsOtro.js'

describe('pdcEsOtro', () => {
  it('reconoce el rechazo de la base y lo cuenta en palabras del maestro', () => {
    const deLaBase = { message: 'pdc_es_otro', details: 'maestro', code: 'P0001' }
    expect(esPdcOtro(deLaBase)).toBe(true)
    const e = errorPdcOtro(deLaBase)
    expect(e.message).toBe(MENSAJE_PDC_OTRO)
    expect(e.motivo).toBe('maestro')
    expect(esPdcOtro(e)).toBe(true)
    expect(MENSAJE_PDC_OTRO).toMatch(/créditos/)
  })

  it('no confunde otros errores', () => {
    expect(esPdcOtro({ message: 'sin_creditos' })).toBe(false)
    expect(esPdcOtro(null)).toBe(false)
  })
})

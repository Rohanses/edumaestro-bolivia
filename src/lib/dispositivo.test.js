import { describe, it, expect } from 'vitest'
import { tipoDeDispositivo } from './dispositivo.js'

describe('con qué aparato entra el maestro', () => {
  it('lo decide el ancho y el tacto, nunca el user agent', () => {
    expect(tipoDeDispositivo({ ancho: 390, tactil: true })).toBe('celular')
    expect(tipoDeDispositivo({ ancho: 820, tactil: true })).toBe('tableta')
    expect(tipoDeDispositivo({ ancho: 820, tactil: false })).toBe('computadora')
    expect(tipoDeDispositivo({ ancho: 1440, tactil: false })).toBe('computadora')
    expect(tipoDeDispositivo({})).toBe('desconocido')
  })
})

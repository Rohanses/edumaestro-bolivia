import { describe, expect, it } from 'vitest'
import { celularBoliviano, NIVELES_BIENVENIDA } from './registroPasos.js'

describe('celularBoliviano', () => {
  it('acepta el número como lo copia el maestro de su WhatsApp', () => {
    expect(celularBoliviano('71234567')).toBe('71234567')
    expect(celularBoliviano('+591 712-34567')).toBe('71234567')
    expect(celularBoliviano('591 6 939 1337')).toBe('69391337')
  })

  it('rechaza lo que no es un celular de Bolivia', () => {
    expect(celularBoliviano('')).toBe('')
    expect(celularBoliviano('2241234')).toBe('') // fijo de La Paz
    expect(celularBoliviano('81234567')).toBe('')
    expect(celularBoliviano('7123456')).toBe('')
  })
})

describe('NIVELES_BIENVENIDA', () => {
  it('manda cada modalidad a su propio editor, no al de Regular', () => {
    const ruta = Object.fromEntries(NIVELES_BIENVENIDA.map((n) => [n.id, n.ruta]))
    expect(ruta.Primaria).toBe('/nuevo-pdc')
    expect(ruta.Especial).toBe('/nuevo-pdc-especial')
    expect(ruta.Multigrado).toBe('/nuevo-pdc-multigrado')
  })
})

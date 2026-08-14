import { describe, it, expect } from 'vitest'
import { iniciales, progresoDe, PASOS_PERFIL } from './perfil.js'

describe('iniciales', () => {
  it('toma la inicial de nombre y apellido', () => {
    expect(iniciales('Rut Ester Rojas', 'x@y.com')).toBe('RE')
  })
  it('cae al correo si no hay nombre', () => {
    expect(iniciales('', 'abogadexxx@gmail.com')).toBe('A')
  })
  it('no revienta sin datos', () => {
    expect(iniciales('', '')).toBe('?')
  })
})

describe('progresoDe', () => {
  it('perfil vacío = 0% y todos los pasos pendientes', () => {
    const { porcentaje, faltan } = progresoDe(null)
    expect(porcentaje).toBe(0)
    expect(faltan).toHaveLength(PASOS_PERFIL.length)
  })

  it('cuenta solo los campos con contenido real (los espacios no valen)', () => {
    const { porcentaje, faltan } = progresoDe({
      nombre_completo: 'Ana Quispe',
      unidad_educativa: '   ',
      distrito: 'Riberalta',
      avatar_url: null,
    })
    expect(porcentaje).toBe(50) // 2 de 4
    expect(faltan.map((f) => f.key)).toEqual(['unidad_educativa', 'avatar_url'])
  })

  it('perfil completo = 100% y sin pendientes', () => {
    const { porcentaje, faltan } = progresoDe({
      nombre_completo: 'Ana Quispe',
      unidad_educativa: '6 de Agosto',
      distrito: 'Riberalta',
      avatar_url: 'https://x/y.png',
    })
    expect(porcentaje).toBe(100)
    expect(faltan).toHaveLength(0)
  })
})

import { describe, it, expect } from 'vitest'
import { traducirError } from './traducirError.js'

describe('traducirError', () => {
  it('sin señal no muestra «Failed to fetch»', () => {
    expect(traducirError(new TypeError('Failed to fetch'))).toMatch(/internet/)
    expect(traducirError(new TypeError('Load failed'))).toMatch(/internet/)
  })
  it('traduce los errores de Supabase que ve un maestro', () => {
    expect(traducirError({ message: 'Invalid login credentials' })).toBe(
      'Correo o contraseña incorrectos.',
    )
    expect(traducirError({ message: 'User already registered' })).toMatch(/Ya existe/)
    expect(traducirError({ message: 'email rate limit exceeded' })).toMatch(/Espera/)
  })
  it('sigue traduciendo los de contraseña', () => {
    expect(traducirError({ code: 'weak_password', message: 'x' })).toMatch(/fácil/)
  })
  it('lo desconocido sale como viene', () => {
    expect(traducirError({ message: 'Algo raro' })).toBe('Algo raro')
  })
})

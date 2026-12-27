import { describe, it, expect } from 'vitest'
import { PERU_ABIERTO, paisesDisponibles, puedeVerPeru } from './pais.js'

describe('Perú oculto al público', () => {
  it('sigue cerrado: abrirlo necesita el «sí» del dueño en su propio PR', () => {
    expect(PERU_ABIERTO).toBe(false)
  })

  it('un maestro (o alguien sin perfil) sólo ve Bolivia', () => {
    expect(puedeVerPeru({ rol: 'docente' })).toBe(false)
    expect(puedeVerPeru(null)).toBe(false)
    expect(paisesDisponibles({ rol: 'docente' }).map((p) => p.id)).toEqual(['bolivia'])
  })

  it('el administrador ve Perú para probarlo', () => {
    expect(puedeVerPeru({ rol: 'admin' })).toBe(true)
    expect(paisesDisponibles({ rol: 'admin' }).map((p) => p.id)).toEqual(['bolivia', 'peru'])
  })

  it('cuando se abra, lo ve cualquiera', () => {
    expect(puedeVerPeru({ rol: 'docente' }, true)).toBe(true)
  })
})

import { describe, it, expect, vi } from 'vitest'
import { hayTrabajoAbierto, intentarActualizar, versionNuevaLista } from './versionNueva.js'

describe('cuándo la app se pasa a la versión nueva', () => {
  it('el cuaderno y Nuevo PDC tienen trabajo abierto; el resto no', () => {
    expect(hayTrabajoAbierto('/cuaderno')).toBe(true)
    expect(hayTrabajoAbierto('/nuevo-pdc')).toBe(true)
    expect(hayTrabajoAbierto('/nuevo-pdc-especial')).toBe(true)
    expect(hayTrabajoAbierto('/historial')).toBe(false)
    expect(hayTrabajoAbierto('/dashboard')).toBe(false)
    expect(hayTrabajoAbierto('/cuadernos-viejos')).toBe(false)
  })

  it('fuera de una pantalla con trabajo se aplica en el momento', () => {
    const aplicar = vi.fn()
    expect(versionNuevaLista(aplicar, '/historial')).toBe(true)
    expect(aplicar).toHaveBeenCalledTimes(1)
  })

  it('en el cuaderno espera a que el maestro cambie de pantalla, y se aplica una sola vez', () => {
    const aplicar = vi.fn()
    expect(versionNuevaLista(aplicar, '/cuaderno')).toBe(false)
    expect(intentarActualizar('/nuevo-pdc')).toBe(false)
    expect(aplicar).not.toHaveBeenCalled()
    expect(intentarActualizar('/historial')).toBe(true)
    expect(intentarActualizar('/dashboard')).toBe(false)
    expect(aplicar).toHaveBeenCalledTimes(1)
  })
})

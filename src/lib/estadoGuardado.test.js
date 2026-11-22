import { describe, expect, it } from 'vitest'
import { textoGuardado } from './estadoGuardado.js'

describe('textoGuardado', () => {
  it('dice cuándo quedó en la cuenta', () => {
    const r = textoGuardado({ enMiCuenta: true, nube: { tipo: 'guardado', en: '2026-11-22T19:47:53Z' } })
    expect(r.tono).toBe('ok')
    expect(r.texto).toMatch(/^Guardado en tu cuenta ✓/)
  })

  it('sin internet tranquiliza: está en el equipo y sube solo', () => {
    expect(textoGuardado({ enMiCuenta: true, nube: { tipo: 'sin-red' } }).texto).toMatch(/Se sube solo/)
  })

  it('un error queda a la vista con «Reintentar»', () => {
    const r = textoGuardado({ enMiCuenta: true, nube: { tipo: 'error' } })
    expect(r).toMatchObject({ tono: 'alerta', reintentar: true })
  })

  it('sin respaldo en la cuenta, lo dice; y si nada se guarda, alerta', () => {
    expect(textoGuardado({ enMiCuenta: false, guardarEnEquipo: true }).texto).toMatch(/sin respaldo/)
    expect(textoGuardado({ enMiCuenta: false, guardarEnEquipo: false }).tono).toBe('alerta')
  })

  it('la memoria llena del equipo nunca pasa callada', () => {
    expect(textoGuardado({ enMiCuenta: true, localFallo: true, nube: { tipo: 'guardado' } }).tono).toBe('alerta')
  })
})

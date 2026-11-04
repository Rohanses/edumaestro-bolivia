// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { descargarArchivo } from './descargarArchivo.js'

describe('entregar un archivo como descarga', () => {
  afterEach(() => {
    vi.useRealTimers()
    vi.unstubAllGlobals()
  })

  it('no libera el archivo en el momento del clic: Android lo lee después (08-10-2026)', () => {
    vi.useFakeTimers()
    const enlace = { click: vi.fn(), remove: vi.fn(), style: {} }
    const revoke = vi.fn()
    vi.stubGlobal('document', { createElement: () => enlace, body: { appendChild: vi.fn() } })
    vi.stubGlobal('URL', { createObjectURL: () => 'blob:x', revokeObjectURL: revoke })
    descargarArchivo(new Blob(['x']), 'PDC.docx')
    expect(enlace.click).toHaveBeenCalled()
    expect(enlace.download).toBe('PDC.docx')
    vi.advanceTimersByTime(30_000)
    expect(revoke).not.toHaveBeenCalled()
    vi.advanceTimersByTime(30_000)
    expect(revoke).toHaveBeenCalledWith('blob:x')
  })
})

describe('cuando el toque del maestro ya caducó (04-11-2026)', () => {
  afterEach(() => {
    vi.useRealTimers()
    vi.unstubAllGlobals()
    document.body.innerHTML = ''
  })

  it('no dispara una descarga automática (Chrome del celular bloquea la 2.ª): muestra «Tu archivo está listo»', () => {
    vi.useFakeTimers()
    const revoke = vi.fn()
    vi.stubGlobal('navigator', { userActivation: { isActive: false } })
    vi.stubGlobal('URL', { createObjectURL: () => 'blob:y', revokeObjectURL: revoke })
    const clic = vi.spyOn(HTMLAnchorElement.prototype, 'click').mockImplementation(() => {})
    descargarArchivo(new Blob(['x']), 'PDC-sin-membrete.docx')
    expect(clic).not.toHaveBeenCalled()
    const aviso = document.getElementById('archivo-listo-para-descargar')
    expect(aviso.textContent).toContain('Tu archivo está listo')
    const boton = aviso.querySelector('a[download]')
    expect(boton.getAttribute('download')).toBe('PDC-sin-membrete.docx')
    expect(boton.getAttribute('href')).toBe('blob:y')
    // Mientras el aviso espera, el archivo no se libera aunque pase el minuto.
    vi.advanceTimersByTime(120_000)
    expect(revoke).not.toHaveBeenCalled()
    boton.dispatchEvent(new MouseEvent('click', { bubbles: true }))
    vi.advanceTimersByTime(300)
    expect(document.getElementById('archivo-listo-para-descargar')).toBeNull()
    vi.advanceTimersByTime(60_000)
    expect(revoke).toHaveBeenCalledWith('blob:y')
    clic.mockRestore()
  })

  it('con el toque vigente descarga directo, como siempre', () => {
    vi.stubGlobal('navigator', { userActivation: { isActive: true } })
    vi.stubGlobal('URL', { createObjectURL: () => 'blob:z', revokeObjectURL: vi.fn() })
    const clic = vi.spyOn(HTMLAnchorElement.prototype, 'click').mockImplementation(() => {})
    descargarArchivo(new Blob(['x']), 'PDC.docx')
    expect(clic).toHaveBeenCalledTimes(1)
    expect(document.getElementById('archivo-listo-para-descargar')).toBeNull()
    clic.mockRestore()
  })
})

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

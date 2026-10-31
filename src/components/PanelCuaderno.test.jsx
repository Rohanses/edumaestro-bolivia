// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import PanelCuaderno from './PanelCuaderno.jsx'
import { esNueva } from '../lib/panelCuaderno.js'

afterEach(() => {
  cleanup()
  vi.useRealTimers()
})

describe('tablero del cuaderno', () => {
  it('«NUEVO» sólo hasta su fecha', () => {
    expect(esNueva({ nuevoHasta: '2026-11-14' }, '2026-10-31')).toBe(true)
    expect(esNueva({ nuevoHasta: '2026-11-14' }, '2026-11-14')).toBe(true)
    expect(esNueva({ nuevoHasta: '2026-11-14' }, '2026-11-15')).toBe(false)
    expect(esNueva({}, '2026-10-31')).toBe(false)
  })

  it('mantener apretada una tarjeta la explica sin abrirla', () => {
    vi.useFakeTimers()
    const onClick = vi.fn()
    render(
      <PanelCuaderno
        herramientas={[
          { id: 'trabajo', grupo: 'clase', icono: '📷', titulo: 'Tareas y fotos', que: 'Quién entregó y la foto.', onClick },
        ]}
      />,
    )
    const tarjeta = screen.getByRole('button', { name: /Tareas y fotos/ })
    act(() => {
      tarjeta.dispatchEvent(new Event('pointerdown', { bubbles: true }))
      vi.advanceTimersByTime(600)
    })
    fireEvent.click(tarjeta)
    expect(onClick).not.toHaveBeenCalled()
    expect(screen.getByText('Quién entregó y la foto.')).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Abrir' }))
    expect(onClick).toHaveBeenCalledTimes(1)
    // Un toque corto abre directo.
    fireEvent.click(tarjeta)
    expect(onClick).toHaveBeenCalledTimes(2)
  })
})

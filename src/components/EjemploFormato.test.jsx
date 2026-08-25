// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import EjemploFormato from './EjemploFormato.jsx'

// Lo que se rompió y no puede volver a romperse: la tabla estiraba el modal más
// allá de la ventana y el botón de cerrar quedaba fuera de la pantalla, sin
// scroll. Quedaba uno atrapado en el ejemplo.

afterEach(() => {
  cleanup()
  document.body.style.overflow = ''
})

describe('EjemploFormato', () => {
  it('siempre se puede cerrar', () => {
    const onClose = vi.fn()
    render(<EjemploFormato formatoId="perfiles" open onClose={onClose} />)
    fireEvent.click(screen.getByRole('button', { name: 'Cerrar' }))
    expect(onClose).toHaveBeenCalled()
  })

  it('la caja del ejemplo tiene alto máximo y scroll propio', () => {
    const { container } = render(<EjemploFormato formatoId="perfiles" open onClose={() => {}} />)
    const caja = container.querySelector('.overflow-auto')
    expect(caja).toBeTruthy()
    expect(caja.className).toMatch(/max-h-/)
  })

  it('muestra las columnas reales del formato elegido', () => {
    render(<EjemploFormato formatoId="perfiles" open onClose={() => {}} />)
    expect(screen.queryByText('Perfiles de salida')).toBeTruthy()
    expect(screen.queryByText('Períodos')).toBeNull()
  })

  it('el formato A enseña la columna de períodos', () => {
    render(<EjemploFormato formatoId="periodos" open onClose={() => {}} />)
    expect(screen.queryByText('Períodos')).toBeTruthy()
  })

  it('«Usar este formato» elige y no obliga a volver atrás', () => {
    const onElegir = vi.fn()
    render(<EjemploFormato formatoId="perfiles" open onClose={() => {}} onElegir={onElegir} />)
    fireEvent.click(screen.getByRole('button', { name: 'Usar este formato' }))
    expect(onElegir).toHaveBeenCalled()
  })
})

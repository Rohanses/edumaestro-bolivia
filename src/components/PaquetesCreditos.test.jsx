// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import PaquetesCreditos from './PaquetesCreditos.jsx'

const CATALOGO = [
  { clave: 'esencial', nombre: 'Esencial', creditos: 10, precio: 15, destacado: false },
  { clave: 'completo', nombre: 'Completo', creditos: 20, precio: 25, destacado: true },
  { clave: 'maximo', nombre: 'Máximo', creditos: 50, precio: 50, destacado: false },
]

afterEach(cleanup)

describe('PaquetesCreditos', () => {
  // El Bs./crédito es lo único que compara dos paquetes. Sin él, el grande sólo
  // parece «el más caro» y nadie sube de escalón.
  it('escribe cuánto sale el crédito en cada paquete', () => {
    render(<PaquetesCreditos paquetes={CATALOGO} valor={null} onElegir={() => {}} />)
    expect(screen.getByText(/Bs\. 1,50 por crédito/)).toBeTruthy()
    expect(screen.getByText(/Bs\. 1,25 por crédito/)).toBeTruthy()
    expect(screen.getByText(/Bs\. 1,00 por crédito/)).toBeTruthy()
  })

  it('marca el recomendado y el ahorro de los que salen más baratos', () => {
    render(<PaquetesCreditos paquetes={CATALOGO} valor={null} onElegir={() => {}} />)
    expect(screen.getByText(/Recomendado/i)).toBeTruthy()
    expect(screen.getByText(/Ahorras 17%/)).toBeTruthy()
    expect(screen.getByText(/Ahorras 33%/)).toBeTruthy()
    // El más caro por crédito no anuncia ahorro alguno.
    expect(screen.queryByText(/Ahorras 0%/)).toBeNull()
  })

  it('devuelve el paquete completo al elegirlo, no sólo su clave', () => {
    const elegir = vi.fn()
    render(<PaquetesCreditos paquetes={CATALOGO} valor={null} onElegir={elegir} />)
    fireEvent.click(screen.getByText('Máximo').closest('button'))
    expect(elegir).toHaveBeenCalledWith(CATALOGO[2])
  })

  it('señala cuál está elegido para quien no distingue el color', () => {
    render(<PaquetesCreditos paquetes={CATALOGO} valor="completo" onElegir={() => {}} />)
    const elegido = screen.getByText('Completo').closest('button')
    expect(elegido.getAttribute('aria-pressed')).toBe('true')
  })

  it('no pinta nada si el catálogo aún no llegó', () => {
    const { container } = render(
      <PaquetesCreditos paquetes={null} valor={null} onElegir={() => {}} />,
    )
    expect(container.textContent).toBe('')
  })
})

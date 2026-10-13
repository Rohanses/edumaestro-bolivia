// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import SemanaCard from './SemanaCard.jsx'

/**
 * Las páginas del Cuaderno de Actividades 2025 se ofrecen en la semana, pero no
 * se suman solas a la Práctica: el maestro marca la casilla.
 */
afterEach(cleanup)

const semana = { contenido: { id: 'c1', titulo: 'Números naturales' }, secuencia: null }
const cuaderno = { titulo: 'Números naturales', paginas: [49, 50] }

describe('SemanaCard · Cuaderno de Actividades', () => {
  it('muestra el tema y las páginas del cuaderno, y la casilla avisa al marcarla', () => {
    const onIncluirCuaderno = vi.fn()
    render(
      <SemanaCard
        numero={1}
        semana={semana}
        expandido
        cuaderno={cuaderno}
        incluirCuaderno={false}
        onIncluirCuaderno={onIncluirCuaderno}
      />,
    )
    expect(screen.getByText(/«Números naturales», págs\. 49–50/)).toBeTruthy()
    fireEvent.click(screen.getByRole('checkbox'))
    expect(onIncluirCuaderno).toHaveBeenCalledWith(true)
  })

  it('no ofrece nada cuando el tema no tiene cuaderno', () => {
    render(<SemanaCard numero={1} semana={semana} expandido cuaderno={null} />)
    expect(screen.queryByText(/Cuaderno de Actividades/)).toBeNull()
  })
})

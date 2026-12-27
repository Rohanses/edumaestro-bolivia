// @vitest-environment happy-dom
import { afterEach, describe, expect, it } from 'vitest'
import { MemoryRouter } from 'react-router-dom'
import { cleanup, render, screen } from '../test/domTesting.js'
import PeruInicio from './PeruInicio.jsx'

describe('página de inicio de Perú (vista previa)', () => {
  afterEach(cleanup)

  it('muestra los precios en soles y no deja pagar mientras el cobro está apagado', () => {
    render(
      <MemoryRouter>
        <PeruInicio />
      </MemoryRouter>,
    )
    expect(screen.getByText('S/ 9.90')).toBeTruthy()
    expect(screen.getByText(/Vista previa sólo para el administrador/)).toBeTruthy()
    for (const b of screen.getAllByRole('button', { name: 'Pronto' })) expect(b.disabled).toBe(true)
  })
})

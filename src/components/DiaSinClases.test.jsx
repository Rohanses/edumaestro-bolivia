// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import DiaSinClases from './DiaSinClases.jsx'

afterEach(cleanup)

const cursos = [{ id: 'c4', label: '4° A' }]

describe('día sin clases', () => {
  it('sin motivo no se guarda', () => {
    const onGuardar = vi.fn()
    render(<DiaSinClases abierto fechaInicial="2026-10-23" onGuardar={onGuardar} />)
    fireEvent.click(screen.getByRole('button', { name: 'Guardar' }))
    expect(onGuardar).not.toHaveBeenCalled()
    expect(screen.getByText(/Elige el motivo/)).toBeTruthy()
  })

  it('guarda la fecha pasada, el motivo y «seguir normal» por defecto', () => {
    const onGuardar = vi.fn()
    render(<DiaSinClases abierto fechaInicial="2026-10-23" onGuardar={onGuardar} />)
    fireEvent.click(screen.getByRole('button', { name: 'Reunión extraordinaria' }))
    fireEvent.click(screen.getByRole('button', { name: 'Guardar' }))
    expect(onGuardar).toHaveBeenCalledWith({
      fechas: ['2026-10-23'],
      datos: { motivo: 'reunion', detalle: '', retomar: false },
    })
  })

  it('avisa si ese día ya tenía lista pasada', () => {
    render(
      <DiaSinClases
        abierto
        fechaInicial="2026-10-23"
        cursos={cursos}
        marcas={{ c4: { '2026-10-23': { x: 'F' } } }}
      />,
    )
    expect(screen.getByText(/Ya habías pasado lista ese día en 4° A/)).toBeTruthy()
  })

  it('«Sí hubo clases» quita un día ya marcado', () => {
    const onQuitar = vi.fn()
    render(
      <DiaSinClases
        abierto
        fechaInicial="2026-10-26"
        diasSinClases={{ '2026-10-23': { motivo: 'paro' } }}
        onQuitar={onQuitar}
      />,
    )
    expect(screen.getByText(/Paro o movilización/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Sí hubo clases' }))
    expect(onQuitar).toHaveBeenCalledWith('2026-10-23')
  })
})

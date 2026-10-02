// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import ProyectoDemostracion from './ProyectoDemostracion.jsx'

afterEach(cleanup)

const cursos = [
  { id: 'a', label: '5° A' },
  { id: 'b', label: '5° B' },
]
const semanal = (inicio, n) =>
  Array.from({ length: n }, (_, i) => {
    const d = new Date(`${inicio}T12:00:00`)
    d.setDate(d.getDate() + 7 * i)
    return d.toISOString().slice(0, 10)
  })

describe('armar el proyecto de demostración', () => {
  it('con la fecha, muestra los ensayos de cada curso y descarga el plan', () => {
    const onProyectos = vi.fn()
    const onDescargar = vi.fn(async () => {})
    render(
      <ProyectoDemostracion
        abierto
        onCerrar={() => {}}
        cursos={cursos}
        fechasDe={(c) => (c.id === 'a' ? semanal('2026-09-14', 12) : semanal('2026-11-02', 2))}
        proyectos={{}}
        onProyectos={onProyectos}
        onDescargar={onDescargar}
      />,
    )
    const descargar = screen.getByRole('button', { name: 'Descargar el plan (PDF)' })
    expect(descargar.disabled).toBe(true)
    fireEvent.change(document.querySelector('input[type="date"]'), {
      target: { value: '2026-11-20' },
    })
    expect(screen.getByText(/8 clases: 28\/09/)).toBeTruthy()
    expect(screen.getByText(/menos de 8/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Descargar el plan (PDF)' }))
    expect(onDescargar).toHaveBeenCalledTimes(1)
    expect(onDescargar.mock.calls[0][0]).toMatchObject({
      fecha: '2026-11-20',
      cursoIds: ['a', 'b'],
      ensayos: 8,
    })
    expect(onProyectos).toHaveBeenCalled()
  })
})

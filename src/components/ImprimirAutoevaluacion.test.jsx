// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import ImprimirAutoevaluacion from './ImprimirAutoevaluacion.jsx'

afterEach(cleanup)

describe('imprimir la autoevaluación del trimestre', () => {
  it('ofrece las fichas y el registro del curso y trimestre elegidos', () => {
    const onFichas = vi.fn()
    const onRegistro = vi.fn()
    const cursos = [
      { id: 'a', label: '6° A', students: [{ name: 'ANA' }] },
      { id: 'b', label: '6° B', students: [{ name: 'LUIS' }, { name: 'EVA' }] },
    ]
    const periodos = [
      { id: 't1', label: 'Trimestre 1' },
      { id: 't3', label: 'Trimestre 3' },
    ]
    render(
      <ImprimirAutoevaluacion
        abierto
        onCerrar={() => {}}
        cursos={cursos}
        periodos={periodos}
        periodoInicial="t3"
        onFichas={onFichas}
        onRegistro={onRegistro}
      />,
    )
    // Un <select> avisa con «change», no con «input» como los campos de texto.
    const select = document.querySelector('[aria-label="Curso"]')
    act(() => {
      select.value = 'b'
      select.dispatchEvent(new Event('change', { bubbles: true }))
    })
    expect(document.body.textContent).toMatch(/\(2 fichas\)/)
    fireEvent.click(screen.getByText('Fichas para los estudiantes'))
    fireEvent.click(screen.getByText('Registro del curso'))
    expect(onFichas).toHaveBeenCalledWith([cursos[1]], periodos[1])
    expect(onRegistro).toHaveBeenCalledWith([cursos[1]], periodos[1])
  })

  it('con varios paralelos, por defecto sale UN documento con los tres', () => {
    const onFichas = vi.fn()
    const cursos = [
      { id: 'a', label: '4° A', students: [{ name: 'ANA' }] },
      { id: 'b', label: '4° B', students: [{ name: 'LUIS' }] },
      { id: 'c', label: '4° C', students: [{ name: 'EVA' }] },
    ]
    const periodos = [{ id: 't1', label: 'Trimestre 1' }]
    render(
      <ImprimirAutoevaluacion
        abierto
        onCerrar={() => {}}
        cursos={cursos}
        grupos={[{ clave: 'todos|primaria|4', etiqueta: '4° A, B y C', cursos }]}
        periodos={periodos}
        onFichas={onFichas}
        onRegistro={() => {}}
      />,
    )
    expect(document.body.textContent).toMatch(/\(3 fichas\)/)
    fireEvent.click(screen.getByText('Fichas para los estudiantes'))
    expect(onFichas).toHaveBeenCalledWith(cursos, periodos[0])
  })
})

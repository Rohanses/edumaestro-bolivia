// @vitest-environment happy-dom
import { afterEach, describe, expect, it } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import NotasTrimestre from './NotasTrimestre.jsx'

afterEach(cleanup)

const periodos = [
  { id: 't1', label: 'Trimestre 1' },
  { id: 't2', label: 'Trimestre 2' },
  { id: 't3', label: 'Trimestre 3' },
]
const nota = { t1: { a: 60, b: 45 }, t2: { a: 70, b: 50 }, t3: { a: 80, b: 52 } }
const calcular = (_c, p) => ({
  pdcs: [],
  filas: ['a', 'b'].map((clave, i) => ({
    numero: i + 1,
    nombre: clave === 'a' ? 'Ana' : 'Beto',
    clave,
    nota: nota[p.id][clave],
    porPdc: [],
    faltan: [],
  })),
  resumen: { estudiantes: 2, conNota: 2, promedio: 60, debajo: 0, sinAutoevaluacion: 0 },
})

describe('notas: todo el año', () => {
  it('«Todo el año» muestra el promedio anual y quién queda retenido', () => {
    render(
      <NotasTrimestre abierto cursos={[{ id: 'c', label: '4° A' }]} periodos={[periodos[2]]} todosLosPeriodos={periodos} calcular={calcular} />,
    )
    const select = document.querySelector('select[aria-label="Trimestre"]')
    fireEvent.change(select, { target: { value: '__anio' } })
    // Un <select> avisa con «change», no con «input».
    act(() => select.dispatchEvent(new Event('change', { bubbles: true })))
    expect(screen.getByText('Retenido')).toBeTruthy()
    expect(screen.getByText('Promovido')).toBeTruthy()
    // Ana: (60 + 70 + 80) / 3 = 70; Beto: (45 + 50 + 52) / 3 = 49.
    expect(screen.getByText('70')).toBeTruthy()
    expect(screen.getByText('49')).toBeTruthy()
  })

  it('sin los tres trimestres (EPJA, Inicial) no se ofrece', () => {
    render(<NotasTrimestre abierto cursos={[{ id: 'c', label: '4° A' }]} periodos={[periodos[2]]} calcular={calcular} />)
    expect(document.querySelector('select[aria-label="Trimestre"]')).toBeNull()
  })
})

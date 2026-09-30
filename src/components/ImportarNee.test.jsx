// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import ImportarNee from './ImportarNee.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'

afterEach(cleanup)

const grupos = [
  {
    id: 'a',
    label: '5° A',
    grade: '5',
    parallel: 'A',
    students: [{ name: 'APAZA MAMANI ANA' }, { name: 'QUISPE JUAN' }],
  },
  { id: 'b', label: '5° B', grade: '5', parallel: 'B', students: [{ name: 'QUISPE JUAN' }] },
]

describe('importar la lista de la dirección', () => {
  it('encuentra, deja elegir el dudoso y marca todo de una vez', () => {
    const onNee = vi.fn()
    render(
      <ImportarNee
        abierto
        onCerrar={() => {}}
        grupos={grupos}
        nee={{}}
        onNee={onNee}
        leerArchivo={async () => []}
      />,
    )
    fireEvent.change(document.querySelector('[aria-label="Lista de estudiantes"]'), {
      target: {
        value: 'Ana Apaza, 5° A, baja visión\nQuispe Juan, TDAH\nPérez Flores Pedro, 5° A, sordera',
      },
    })
    fireEvent.click(screen.getByRole('button', { name: /Buscar en mis cursos/ }))
    expect(screen.getByText('1 encontrados')).toBeTruthy()
    expect(screen.getByText('1 parecidos, revísalos')).toBeTruthy()
    expect(screen.getByText('1 no encontrados')).toBeTruthy()
    // El dudoso: se elige el de 5° B.
    fireEvent.change(document.querySelector('[aria-label="¿Quién es?"]'), {
      target: { value: `b|${claveEstudiante(grupos[1].students[0], grupos[1])}` },
    })
    // Un <select> de React escucha «change», no «input».
    const sel = document.querySelector('[aria-label="¿Quién es?"]')
    act(() => sel.dispatchEvent(new Event('change', { bubbles: true })))
    fireEvent.click(screen.getByRole('button', { name: 'Marcar 2 estudiantes' }))
    const nee = onNee.mock.calls[0][0]
    expect(nee.a[claveEstudiante(grupos[0].students[0], grupos[0])]).toMatchObject({
      tipo: 'Discapacidad',
      subtipo: 'Visual',
    })
    expect(nee.b[claveEstudiante(grupos[1].students[0], grupos[1])]).toMatchObject({ tipo: 'TDAH' })
    expect(nee.a[claveEstudiante(grupos[0].students[1], grupos[0])]).toBeUndefined()
  })
})

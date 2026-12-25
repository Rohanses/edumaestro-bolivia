// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import FichaEstudiante from './FichaEstudiante.jsx'

afterEach(cleanup)

const cursos = [
  { id: 'a', label: '4° A', students: [{ name: 'Ana Quispe' }, { name: 'Luis Mamani' }] },
  { id: 'b', label: '4° B', students: [{ name: 'Rosa Choque' }] },
]
const ficha = (curso, s) => ({
  nombre: s.name,
  curso: curso.label,
  necesidad: '',
  asistencia: { A: 9, R: 1, F: 2, L: 0, clases: 12, pct: 83, ultimasFaltas: [] },
  tareas: { total: 4, entrego: 3, enProceso: 0, noPresento: 1, sinMarcar: 0, pendientes: [{ titulo: 'Maqueta', fecha: '2026-11-02' }] },
  notas: [{ id: 't3', label: '3.er trimestre', nota: 72, valoracion: 'DO' }],
  observaciones: { positivas: 0, mejorar: 0, resumen: [] },
})

describe('ficha del estudiante (pantalla)', () => {
  it('se busca, se elige y se ve todo; el PDF recibe la ficha', () => {
    const onPdf = vi.fn()
    render(<FichaEstudiante abierto cursos={cursos} fichaDe={ficha} onPdf={onPdf} />)
    fireEvent.change(document.querySelector('input[aria-label="Buscar estudiante"]'), { target: { value: 'luis' } })
    expect(screen.queryByRole('button', { name: /Ana Quispe/ })).toBeNull()
    fireEvent.click(screen.getByRole('button', { name: /Luis Mamani/ }))
    expect(screen.getByText('83%')).toBeTruthy()
    expect(screen.getByText('3/4')).toBeTruthy()
    expect(screen.getByText(/Pendiente: «Maqueta»/)).toBeTruthy()
    const wa = [...document.querySelectorAll('a')].find((x) => x.getAttribute('href')?.startsWith('https://wa.me/?text='))
    expect(wa.textContent).toMatch(/Enviar a la familia/)
    fireEvent.click(screen.getByRole('button', { name: /PDF de una hoja/ }))
    expect(onPdf.mock.calls[0][0].nombre).toBe('Luis Mamani')
  })

  it('con varios cursos, se cambia de curso', () => {
    render(<FichaEstudiante abierto cursos={cursos} fichaDe={ficha} />)
    fireEvent.click(screen.getByRole('button', { name: '4° B' }))
    expect(screen.getByRole('button', { name: /Rosa Choque/ })).toBeTruthy()
  })
})

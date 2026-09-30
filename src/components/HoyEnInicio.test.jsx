// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'

const navigate = vi.fn()
vi.mock('react-router-dom', () => ({ useNavigate: () => navigate }))
const { default: HoyEnInicio } = await import('./HoyEnInicio.jsx')
const { PREFIJO_HOY } = await import('../lib/resumenHoy.js')

afterEach(() => {
  cleanup()
  localStorage.clear()
})

const jueves = new Date(2026, 9, 1, 8, 30)
const guardar = (cursos) =>
  localStorage.setItem(PREFIJO_HOY + 'u1', JSON.stringify({ v: 1, fecha: '2026-10-01', cursos }))

describe('hoy en Inicio', () => {
  it('muestra el curso de hoy y «Pasar lista» abre el cuaderno con ese curso', () => {
    guardar([
      {
        id: 'c5',
        label: '5° A',
        total: 30,
        fechas: ['2026-10-01'],
        dias: [4],
        horas: { 4: { inicio: '08:00', fin: '09:20' } },
        lista: 0,
        ausentes: 1,
      },
    ])
    render(<HoyEnInicio userId="u1" ahora={jueves} />)
    expect(screen.getByText('5° A')).toBeTruthy()
    expect(screen.getByText(/Lista sin pasar · ✈️ 1 ausente con tareas/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Pasar lista' }))
    expect(navigate).toHaveBeenCalledWith('/cuaderno', { state: { pasarLista: 'c5' } })
  })

  it('sin cuaderno guardado en el equipo, no aparece', () => {
    const { container } = render(<HoyEnInicio userId="u1" ahora={jueves} />)
    expect(container.textContent).toBe('')
  })
})

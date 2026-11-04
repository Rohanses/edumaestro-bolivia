// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import HoyEnClase from './HoyEnClase.jsx'

afterEach(cleanup)

const ahora = new Date(2026, 9, 1, 8, 30) // jueves 1 de octubre
const curso = { id: 'c5', label: '5° A', students: [{ name: 'A' }, { name: 'B' }] }
const clase = {
  fecha: '2026-10-01',
  numero: 2,
  tema: 'Fútbol: el cabeceo técnico',
  guia: { titulo: 'El cabeceo técnico' },
  productos: [{ id: 'x:hacer1' }],
}
const item = {
  curso,
  clase,
  mes: { etiqueta: 'PDC 1 · Octubre' },
  bloque: { inicio: '08:00', fin: '09:20' },
  estado: 'en-curso',
}

describe('hoy en clase', () => {
  it('dice el día, el curso, la hora y la clase del PDC', () => {
    render(<HoyEnClase items={[item]} ahora={ahora} />)
    expect(screen.getByRole('heading', { name: 'Hoy, Jueves 1 de octubre' })).toBeTruthy()
    expect(screen.getByText('Te toca 5° A.')).toBeTruthy()
    expect(screen.getByText('08:00–09:20')).toBeTruthy()
    expect(screen.getByText('El cabeceo técnico')).toBeTruthy()
  })

  it('con guía, todo lo del día a un clic', () => {
    const onPasarLista = vi.fn()
    const onDescargar = vi.fn()
    render(
      <HoyEnClase
        items={[item]}
        ahora={ahora}
        onPasarLista={onPasarLista}
        onDescargar={onDescargar}
      />,
    )
    fireEvent.click(screen.getByRole('button', { name: 'Pasar lista' }))
    fireEvent.click(screen.getByRole('button', { name: 'Evaluar' }))
    expect(onPasarLista.mock.calls.map((c) => c[1])).toEqual(['asistencia', 'evaluar'])
    // Los tres PDF van juntos en «Imprimir», para que el 📷 quepa en el celular.
    expect(screen.queryByRole('button', { name: 'Guía de hoy (PDF)' })).toBeNull()
    fireEvent.click(screen.getByRole('button', { name: /Imprimir/ }))
    for (const nombre of [
      'Guía de hoy (PDF)',
      'Lista para evaluar (PDF)',
      'Página del cuadernillo (PDF)',
    ])
      fireEvent.click(screen.getByRole('button', { name: nombre }))
    expect(onDescargar.mock.calls.map((c) => c[0])).toEqual(['guia', 'lista', 'pagina'])
  })

  it('el 📷 de la tarea abre las tareas del curso y dice cómo va la de hoy', () => {
    const onTareas = vi.fn()
    render(
      <HoyEnClase
        items={[item]}
        ahora={ahora}
        onPasarLista={() => {}}
        onTareas={onTareas}
        tareaDe={() => 'Tarea de hoy: «Maqueta» · 3 de 30 con foto'}
      />,
    )
    fireEvent.click(screen.getByRole('button', { name: '📷 Tarea y fotos' }))
    expect(onTareas).toHaveBeenCalledWith(item)
    expect(screen.getByText(/Tarea de hoy: «Maqueta» · 3 de 30 con foto/)).toBeTruthy()
  })

  it('un día sin clases muestra el motivo y no ofrece pasar lista', () => {
    const onHuboClases = vi.fn()
    render(
      <HoyEnClase
        items={[item]}
        ahora={ahora}
        sinClasesHoy={{ motivo: 'reunion', detalle: 'Convocada por la Distrital' }}
        onHuboClases={onHuboClases}
        onSinClases={() => {}}
      />,
    )
    expect(
      screen.getByText(/Hoy no hubo clases: Reunión extraordinaria · Convocada por la Distrital/),
    ).toBeTruthy()
    expect(screen.queryByRole('button', { name: 'Pasar lista' })).toBeNull()
    fireEvent.click(screen.getByRole('button', { name: 'Sí hubo clases' }))
    expect(onHuboClases).toHaveBeenCalled()
  })

  it('la clase que sigue a un día sin clases avisa qué retomar', () => {
    const onSinClases = vi.fn()
    render(
      <HoyEnClase
        items={[
          { ...item, clase: { ...clase, retomar: [{ fecha: '2026-09-29', titulo: 'El pase' }] } },
        ]}
        ahora={ahora}
        onSinClases={onSinClases}
      />,
    )
    expect(screen.getByText(/Retomar: El pase/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: '📅 Hoy no hay clases' }))
    expect(onSinClases).toHaveBeenCalled()
  })

  it('sin PDC para hoy, igual se puede pasar lista', () => {
    render(<HoyEnClase items={[{ ...item, clase: null }]} ahora={ahora} onPasarLista={() => {}} />)
    expect(screen.getByRole('button', { name: 'Pasar lista' })).toBeTruthy()
    expect(screen.queryByRole('button', { name: 'Evaluar' })).toBeNull()
  })

  it('sin clases hoy, dice cuál es la próxima', () => {
    render(<HoyEnClase items={[]} ahora={ahora} proxima={{ curso, fecha: '2026-10-05' }} />)
    expect(screen.getByText(/La próxima: lunes 5 con 5° A\./)).toBeTruthy()
  })
})

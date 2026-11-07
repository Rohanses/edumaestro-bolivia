// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { useState } from 'react'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import { ToastProvider } from './ui/Toast.jsx'
import CierreDelMes from './CierreDelMes.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'

afterEach(cleanup)

const curso = {
  id: 'c4',
  label: '4° A',
  grade: '4',
  parallel: 'A',
  students: [
    { name: 'ANA QUISPE', rude: '101' },
    { name: 'LUIS MAMANI', rude: '102' },
  ],
}
const pagina = (n, fecha) => ({
  numero: n,
  fecha,
  productos: [
    { id: `g${n}:hacer1`, dimension: 'hacer', medicion: 'cotejo', titulo: 'Saque', criterio: 0 },
    {
      id: `g${n}:saber`,
      dimension: 'saber',
      medicion: 'niveles',
      titulo: 'Cuadernillo',
      cuadernillo: true,
      criterio: 0,
    },
  ],
})
const mes = {
  id: 'trimestre-3-1',
  etiqueta: 'PDC 1 · Octubre',
  clases: [pagina(1, '2026-10-05'), pagina(2, '2026-10-12')],
}

/** El cuaderno de verdad guarda notas y cierres en su estado: aquí también. */
function Cuaderno({ alDescargar = () => {}, marcas = {} }) {
  const [notas, setNotas] = useState({})
  const [cierres, setCierres] = useState({})
  return (
    <ToastProvider>
      <CierreDelMes
        cursos={[curso]}
        mesesDe={() => [mes]}
        notas={notas}
        onNotas={setNotas}
        marcas={marcas}
        cierres={cierres}
        onCierres={setCierres}
        onDescargarDetallado={alDescargar}
      />
      <output data-testid="notas">{JSON.stringify(notas)}</output>
      <output data-testid="cierres">{JSON.stringify(cierres)}</output>
    </ToastProvider>
  )
}

describe('el cierre del mes', () => {
  it('califica la página del cuadernillo de cada clase con 1, 2 o 3', () => {
    render(<Cuaderno />)
    fireEvent.click(screen.getByRole('button', { name: 'Clase 2 de ANA QUISPE: 3' }))
    const notas = JSON.parse(document.querySelector('[data-testid="notas"]').textContent)
    expect(notas.c4['2026-10-12'][claveEstudiante(curso.students[0], curso)]['g2:saber']).toBe('3')
  })

  it('muestra lo que falta y no le pide nada a quien faltó', () => {
    const luis = claveEstudiante(curso.students[1], curso)
    const marcas = { c4: { '2026-10-05': { [luis]: 'F' }, '2026-10-12': { [luis]: 'F' } } }
    render(<Cuaderno marcas={marcas} />)
    fireEvent.click(screen.getByRole('button', { name: /Lo que falta/ }))
    expect(screen.getByText('ANA QUISPE')).toBeTruthy()
    expect(screen.queryByText('LUIS MAMANI')).toBeNull()
  })

  it('confirmar el mes lo deja registrado, y se puede reabrir', () => {
    render(<Cuaderno />)
    fireEvent.click(screen.getByRole('button', { name: /Lo que falta/ }))
    fireEvent.click(screen.getByRole('button', { name: 'Confirmar PDC 1 · Octubre' }))
    expect(
      JSON.parse(document.querySelector('[data-testid="cierres"]').textContent).c4['trimestre-3-1'],
    ).toMatch(/^\d{4}-\d{2}-\d{2}$/)
    fireEvent.click(screen.getByRole('button', { name: 'Reabrir el PDC' }))
    expect(
      JSON.parse(document.querySelector('[data-testid="cierres"]').textContent).c4['trimestre-3-1'],
    ).toBeUndefined()
  })

  it('descarga el registro detallado del curso', () => {
    const alDescargar = vi.fn()
    render(<Cuaderno alDescargar={alDescargar} />)
    fireEvent.click(screen.getByRole('button', { name: /Lo que falta/ }))
    fireEvent.click(screen.getByRole('button', { name: 'Registro detallado (PDF)' }))
    expect(alDescargar).toHaveBeenCalledWith(curso)
  })
})

describe('lo que falta, por clase', () => {
  const ana = claveEstudiante(curso.students[0], curso)
  const luis = claveEstudiante(curso.students[1], curso)

  function conNotas(onPonerNotas) {
    // Clase 1 completa; en la clase 2 falta el Hacer de los dos.
    const notas = {
      c4: {
        '2026-10-05': {
          [ana]: { 'g1:hacer1': '1', 'g1:saber': '3' },
          [luis]: { 'g1:hacer1': '1', 'g1:saber': '2' },
        },
        '2026-10-12': { [ana]: { 'g2:saber': '3' }, [luis]: { 'g2:saber': '2' } },
      },
    }
    render(
      <ToastProvider>
        <CierreDelMes
          cursos={[curso]}
          mesesDe={() => [mes]}
          notas={notas}
          onNotas={() => {}}
          marcas={{}}
          cierres={{}}
          onCierres={() => {}}
          onDescargarDetallado={() => {}}
          onPonerNotas={onPonerNotas}
        />
      </ToastProvider>,
    )
    fireEvent.click(screen.getByRole('button', { name: /Lo que falta/ }))
  }

  it('lista sólo la clase incompleta y lleva a ponerle notas', () => {
    const onPonerNotas = vi.fn()
    conNotas(onPonerNotas)
    expect(screen.queryByText(/^Clase 1/)).toBeNull()
    expect(screen.getByText('2 sin nota')).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Poner notas' }))
    expect(onPonerNotas).toHaveBeenCalledWith(curso, '2026-10-12')
  })

  it('sin a dónde ir, no ofrece «Poner notas»', () => {
    conNotas(undefined)
    expect(screen.queryByRole('button', { name: 'Poner notas' })).toBeNull()
  })
})

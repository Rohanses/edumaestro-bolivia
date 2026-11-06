// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import { ToastProvider } from './ui/Toast.jsx'
import EvaluarClase from './EvaluarClase.jsx'

afterEach(cleanup)

const curso = { id: 'c1', label: '4° A', students: [{ name: 'ANA', rude: 'A1' }] }

function montar(props) {
  render(
    <ToastProvider>
      <EvaluarClase
        curso={curso}
        fecha="2026-10-15"
        clase={null}
        notas={{}}
        onNotas={() => {}}
        {...props}
      />
    </ToastProvider>,
  )
}

describe('evaluar una clase sin PDC', () => {
  it('lleva al paso de los PDC con un botón, no sólo con un aviso', () => {
    const onPreparar = vi.fn()
    montar({ onPreparar })
    fireEvent.click(screen.getByRole('button', { name: 'Conectar mis PDC' }))
    expect(onPreparar).toHaveBeenCalledWith(3)
  })

  it('sin a dónde ir, sólo avisa', () => {
    montar({})
    expect(screen.getByText(/sale de tus PDC/)).toBeTruthy()
    expect(screen.queryByRole('button', { name: 'Conectar mis PDC' })).toBeNull()
  })
})

describe('«Todos…» con la lista del día', () => {
  it('no le pone la nota al que faltó ni al que tiene licencia', () => {
    const tres = {
      id: 'c1',
      label: '4° A',
      students: [
        { name: 'ANA', rude: 'A1' },
        { name: 'BETO', rude: 'B2' },
        { name: 'CARLA', rude: 'C3' },
      ],
    }
    const producto = {
      id: 'p1',
      dimension: 'saber',
      titulo: 'Prueba',
      medicion: 'conteo',
      meta: 3,
      trabajo: true,
    }
    const onNotas = vi.fn()
    render(
      <ToastProvider>
        <EvaluarClase
          curso={tres}
          fecha="2026-10-15"
          clase={{ fecha: '2026-10-15', productos: [producto] }}
          notas={{}}
          onNotas={onNotas}
          asistencia={{ 'R:A1': 'A', 'R:B2': 'F', 'R:C3': 'L' }}
        />
      </ToastProvider>,
    )
    expect(screen.getByText('Faltó')).toBeTruthy()
    expect(screen.getByText('Licencia')).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Todos con 3 de 3' }))
    const dia = onNotas.mock.calls[0][0].c1['2026-10-15']
    expect(Object.keys(dia)).toEqual(['R:A1'])
    expect(dia['R:A1'].p1).toBe('3')
    expect(
      screen.getByText(/2 estudiantes que faltaron o tienen licencia no se les puso nada/),
    ).toBeTruthy()
  })
})

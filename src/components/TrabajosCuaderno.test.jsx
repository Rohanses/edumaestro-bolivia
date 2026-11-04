// @vitest-environment happy-dom
import 'fake-indexeddb/auto'
import { useState } from 'react'
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import { ToastProvider } from './ui/Toast.jsx'
import TrabajosCuaderno from './TrabajosCuaderno.jsx'

vi.mock('../lib/permisosNube.js', () => ({
  subirPermisosPendientes: async () => ({ subidas: 0, pendientes: 0 }),
  borrarPermisoDeLaNube: async () => {},
}))

afterEach(cleanup)

const c1 = { id: 'c1', label: '4° B', grade: '4', parallel: 'B', students: [{ name: 'APAZA ANA' }] }
const c2 = { id: 'c2', label: '5° A', grade: '5', parallel: 'A', students: [{ name: 'CRUZ EVA' }] }

function Prueba({ cursoInicial }) {
  const [trabajos, setTrabajos] = useState({})
  const [notas, setNotas] = useState({})
  return (
    <ToastProvider>
      <TrabajosCuaderno
        abierto
        onCerrar={() => {}}
        cursos={[c1, c2]}
        cursoInicial={cursoInicial}
        fechasDe={() => []}
        trabajos={trabajos}
        onTrabajos={setTrabajos}
        notas={notas}
        onNotas={setNotas}
        onCalificar={() => {}}
        userId="u-tareas"
      />
    </ToastProvider>
  )
}

describe('tareas y fotos', () => {
  it('abre en el curso de «Hoy» y, con sólo el nombre, va directo a marcar y fotografiar', () => {
    render(<Prueba cursoInicial="c2" />)
    expect(document.querySelector('select[aria-label="Curso"]').value).toBe('c2')
    fireEvent.change(document.querySelector('[aria-label="Nombre de la tarea"]'), {
      target: { value: 'Maqueta del ciclo del agua' },
    })
    fireEvent.click(screen.getByRole('button', { name: /Guardar y marcar quién entregó/ }))
    // La tarea misma, con la entrega y la cámara en la fila de cada estudiante.
    expect(screen.getByRole('button', { name: 'CRUZ EVA: Sí' })).toBeTruthy()
    expect(screen.getByRole('button', { name: 'Tomar foto del trabajo de CRUZ EVA' })).toBeTruthy()
  })
})

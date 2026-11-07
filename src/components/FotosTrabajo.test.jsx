// @vitest-environment happy-dom
import 'fake-indexeddb/auto'
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import FotosTrabajo from './FotosTrabajo.jsx'
import PorcentajesCuaderno from './PorcentajesCuaderno.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import { contarFotosDeTrabajos } from '../lib/fotosCuaderno.js'

afterEach(cleanup)

const esperar = async (fn) => {
  for (let i = 0; i < 50; i++) {
    try {
      return fn()
    } catch {
      await act(() => new Promise((r) => setTimeout(r, 20)))
    }
  }
  return fn()
}
const elegirArchivo = async (input, archivo) => {
  Object.defineProperty(input, 'files', { value: [archivo], configurable: true })
  await act(async () => {
    input.dispatchEvent(new Event('change', { bubbles: true }))
  })
}

// supabase.js crea el cliente al cargar y en Node 20 (el de CI) revienta sin
// WebSocket: las fotos de tareas no tocan la red, así que basta con apartarlo.
vi.mock('../lib/permisosNube.js', () => ({
  subirPermisosPendientes: async () => ({ subidas: 0, pendientes: 0 }),
  borrarPermisoDeLaNube: async () => {},
}))

const curso = { id: 'c1', label: '4° B', grade: '4', parallel: 'B', students: [{ name: 'APAZA ANA' }, { name: 'CRUZ EVA' }] }
const trabajo = { id: 't1', titulo: 'Fracciones', fecha: '2026-10-27', dimension: 'hacer', medicion: 'entrega' }
const [ana, eva] = curso.students.map((s) => claveEstudiante(s, curso))
const notas = { c1: { '2026-10-27': { [ana]: { 'trabajo:t1': 'S' }, [eva]: { 'trabajo:t1': 'N' } } } }

describe('fotos de una tarea', () => {
  it('guarda la foto del trabajo en el celular y muestra lo que se marcó', async () => {
    let cambios = 0
    render(
      <FotosTrabajo
        abierto
        onCerrar={() => {}}
        userId="u-prueba"
        curso={curso}
        trabajo={trabajo}
        notas={notas}
        cursos={[curso]}
        trabajos={{ c1: [trabajo] }}
        onCambio={() => (cambios += 1)}
      />,
    )
    await esperar(() => expect(screen.getByText('0 de 2 con foto · 1 entregaron · 1 NP')).toBeTruthy())
    // Lo marcado se ve en la misma fila que la cámara.
    expect(screen.getByRole('button', { name: 'APAZA ANA: Sí' }).getAttribute('aria-pressed')).toBe('true')
    expect(screen.getByRole('button', { name: 'CRUZ EVA: No presentó' }).getAttribute('aria-pressed')).toBe('true')
    const boton = screen.getByRole('button', { name: 'Tomar foto del trabajo de APAZA ANA' })
    const input = boton.nextElementSibling
    expect(input.getAttribute('capture')).toBe('environment')
    await elegirArchivo(input, new File([new Uint8Array([255, 216, 1])], 'a.jpg', { type: 'image/jpeg' }))
    await esperar(() => expect(screen.getByText('1 de 2 con foto · 1 entregaron · 1 NP')).toBeTruthy())
    expect(cambios).toBe(1)
    expect(await contarFotosDeTrabajos('u-prueba')).toEqual({ t1: 1 })
    // Las fotos de tareas no salen del equipo: el aviso de la copia aparece.
    expect(screen.getByText('Todavía no guardaste una copia de tus fotos')).toBeTruthy()
  })
})

describe('marcar la entrega junto a la foto', () => {
  const base = { abierto: true, onCerrar: () => {}, curso, trabajo, cursos: [curso], trabajos: { c1: [trabajo] } }

  it('marca, desmarca y completa a los demás', () => {
    const onNotas = vi.fn()
    render(<FotosTrabajo {...base} userId={null} notas={{}} onNotas={onNotas} />)
    fireEvent.click(screen.getByRole('button', { name: 'CRUZ EVA: En proceso' }))
    expect(onNotas.mock.calls[0][0].c1['2026-10-27'][eva]['trabajo:t1']).toBe('P')
    fireEvent.click(screen.getByRole('button', { name: '✅ Los demás entregaron' }))
    const todos = onNotas.mock.calls[1][0].c1['2026-10-27']
    expect([todos[ana]['trabajo:t1'], todos[eva]['trabajo:t1']]).toEqual(['S', 'S'])
    // Sin cuenta no hay cámara, pero se puede marcar igual.
    expect(screen.queryByRole('button', { name: /Tomar foto/ })).toBeNull()
  })

  it('volver a tocar lo marcado lo borra', () => {
    const onNotas = vi.fn()
    render(<FotosTrabajo {...base} userId={null} notas={notas} onNotas={onNotas} />)
    fireEvent.click(screen.getByRole('button', { name: 'APAZA ANA: Sí' }))
    expect(onNotas.mock.calls[0][0].c1['2026-10-27'][ana]).toBeUndefined()
  })

  it('con puntaje, la nota no pasa del «sobre»', () => {
    const onNotas = vi.fn()
    const conPuntaje = { ...trabajo, medicion: 'puntaje', sobre: 20 }
    render(<FotosTrabajo {...base} trabajo={conPuntaje} userId={null} notas={{}} onNotas={onNotas} />)
    fireEvent.change(document.querySelector('[aria-label="Puntaje de APAZA ANA"]'), { target: { value: '25' } })
    expect(onNotas.mock.calls[0][0].c1['2026-10-27'][ana]['trabajo:t1']).toBe('20')
  })

  it('«uno tras otro» va al siguiente sin foto y se salta a quien no entregó', async () => {
    render(<FotosTrabajo {...base} userId="u-seguido" notas={notas} onNotas={() => {}} />)
    fireEvent.click(await esperar(() => screen.getByRole('button', { name: '📷 Fotografiar uno tras otro' })))
    expect(screen.getByText('Ahora:')).toBeTruthy()
    // CRUZ EVA tiene «No»: la siguiente es APAZA ANA; al saltarla no queda nadie.
    fireEvent.click(screen.getByRole('button', { name: 'Saltar' }))
    expect(screen.getByText(/ya no queda nadie sin foto \(saltaste 1\)/)).toBeTruthy()
  })
})

describe('panel de porcentajes', () => {
  it('muestra entregas y quién necesita apoyo', () => {
    render(
      <PorcentajesCuaderno
        abierto
        onCerrar={() => {}}
        cursos={[curso]}
        fechasPorCurso={{ c1: ['2026-10-27'] }}
        marcas={{ c1: { '2026-10-27': { [ana]: 'A', [eva]: 'F' } } }}
        notas={notas}
        trabajos={{ c1: [trabajo] }}
        fotosPorTrabajo={{ t1: 1 }}
      />,
    )
    const enGrande = [...document.querySelectorAll('p.text-2xl')].map((p) => p.textContent)
    expect(enGrande).toEqual(['50%', '50%', '50%']) // asistencia, completas y con foto
    expect(screen.getByText('CRUZ EVA')).toBeTruthy()
    expect(screen.getByText('0 de 1 · 0%')).toBeTruthy()
  })
})

describe('«No presentó» y recordatorio (05-11-2026)', () => {
  const base = { abierto: true, onCerrar: () => {}, curso, cursos: [curso], userId: null }

  it('en un trabajo con puntaje, NP marca «NP» y se puede quitar', () => {
    const conPuntaje = { ...trabajo, medicion: 'puntaje', sobre: 20 }
    const onNotas = vi.fn()
    render(<FotosTrabajo {...base} trabajo={conPuntaje} trabajos={{ c1: [conPuntaje] }} notas={{}} onNotas={onNotas} />)
    fireEvent.click(screen.getByRole('button', { name: 'CRUZ EVA: No presentó' }))
    expect(onNotas.mock.calls[0][0].c1['2026-10-27'][eva]['trabajo:t1']).toBe('NP')
  })

  it('guarda el recordatorio de un estudiante', () => {
    const onRecordatorio = vi.fn()
    render(<FotosTrabajo {...base} trabajo={trabajo} trabajos={{ c1: [trabajo] }} notas={{}} onRecordatorio={onRecordatorio} />)
    fireEvent.click(screen.getByRole('button', { name: 'Recordatorio de CRUZ EVA' }))
    fireEvent.click(screen.getByRole('button', { name: 'Trae el lunes' }))
    fireEvent.click(screen.getByRole('button', { name: 'Guardar' }))
    expect(onRecordatorio).toHaveBeenCalledWith(eva, 'Trae el lunes')
  })
})

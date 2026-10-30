// @vitest-environment happy-dom
import 'fake-indexeddb/auto'
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, render, screen } from '../test/domTesting.js'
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
    await esperar(() => expect(screen.getByText('0 de 2 con foto')).toBeTruthy())
    expect(screen.getByText('Sí')).toBeTruthy()
    expect(screen.getByText('No')).toBeTruthy()
    const boton = screen.getByRole('button', { name: 'Tomar foto del trabajo de APAZA ANA' })
    const input = boton.nextElementSibling
    expect(input.getAttribute('capture')).toBe('environment')
    await elegirArchivo(input, new File([new Uint8Array([255, 216, 1])], 'a.jpg', { type: 'image/jpeg' }))
    await esperar(() => expect(screen.getByText('1 de 2 con foto')).toBeTruthy())
    expect(cambios).toBe(1)
    expect(await contarFotosDeTrabajos('u-prueba')).toEqual({ t1: 1 })
    // Las fotos de tareas no salen del equipo: el aviso de la copia aparece.
    expect(screen.getByText('Todavía no guardaste una copia de tus fotos')).toBeTruthy()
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

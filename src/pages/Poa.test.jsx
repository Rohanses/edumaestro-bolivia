// @vitest-environment happy-dom
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { MemoryRouter } from 'react-router-dom'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import { ToastProvider } from '../components/ui/Toast.jsx'
import Poa from './Poa.jsx'
import PoaRecibir from './PoaRecibir.jsx'
import { enlaceParaMaestros, leerBorrador, leerDelColegio, poaVacio } from '../lib/poa/poa.js'

let usuario = { id: 'dir1' }
vi.mock('../hooks/useAuth.js', () => ({
  useAuth: () => ({ user: usuario, profile: { unidad_educativa: 'Simón Bolívar', distrito: 'El Alto 1' } }),
}))

afterEach(cleanup)
beforeEach(() => {
  localStorage.clear()
  usuario = { id: 'dir1' }
})

const conTodo = (ui, ruta = '/poa') =>
  render(
    <MemoryRouter initialEntries={[ruta]}>
      <ToastProvider>{ui}</ToastProvider>
    </MemoryRouter>,
  )

describe('asistente del POA', () => {
  it('toma el colegio del perfil y guarda el borrador en el aparato', () => {
    conTodo(<Poa />)
    expect(document.querySelector('#nombre, input')?.value).toBe('Simón Bolívar')
    fireEvent.click(screen.getByRole('button', { name: '3. Objetivo' }))
    fireEvent.click(screen.getByRole('button', { name: /Armar un borrador/ }))
    expect(leerBorrador('dir1').objetivo).toMatch(/^Fortalecer la comprensión lectora/)
  })

  it('suma una acción sugerida y al final dice qué falta', () => {
    conTodo(<Poa />)
    fireEvent.click(screen.getByRole('button', { name: '4. Acciones' }))
    fireEvent.click(screen.getByRole('button', { name: /15 minutos diarios de lectura/ }))
    expect(leerBorrador('dir1').acciones).toHaveLength(1)
    fireEvent.click(screen.getByRole('button', { name: '8. Listo' }))
    expect(screen.getByText('Todavía falta:')).toBeTruthy()
    expect(screen.getByText('las acciones de contingencia de riesgos')).toBeTruthy()
  })
})

describe('el maestro recibe el enlace', () => {
  it('lo guarda para sus PDC', () => {
    const p = poaVacio(2027)
    p.colegio.nombre = 'Simón Bolívar'
    p.objetivo = 'Fortalecer la lectura.'
    const enlace = enlaceParaMaestros(p, 'https://pdcfaster.com')
    usuario = { id: 'maestro1' }
    conTodo(<PoaRecibir />, `/poa/recibir${enlace.slice(enlace.indexOf('#'))}`)
    expect(screen.getByText('Fortalecer la lectura.')).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: /Usar en mis planificaciones/ }))
    expect(leerDelColegio('maestro1').objetivo).toBe('Fortalecer la lectura.')
    expect(screen.getByText(/Va solo en tus planificaciones nuevas/)).toBeTruthy()
  })
})

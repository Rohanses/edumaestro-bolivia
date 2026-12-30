// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, render, screen } from '../test/domTesting.js'
import { ToastProvider } from './ui/Toast.jsx'

const respuesta = { filas: [], faltaMigracion: false, error: null }
vi.mock('../lib/adminQueries.js', () => ({
  fetchRecuperarMaestros: vi.fn(async () => respuesta),
  marcarContactado: vi.fn(async () => {}),
}))

const { default: AdminRecuperar } = await import('./AdminRecuperar.jsx')

const pinta = async () => {
  render(
    <ToastProvider>
      <AdminRecuperar />
    </ToastProvider>,
  )
  // Deja que la consulta (mock) responda antes de mirar.
  await act(async () => {})
}

describe('/admin → Recuperar', () => {
  afterEach(() => {
    cleanup()
    respuesta.filas = []
    respuesta.faltaMigracion = false
  })

  it('agrupa por motivo y cada maestro tiene su WhatsApp con el mensaje', async () => {
    respuesta.filas = [
      {
        id: 'a',
        nombre_completo: 'Ana Mamani',
        telefono: '71234567',
        motivo: 'cuaderno_sin_lista',
        pdcs_total: 2,
        creditos: 3,
        creditos_comprados: 0,
        ultimo_uso: new Date().toISOString(),
      },
      {
        id: 'b',
        nombre_completo: 'Luis Choque',
        telefono: null,
        motivo: 'sin_primer_pdc',
        pdcs_total: 0,
        creditos: 5,
        creditos_comprados: 0,
        ultimo_uso: new Date().toISOString(),
      },
    ]
    await pinta()
    expect(screen.getByText('Ana Mamani')).toBeTruthy()
    expect(screen.getByText(/Abrió el Cuaderno sin cargar su lista/)).toBeTruthy()
    expect(screen.getByText(/no hizo su primer PDC/)).toBeTruthy()
    const enlaces = [...document.querySelectorAll('a')].map((a) => a.getAttribute('href'))
    expect(enlaces[0].startsWith('https://wa.me/59171234567?text=')).toBe(true)
    expect(enlaces[1].startsWith('https://wa.me/?text=')).toBe(true)
    const marcas = [...document.querySelectorAll('button')].filter(
      (b) => b.textContent === '✓ Ya le escribí',
    )
    expect(marcas).toHaveLength(2)
  })

  it('sin la migración lo dice en vez de mostrar una lista vacía', async () => {
    respuesta.faltaMigracion = true
    await pinta()
    expect(screen.getByText(/Falta el cambio en la base/)).toBeTruthy()
    expect(screen.queryByText(/Nadie por recuperar/)).toBeNull()
  })
})

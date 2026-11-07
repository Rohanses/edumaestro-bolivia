// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'

/**
 * El botón de descarga de «Materiales del PDC», cableado de verdad.
 *
 * POR QUÉ ESTE TEST. Lo de CEA no fue un fallo del generador: fue el CABLE. La
 * pantalla dibujaba su vista previa, el botón decía «Descargando» y lo que se
 * llamaba por detrás no entregaba archivo. Aquí se comprueba lo que el modal
 * llama al pulsar, con qué área y con qué datos del maestro; que el PDF salga
 * bien es cosa de `dinamicasPrimaria.test.js`, que mira los bytes.
 */
const descargarDinamicas = vi.fn(() => Promise.resolve())
const toast = vi.fn()

vi.mock('../lib/dinamicasPrimariaPDF.js', () => ({ descargarDinamicas }))
vi.mock('../lib/analytics.js', () => ({ track: vi.fn() }))
vi.mock('./ui/Toast.jsx', () => ({ useToast: () => ({ toast, confirmar: vi.fn() }) }))
vi.mock('../hooks/useAuth.js', () => ({
  useAuth: () => ({
    profile: { nombre_completo: 'Prof. Rosa Mamani', unidad_educativa: 'U.E. Simón Bolívar' },
  }),
}))

const { default: EvaluacionModal } = await import('./EvaluacionModal.jsx')

const semana = (contenido) => ({ contenido, momentos: 'Práctica…', recursos: 'Textos' })

const PDC = {
  nivel: 'Primaria',
  grado: '3.ro',
  trimestre: 1,
  pdc_areas: [
    { area: 'Matemática', semanas: [semana('Multiplicación de dos cifras')], criterios: {} },
    {
      area: 'Comunicación y Lenguajes',
      semanas: [semana('El cuento y sus partes')],
      criterios: {},
    },
  ],
}

afterEach(() => {
  cleanup()
  descargarDinamicas.mockClear()
  toast.mockClear()
  document.body.style.overflow = ''
})

const boton = (texto) => screen.getByRole('button', { name: new RegExp(texto) })

describe('Materiales del PDC · dinámicas de Primaria', () => {
  it('ofrece las dinámicas en Primaria', () => {
    render(<EvaluacionModal open onClose={() => {}} pdc={PDC} />)
    expect(screen.queryByRole('button', { name: /Dinámicas para imprimir/ })).toBeTruthy()
  })

  // En Inicial el niño todavía no lee la consigna, y en Secundaria estas
  // dinámicas no corresponden a la edad: el botón no puede ni aparecer.
  it('no las ofrece fuera de Primaria', () => {
    render(<EvaluacionModal open onClose={() => {}} pdc={{ ...PDC, nivel: 'Secundaria' }} />)
    expect(screen.queryByRole('button', { name: /Dinámicas para imprimir/ })).toBeNull()
    cleanup()
    render(<EvaluacionModal open onClose={() => {}} pdc={{ ...PDC, nivel: 'Inicial' }} />)
    expect(screen.queryByRole('button', { name: /Dinámicas para imprimir/ })).toBeNull()
  })

  it('enseña las consignas de verdad, no un ejemplo', () => {
    render(<EvaluacionModal open onClose={() => {}} pdc={PDC} />)
    fireEvent.click(boton('Dinámicas para imprimir'))
    expect(screen.queryByText(/Une cada multiplicación con su resultado/)).toBeTruthy()
    expect(screen.queryByText('Multiplicación de dos cifras')).toBeTruthy()
  })

  it('descarga el PDF del área elegida, con los datos del maestro', async () => {
    render(<EvaluacionModal open onClose={() => {}} pdc={PDC} />)
    fireEvent.click(boton('Dinámicas para imprimir'))
    fireEvent.click(boton('^Comunicación y Lenguajes$'))
    fireEvent.click(boton('Descargar PDF'))
    await act(async () => {})

    expect(descargarDinamicas).toHaveBeenCalledTimes(1)
    const [pdcRecibido, areas, datos] = descargarDinamicas.mock.calls[0]
    expect(pdcRecibido.nivel).toBe('Primaria')
    expect(areas).toHaveLength(2)
    expect(datos.area).toBe('Comunicación y Lenguajes')
    expect(datos.maestro).toBe('Prof. Rosa Mamani')
    expect(datos.unidad_educativa).toBe('U.E. Simón Bolívar')
  })

  it('sin elegir área usa la primera del plan', async () => {
    render(<EvaluacionModal open onClose={() => {}} pdc={PDC} />)
    fireEvent.click(boton('Dinámicas para imprimir'))
    fireEvent.click(boton('Descargar PDF'))
    await act(async () => {})
    expect(descargarDinamicas.mock.calls[0][2].area).toBe('Matemática')
  })

  // El toast anunciando una descarga que no ocurrió fue exactamente el fallo de
  // CEA: si la generación revienta, hay que decirlo.
  it('si la generación falla, lo dice en vez de anunciar la descarga', async () => {
    descargarDinamicas.mockRejectedValueOnce(new Error('sin temas'))
    render(<EvaluacionModal open onClose={() => {}} pdc={PDC} />)
    fireEvent.click(boton('Dinámicas para imprimir'))
    fireEvent.click(boton('Descargar PDF'))
    await act(async () => {})
    expect(toast).toHaveBeenCalledWith(expect.stringContaining('No se pudo'), 'error')
  })

  it('sin temas en las semanas no deja descargar, y dice qué falta', () => {
    const vacio = { ...PDC, pdc_areas: [{ area: 'Matemática', semanas: [], criterios: {} }] }
    render(<EvaluacionModal open onClose={() => {}} pdc={vacio} />)
    fireEvent.click(boton('Dinámicas para imprimir'))
    expect(screen.getByRole('button', { name: /Descargar/ }).disabled).toBe(true)
    expect(screen.getByRole('status').textContent).toMatch(/elige los temas/)
  })

  it('sin plan armado abre en un documento que sí se descarga', () => {
    const vacio = { ...PDC, pdc_areas: [{ area: 'Matemática', semanas: [], criterios: {} }] }
    render(<EvaluacionModal open onClose={() => {}} pdc={vacio} />)
    // Antes abría en la rúbrica trimestral, sin botón y sin explicar por qué.
    expect(screen.getByRole('button', { name: /Descargar/ }).disabled).toBe(false)
  })
})

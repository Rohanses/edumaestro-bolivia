// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'

/**
 * Las dos cosas que el maestro pidió de esta ventana.
 *
 * 1) Un estudiante puede necesitar adaptación en VARIOS temas del trimestre.
 *    Se elegía uno solo, así que quien trabaja cuatro temas tenía que repetir
 *    al estudiante cuatro veces o dejar fuera su plan.
 * 2) La lista de plantillas se quedaba ABIERTA al elegir una, tapando el campo
 *    donde acababa de escribirse el texto: el maestro no veía el resultado de
 *    lo que había pulsado.
 */

const BANCO = [
  {
    id: 'g1',
    ambito: 'general',
    etiqueta: 'Más tiempo en las actividades',
    adaptacion: 'Se concede tiempo adicional para terminar las tareas de aula.',
  },
  {
    id: 'g2',
    ambito: 'general',
    etiqueta: 'Apoyo individualizado',
    adaptacion: 'Se acompaña de forma individual durante la práctica.',
  },
]

vi.mock('../lib/catalogoQueries.js', () => ({
  fetchAdaptaciones: () => Promise.resolve(BANCO),
}))

const { default: AdaptacionesCurriculares, adaptacionesVacias } = await import(
  './AdaptacionesCurriculares.jsx'
)

const PLAN = [
  { area: 'Matemática', titulo: 'La multiplicación' },
  { area: 'Matemática', titulo: 'La división' },
  { area: 'Matemática', titulo: 'Fracciones' },
]

afterEach(cleanup)

/** Monta la ventana ya desplegada, con un estudiante y el banco cargado. */
async function montar(valorInicial) {
  const estado = { valor: valorInicial }
  const onChange = vi.fn((v) => {
    estado.valor = v
  })
  render(
    <AdaptacionesCurriculares valor={estado.valor} onChange={onChange} contenidosDelPlan={PLAN} />,
  )
  fireEvent.click(screen.getByRole('button', { name: /Adaptaciones curriculares/i }))
  // El banco se pide al abrir la sección.
  await act(async () => {})
  return { estado, onChange }
}

const estudiante = (contenido = '') => ({
  contenido,
  tipo: '',
  tipoOtro: '',
  adaptacion: '',
  criterio: '',
  barrera: '',
  momento: '',
  responsable: '',
  indicador: '',
})

describe('elegir varios temas para adaptar', () => {
  it('ofrece una casilla por cada tema del plan, no una lista de uno', async () => {
    await montar({ ...adaptacionesVacias(), significativas: [estudiante()] })
    const casillas = screen.getAllByRole('checkbox')
    expect(casillas).toHaveLength(PLAN.length)
    expect(casillas.every((c) => !c.checked)).toBe(true)
    expect(screen.queryByText(/Todavía no marcaste ningún tema/)).toBeTruthy()
  })

  it('marcar un segundo tema no reemplaza al primero', async () => {
    const { estado, onChange } = await montar({
      ...adaptacionesVacias(),
      significativas: [estudiante('La multiplicación')],
    })
    fireEvent.click(screen.getAllByRole('checkbox')[1])
    expect(onChange).toHaveBeenCalled()
    expect(estado.valor.significativas[0].contenido).toBe('La multiplicación\nLa división')
  })

  it('cuenta los que llevas marcados', async () => {
    await montar({
      ...adaptacionesVacias(),
      significativas: [estudiante('La multiplicación\nFracciones')],
    })
    expect(screen.queryByText(/2 de 3 temas marcados/)).toBeTruthy()
  })

  it('desmarcar quita ese tema y deja los demás', async () => {
    const { estado } = await montar({
      ...adaptacionesVacias(),
      significativas: [estudiante('La multiplicación\nLa división')],
    })
    fireEvent.click(screen.getAllByRole('checkbox')[0])
    expect(estado.valor.significativas[0].contenido).toBe('La división')
  })
})

describe('la lista de plantillas', () => {
  it('se cierra sola al elegir una, y deja el texto aplicado', async () => {
    const { estado } = await montar(adaptacionesVacias())

    fireEvent.click(screen.getByRole('button', { name: /Plantillas/i }))
    const opcion = screen.getByRole('button', { name: /Más tiempo en las actividades/i })
    expect(opcion).toBeTruthy()

    fireEvent.click(opcion)
    // La plantilla se aplicó…
    expect(estado.valor.general).toContain('tiempo adicional')
    // …y la lista ya no está delante.
    expect(screen.queryByRole('button', { name: /Más tiempo en las actividades/i })).toBeNull()
    // El botón para volver a abrirla sigue ahí.
    expect(screen.queryByRole('button', { name: /Plantillas/i })).toBeTruthy()
  })

  // El mismo lenguaje que los botones de necesidad educativa: se ve cuál está
  // puesta sin tener que leer el párrafo y compararlo a ojo.
  it('la elegida se ve marcada al reabrir la lista', async () => {
    await montar({ ...adaptacionesVacias(), general: BANCO[0].adaptacion })
    // El primero con ese nombre es el botón que abre la lista, que ahora se
    // llama como la plantilla puesta; los de dentro llevan `aria-pressed`.
    fireEvent.click(screen.getAllByRole('button', { name: /Más tiempo/i })[0])
    const opciones = screen
      .getAllByRole('button')
      .filter((b) => b.getAttribute('aria-pressed') !== null)
    expect(opciones).toHaveLength(BANCO.length)
    const marcadas = opciones.filter((b) => b.getAttribute('aria-pressed') === 'true')
    expect(marcadas).toHaveLength(1)
    expect(marcadas[0].textContent).toContain('Más tiempo en las actividades')
  })

  // Sin abrir la lista se sabe cuál está puesta.
  it('el botón nombra la plantilla elegida', async () => {
    await montar({ ...adaptacionesVacias(), general: BANCO[1].adaptacion })
    expect(screen.queryByRole('button', { name: /Apoyo individualizado/i })).toBeTruthy()
    expect(screen.queryByRole('button', { name: /Plantillas \(2\)/i })).toBeNull()
  })
})

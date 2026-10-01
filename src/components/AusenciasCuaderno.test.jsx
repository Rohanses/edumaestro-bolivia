// @vitest-environment happy-dom
import { afterEach, describe, expect, it } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import AusenciasCuaderno from './AusenciasCuaderno.jsx'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'
import { aISO } from '../lib/calendarioEscolar.js'

afterEach(cleanup)

const cursos = [
  { id: 'a', label: '5° A', grade: '5', parallel: 'A', students: [{ name: 'APAZA ANA' }] },
  { id: 'b', label: '6° B', grade: '6', parallel: 'B', students: [{ name: 'CRUZ EVA' }] },
]
const dias = (n) => aISO(new Date(Date.now() + n * 86400000))

const abrir = (ausencias) =>
  render(
    <AusenciasCuaderno
      abierto
      onCerrar={() => {}}
      cursos={cursos}
      cursoInicial="a"
      ausencias={ausencias}
      onAusencias={() => {}}
      onMarcas={() => {}}
      onNotas={() => {}}
      clasesDe={() => []}
    />,
  )

describe('la lista de los que tienen permiso', () => {
  it('se abre en «Todos» con los de todos los cursos, y lleva a su curso al tocarlo', () => {
    const eva = cursos[1].students[0]
    abrir({
      b: {
        [claveEstudiante(eva, cursos[1])]: { motivo: 'salud', desde: dias(-3), hasta: dias(10) },
      },
    })
    expect(screen.getByRole('button', { name: 'Todos (1)' }).getAttribute('aria-pressed')).toBe(
      'true',
    )
    expect(screen.getByText('CRUZ EVA')).toBeTruthy()
    expect(screen.getByText('Con permiso ahora')).toBeTruthy()
    fireEvent.click(screen.getByText('CRUZ EVA'))
    expect(screen.getByRole('button', { name: 'Por curso' }).getAttribute('aria-pressed')).toBe(
      'true',
    )
    expect(document.querySelector('[aria-label="Curso"]').value).toBe('b')
    expect(screen.getByRole('button', { name: 'Cerrar entregas' })).toBeTruthy()
  })

  it('sin nadie con permiso, se abre por curso para anotar', () => {
    abrir({})
    expect(screen.getByRole('button', { name: 'Por curso' }).getAttribute('aria-pressed')).toBe(
      'true',
    )
    expect(screen.getByRole('button', { name: /Registrar una ausencia/ })).toBeTruthy()
  })
})

// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, render, screen } from '../../../test/domTesting.js'
// Node 20 no trae WebSocket: el cliente de la base no debe cargarse (CLAUDE.md).
vi.mock('../../../lib/supabase.js', () => ({ supabase: {} }))
import JuegoPatio from './JuegoPatio.jsx'
import { JUEGOS_PATIO } from './juegos.jsx'

const hijo = { id: 'h1', apodo: 'Sofi', nivel: 'Primaria', grado: 4 }
const props = { juego: JUEGOS_PATIO.balanza, hijo, prDe: () => null, onSalir: () => {}, onTerminar: () => {} }

afterEach(cleanup)

describe('el juego del patio desde el reto de vacaciones (revisión del 30-12-2026)', () => {
  it('abre en el curso que se repasa y directo a la ronda, aunque la ficha ya diga 4.°', () => {
    render(<JuegoPatio {...props} inicio={{ grado: 3, aprendizaje: 'mat-3-n-f0' }} />)
    expect(screen.getByText(/Pesar en la feria · 3\.°/)).toBeTruthy()
  })
  it('sin reto, sigue mostrando la portada para elegir', () => {
    render(<JuegoPatio {...props} hijo={{ ...hijo, grado: 3 }} />)
    expect(screen.queryByText(/· 1 de 6/)).toBeNull()
  })
})

import { describe, expect, it, vi } from 'vitest'

// catalogoQueries importa supabase.js, que en Node 20 (CI) no carga sin mock.
vi.mock('./supabase.js', () => ({ supabase: {}, authReady: Promise.resolve() }))
import { ponerTema } from './catalogoQueries.js'

// Los momentos propios de un módulo de BTH se escriben una vez con «{tema}» y
// cada semana pone el suyo: si no se reemplazara, el PDC impreso diría «{tema}».
describe('ponerTema', () => {
  it('pone el tema de la semana entre comillas', () => {
    expect(ponerTema('Analizamos {tema} en un taller.', { titulo: 'Normas de seguridad' })).toBe(
      'Analizamos «Normas de seguridad» en un taller.',
    )
  })
  it('sin tema, la frase sigue leyéndose bien', () => {
    expect(ponerTema('Analizamos {tema}.', null)).toBe('Analizamos el tema de la semana.')
  })
  it('un texto sin marca queda igual', () => {
    expect(ponerTema('Salimos al taller.', { titulo: 'X' })).toBe('Salimos al taller.')
  })
})

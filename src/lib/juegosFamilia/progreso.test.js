// @vitest-environment happy-dom
import { beforeEach, describe, expect, it, vi } from 'vitest'

// La base se sustituye por un upsert que se puede hacer fallar a voluntad.
let fallar = null
const filas = []
let sinColumna = false
const upsert = vi.fn(async (fila) => {
  if (fallar) return { error: fallar }
  if (sinColumna && 'monedas' in fila)
    return { error: { code: 'PGRST204', message: "Could not find the 'monedas' column" } }
  filas.push(fila)
  return { error: null }
})
vi.mock('../supabase.js', () => ({
  authReady: Promise.resolve(),
  supabase: {
    from: () => ({
      upsert,
      select: () => ({ eq: async () => ({ data: [], error: null }) }),
    }),
  },
}))

const { cargarProgreso, guardarProgreso } = await import('./progreso.js')
const local = () => JSON.parse(localStorage.getItem('familia-juegos:h1') || '{}')
const pr = { nivel: 'P', dias: [], historial: [], repasoEn: null }

beforeEach(() => {
  localStorage.clear()
  filas.length = 0
  fallar = null
})

describe('progreso de los juegos', () => {
  it('sin señal, la ronda queda en el celular y se sube al volver a abrir', async () => {
    fallar = { message: 'TypeError: Failed to fetch' }
    await expect(guardarProgreso('h1', 'mat-3-n-f0', pr)).rejects.toThrow(
      /guardado en este celular/,
    )
    expect(local()['mat-3-n-f0'].nivel).toBe('P')

    fallar = null
    const prog = await cargarProgreso('h1')
    expect(prog['mat-3-n-f0'].nivel).toBe('P')
    expect(filas).toHaveLength(1)
    expect(local()).toEqual({})
  })

  it('si la subida falla al abrir, la copia del celular NO se borra', async () => {
    localStorage.setItem(
      'familia-juegos:h1',
      JSON.stringify({ 'mat-3-n-f0': { ...pr, actualizado: '2026-10-18T10:00:00Z' } }),
    )
    fallar = { message: 'Failed to fetch' }
    await cargarProgreso('h1')
    expect(local()['mat-3-n-f0']).toBeTruthy()
  })

  it('con señal, se guarda en la base y no deja copia', async () => {
    await guardarProgreso('h1', 'mat-3-n-f0', pr)
    expect(filas).toHaveLength(1)
    expect(local()).toEqual({})
  })

  // Va al final: una vez que nota que falta la columna, deja de mandarla.
  it('antes de la migración de monedas, guarda igual y las monedas quedan en el celular', async () => {
    await guardarProgreso('h1', 'mat-3-n-f0', { ...pr, monedas: 9 })
    expect(filas.at(-1).monedas).toBe(9)
    sinColumna = true
    await guardarProgreso('h1', 'mat-3-n-f0', { ...pr, monedas: 12 })
    expect(filas.at(-1)).not.toHaveProperty('monedas')
    expect(filas.at(-1).nivel).toBe('P')
    expect(JSON.parse(localStorage.getItem('familia-monedas:h1'))['mat-3-n-f0']).toBe(12)
  })
})

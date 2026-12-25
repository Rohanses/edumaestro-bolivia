import { describe, expect, it } from 'vitest'
import { cargarGrado, gradoListo } from './porGrado.js'
import { JUEGOS_CIENCIA } from './ciencias.js'
import { MINI_RETOS } from './miniRetos.js'
import { TODOS_CIENCIA, TODOS_RETOS } from './porGrado/todos.js'

// Un niño de 3.° de Primaria no baja lo de los otros grados (25-12-2026).
describe('cada grado de Primaria baja sólo lo suyo', () => {
  it('3.°: sus juegos de ciencias y los mini retos de 2.° a 4.°', async () => {
    expect(gradoListo(3)).toBe(false)
    expect(JUEGOS_CIENCIA).toHaveLength(0)
    await cargarGrado(3)
    expect(gradoListo(3)).toBe(true)
    expect(new Set(JUEGOS_CIENCIA.map((j) => j.grado))).toEqual(new Set([3]))
    expect(JUEGOS_CIENCIA).toHaveLength(TODOS_CIENCIA.filter((j) => j.grado === 3).length)
    const grados = new Set(Object.keys(MINI_RETOS).map((id) => Number(id.split('-')[1])))
    expect(grados).toEqual(new Set([2, 3, 4]))
  })

  it('cargar dos veces no duplica, y 1.° no pide un «grado 0»', async () => {
    const antes = JUEGOS_CIENCIA.length
    await cargarGrado(3)
    expect(JUEGOS_CIENCIA).toHaveLength(antes)
    await cargarGrado(1)
    expect(gradoListo(1)).toBe(true)
  })

  it('entre los seis archivos están todos los juegos y retos, sin repetir', () => {
    const ids = TODOS_CIENCIA.map((j) => j.id)
    expect(new Set(ids).size).toBe(ids.length)
    for (const j of TODOS_CIENCIA) expect(j.id.endsWith(`-${j.grado}`), j.id).toBe(true)
    expect(Object.keys(TODOS_RETOS).length).toBeGreaterThan(70)
  })
})

import { describe, expect, it } from 'vitest'
import { productosParaHijos } from './familiaProductos.js'

const ids = (grupos) => grupos.flatMap((g) => g.productos.map((p) => p.id))

describe('Todo para tu familia', () => {
  it('cada papá ve sólo lo que sirve para el nivel de sus hijos', () => {
    expect(ids(productosParaHijos([{ id: 1, nivel: 'Primaria' }]))).toEqual([
      'camino',
      'patio',
      'rincon',
      'aldea',
      'casa',
      'guia',
    ])
    expect(ids(productosParaHijos([{ id: 2, nivel: 'Secundaria' }]))).toEqual([
      'detective',
      'aldea',
      'casa',
    ])
    // Inicial no tiene juegos (dueño, 19-10-2026): sólo lo de casa.
    const inicial = productosParaHijos([{ id: 3, nivel: 'Inicial' }])
    expect(inicial.map((g) => g.id)).toEqual(['casa'])
  })

  it('lo de casa es siempre gratis; los juegos dicen si están incluidos', () => {
    const conPase = productosParaHijos([{ id: 1, nivel: 'Primaria' }], () => 'pase')
    const todos = conPase.flatMap((g) => g.productos)
    expect(todos.find((p) => p.id === 'casa').etiqueta.texto).toBe('Gratis')
    expect(todos.find((p) => p.id === 'patio').etiqueta.texto).toBe('Incluido')

    const sinPase = productosParaHijos([{ id: 1, nivel: 'Primaria' }], () => 'cerrado')
    expect(sinPase[0].productos[0].etiqueta.texto).toBe('Con pase')
  })

  it('con dos hijos manda el que no tiene pase', () => {
    const hijos = [
      { id: 1, nivel: 'Primaria' },
      { id: 2, nivel: 'Primaria' },
    ]
    const g = productosParaHijos(hijos, (h) => (h.id === 1 ? 'pase' : 'cerrado'))
    expect(g[0].productos[0].etiqueta.texto).toBe('Con pase')
    expect(g[0].productos[0].hijos).toHaveLength(2)
  })

  it('«Juegos para imprimir» sólo aparece si hay packs para su curso', () => {
    const tiene = (h) => ids(productosParaHijos([{ id: 1, ...h }])).includes('imprimir')
    expect(tiene({ nivel: 'Primaria', grado: 3 })).toBe(true)
    expect(tiene({ nivel: 'Inicial', grado: 2 })).toBe(true)
    // Inicial 1.ª sección: ningún pack es para ese curso.
    expect(tiene({ nivel: 'Inicial', grado: 1 })).toBe(false)
    expect(tiene({ nivel: 'Secundaria', grado: 1 })).toBe(false)
  })
})

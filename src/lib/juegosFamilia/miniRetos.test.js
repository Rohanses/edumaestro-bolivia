import { describe, expect, it } from 'vitest'
import { MINI_RETOS, retoAlAzar } from './miniRetos.js'
import { registrarTodo } from './porGrado/todos.js'
import { ACTIVIDADES as P1 } from '../familiaAprendizajes/primaria-1.js'
import { ACTIVIDADES as P2 } from '../familiaAprendizajes/primaria-2.js'
import { ACTIVIDADES as P3 } from '../familiaAprendizajes/primaria-3.js'
import { ACTIVIDADES as P4 } from '../familiaAprendizajes/primaria-4.js'
import { ACTIVIDADES as P5 } from '../familiaAprendizajes/primaria-5.js'
import { ACTIVIDADES as P6 } from '../familiaAprendizajes/primaria-6.js'

registrarTodo()

const PRIMARIA = [P1, P2, P3, P4, P5, P6].flatMap((g) => Object.keys(g))

describe('mini retos de Primaria', () => {
  it('cada aprendizaje fundamental de Primaria tiene 5, y ninguno sobra', () => {
    expect(PRIMARIA).toHaveLength(72)
    expect(Object.keys(MINI_RETOS).sort()).toEqual([...PRIMARIA].sort())
    for (const id of PRIMARIA) expect(MINI_RETOS[id], id).toHaveLength(5)
  })

  it('se leen en voz alta en 2 minutos: textos cortos y completos', () => {
    for (const [id, lista] of Object.entries(MINI_RETOS)) {
      for (const r of lista) {
        expect(r.titulo, id).toBeTruthy()
        expect(r.texto.length, `${id}: ${r.titulo}`).toBeLessThanOrEqual(200)
        if (r.ayuda) expect(r.ayuda.length, `${id}: ${r.titulo}`).toBeLessThanOrEqual(120)
      }
    }
  })

  it('al pedir «otro» no repite el que se acaba de ver', () => {
    const id = 'mat-2-n-f1'
    for (let i = 0; i < 5; i++) {
      const visto = MINI_RETOS[id][i]
      const azar = () => i / 5
      expect(retoAlAzar(id, visto, azar)).not.toBe(visto)
    }
  })

  it('Inicial no tiene mini retos todavía', () => {
    expect(retoAlAzar('ini-1-x')).toBeNull()
  })
})

describe('mini retos por grado (porGrado.js)', () => {
  it('cada archivo trae sólo los aprendizajes de su grado', async () => {
    for (const g of [1, 2, 3, 4, 5, 6]) {
      const { RETOS } = await import(`./porGrado/retos${g}.js`)
      const ids = Object.keys(RETOS)
      expect(ids.length, `${g}.°`).toBeGreaterThan(0)
      for (const id of ids) expect(Number(id.split('-')[1]), id).toBe(g)
    }
  })
})

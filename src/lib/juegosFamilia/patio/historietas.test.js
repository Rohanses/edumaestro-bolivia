import { describe, expect, it } from 'vitest'
import { HISTORIETAS } from './historietasDatos.js'
import {
  APRENDIZAJE_HISTORIETAS,
  armarHistorieta,
  historietasDe,
  inicialHistorieta,
  revisarHistorieta,
} from './historietas.js'

describe('Historietas de mi tierra', () => {
  it('son 12 historias de Bolivia, cada una con su fuente', () => {
    expect(HISTORIETAS).toHaveLength(12)
    for (const h of HISTORIETAS) expect(h.fuente.length).toBeGreaterThan(20)
  })

  it('cada historia tiene preguntas con su respuesta entre las opciones', () => {
    for (const h of HISTORIETAS) {
      expect(h.P.length).toBeGreaterThanOrEqual(4)
      for (const p of h.P) expect(p.o[p.ok]).toBeTruthy()
    }
  })

  it('el narrador nunca va sobre el dibujo: es un texto aparte, no un globo', () => {
    for (const h of HISTORIETAS)
      for (const v of h.V)
        for (const e of v.el) {
          if (e.t === 'n') expect(e.p).toBeUndefined()
          else expect(e.p).toHaveLength(2)
        }
  })

  it('cuenta para la comprensión lectora de cada grado de Primaria', () => {
    for (let g = 1; g <= 6; g++) expect(APRENDIZAJE_HISTORIETAS[g]).toBe(`cyl-${g}-cl-f0`)
  })

  it('cada curso de Primaria tiene historias asignadas', () => {
    for (let g = 1; g <= 6; g++)
      expect(HISTORIETAS.filter((h) => h.grados.includes(g)).length).toBeGreaterThanOrEqual(2)
    expect(historietasDe(3).some((h) => h.id === 'zorro')).toBe(true)
  })

  it('primero se lee hasta el final; recién después cuenta la lectura', () => {
    const [leer, p1] = armarHistorieta(3, 'P', 'zorro')
    const v = inicialHistorieta(leer)
    expect(revisarHistorieta(leer, v).espera).toBe(true)
    const fin = { ...v, visto: leer.h.V.length - 1 }
    expect(revisarHistorieta(leer, fin)).toMatchObject({ ok: true, res: 'solo' })
    expect(revisarHistorieta(leer, { ...fin, ayuda: true }).res).toBe('ayuda')
    expect(revisarHistorieta(p1, p1.ok).ok).toBe(true)
    expect(p1.opciones).toContain(p1.ok)
  })
})

import { describe, expect, it } from 'vitest'
import { FAMILIAS, guiaPorId } from './index.js'
import { EN_CANCHA, enCanchaDe, momentoDelTramo, preguntasDeCierre } from './enCancha.js'
import { MOLDES } from './moldes.js'

describe('la guía en la cancha', () => {
  it('todas las familias de guías tienen material, claves, errores, variantes y seguridad', () => {
    for (const f of FAMILIAS) {
      const guia = Object.values(f.guias).flat()[0]
      const c = enCanchaDe({ ...guia, familia: f.nombre }, 30)
      expect(c, f.nombre).not.toBeNull()
      expect(c.material.length, f.nombre).toBeGreaterThan(0)
      expect(c.claves.length, f.nombre).toBeGreaterThan(0)
      expect(c.facil && c.dificil, f.nombre).toBeTruthy()
      expect(c.seguridad.length, f.nombre).toBeGreaterThan(2)
    }
  })

  it('el material se cuenta por el tamaño del curso', () => {
    const guia = guiaPorId('vo5-rotacion')
    expect(enCanchaDe(guia, 32).material[0]).toMatch(/^16 balones/)
    expect(enCanchaDe(guia, 20).material[0]).toMatch(/^10 balones/)
  })

  it('el texto entra en el PDF: sin flechas ni emojis fuera de WinAnsi', () => {
    const todo = JSON.stringify(
      Object.values(EN_CANCHA).map((f) => ({ ...f, material: f.material(30) })),
    )
    expect(todo).not.toMatch(/[→←⇒✓✗]|\p{Extended_Pictographic}/u)
  })

  it('cada tramo de la clase dice su momento del PDC', () => {
    const momentos = MOLDES.deportes.map(momentoDelTramo)
    expect(momentos).toContain('Práctica')
    expect(momentos).toContain('Teoría')
    expect(momentos).toContain('Producción')
    expect(momentos).toContain('Valoración')
  })

  it('las preguntas de cierre nombran la clase y lo que se evalúa del Ser', () => {
    const p = preguntasDeCierre(guiaPorId('vo5-rotacion'))
    expect(p).toHaveLength(3)
    expect(p[0]).toContain('Posiciones y rotación')
    expect(p[2]).toContain('ayuda al compañero')
  })
})

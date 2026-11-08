import { describe, expect, it } from 'vitest'
import {
  MAX_CRITERIOS,
  PLANTILLAS_RUBRICA,
  crearTrabajoConRubrica,
  criterioVacio,
  puntosDeNivel,
  rubricaDesde,
  rubricaLista,
  totalRubrica,
} from './rubricas.js'
import { crearRubricaPdf } from './rubricasPdf.js'

describe('rúbricas del Hacer', () => {
  it('cada plantilla tiene criterios con descriptor en los tres niveles', () => {
    for (const p of PLANTILLAS_RUBRICA) {
      expect(p.criterios.length).toBeGreaterThan(0)
      expect(p.criterios.length).toBeLessThanOrEqual(MAX_CRITERIOS)
      for (const c of p.criterios)
        expect(Object.values(c.niveles).every((d) => d.length > 5)).toBe(true)
      expect(rubricaLista(rubricaDesde(p.id))).toBe(true)
    }
  })

  it('los niveles dan los puntos: Logrado todo, En proceso 60 %, Inicio 30 %', () => {
    expect([puntosDeNivel(4, 'L'), puntosDeNivel(4, 'EP'), puntosDeNivel(4, 'I')]).toEqual([
      4, 2, 1,
    ])
    expect(totalRubrica(rubricaDesde('maqueta'))).toBe(10)
    // En un criterio de 2, Inicio no empata con En proceso.
    expect([puntosDeNivel(2, 'L'), puntosDeNivel(2, 'EP'), puntosDeNivel(2, 'I')]).toEqual([
      2, 1, 0,
    ])
  })

  it('editar la rúbrica no cambia la plantilla', () => {
    const r = rubricaDesde('maqueta')
    r.criterios[0].niveles.L = 'otro'
    expect(PLANTILLAS_RUBRICA[0].criterios[0].niveles.L).not.toBe('otro')
  })

  it('un criterio sin nombre no deja usarla', () => {
    const r = rubricaDesde('afiche')
    expect(rubricaLista({ ...r, criterios: [...r.criterios, criterioVacio()] })).toBe(false)
  })

  it('crea el trabajo de Hacer con puntaje sobre el total, en cada curso', () => {
    const r = rubricaDesde('exposicion')
    const res = crearTrabajoConRubrica(
      { a: [] },
      [
        { cursoId: 'a', fecha: '2026-11-12' },
        { cursoId: 'b', fecha: '2026-11-13' },
      ],
      r,
    )
    expect(res.creados).toHaveLength(2)
    expect(res.trabajos.b[0]).toMatchObject({
      dimension: 'hacer',
      medicion: 'puntaje',
      sobre: 10,
      fecha: '2026-11-13',
      titulo: 'Exposición',
    })
    expect(res.trabajos.a[0].rubrica.criterios).toHaveLength(4)
    expect(crearTrabajoConRubrica({}, [], r)).toBe(null)
  })

  it('el PDF trae la rúbrica y una planilla por curso', async () => {
    const doc = await crearRubricaPdf({
      rubrica: rubricaDesde('experimento'),
      cursos: [
        { label: '5.° A', students: [{ name: 'Apaza Ana' }] },
        { label: '5.° B', students: [{ name: 'Choque Luis' }] },
      ],
    })
    expect(doc.getNumberOfPages()).toBe(3)
  })
})

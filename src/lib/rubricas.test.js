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

describe('calificar con la rúbrica en la app', async () => {
  const { marcarRubrica, estadoRubrica, trabajosConRubrica } = await import('./rubricas.js')
  const r = rubricaDesde('maqueta') // 3 + 3 + 2 + 2 = 10
  const { trabajos, creados } = crearTrabajoConRubrica(
    {},
    [{ cursoId: 'a', fecha: '2026-11-12' }],
    r,
  )
  const id = creados[0].id
  const nota = (n) => n.a?.['2026-11-12']?.['R:1']?.[`trabajo:${id}`]

  it('con todos los criterios marcados la nota es la suma; antes no hay nota', () => {
    let s = { trabajos, notas: {} }
    s = marcarRubrica(s, 'a', id, 'R:1', 0, 'L')
    s = marcarRubrica(s, 'a', id, 'R:1', 1, 'EP')
    s = marcarRubrica(s, 'a', id, 'R:1', 2, 'L')
    expect(nota(s.notas)).toBeUndefined()
    s = marcarRubrica(s, 'a', id, 'R:1', 3, 'I')
    // 3 + 2 (60 % de 3) + 2 + 0 (Inicio de 2)
    expect(nota(s.notas)).toBe(7)
    expect(estadoRubrica(s.trabajos.a[0], 'R:1')).toMatchObject({
      marcados: 4,
      total: 7,
      completa: true,
    })
    // Tocar el mismo nivel lo quita, y la nota se va.
    s = marcarRubrica(s, 'a', id, 'R:1', 3, 'I')
    expect(nota(s.notas)).toBeUndefined()
    expect(estadoRubrica(s.trabajos.a[0], 'R:1').marcados).toBe(3)
  })

  it('lista los trabajos con rúbrica de los cursos', () => {
    expect(trabajosConRubrica(trabajos, [{ id: 'a', label: '5.° A' }])).toHaveLength(1)
  })
})

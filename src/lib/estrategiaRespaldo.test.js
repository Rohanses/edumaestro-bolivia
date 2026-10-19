import { describe, expect, it } from 'vitest'
import {
  aNube,
  experienciaDe,
  fraseDelCambio,
  fusionar,
  metaDelCurso,
  ponerExperiencia,
} from './estrategiaRespaldo.js'

const refuerzo = {
  c1: {
    t3: {
      'R:111': { 'd:mat-3-a': 'N', 'c:mat-3-a': 'P' },
      'R:222': { 'd:mat-3-a': 'L' },
      'R:999': { 'd:mat-3-a': 'N' },
    },
  },
}
const hashDe = new Map([
  ['R:111', 'aaaa'],
  ['R:222', 'bbbb'],
])
const claveDe = new Map([...hashDe].map(([c, h]) => [h, c]))

describe('la Estrategia en la cuenta', () => {
  it('sube sin nombres ni RUDE: sólo el resumen de cada estudiante', () => {
    const datos = aNube(refuerzo, 'c1', hashDe)
    expect(datos.periodos.t3).toEqual({
      aaaa: { 'd:mat-3-a': 'N', 'c:mat-3-a': 'P' },
      bbbb: { 'd:mat-3-a': 'L' },
    })
    expect(JSON.stringify(datos)).not.toMatch(/R:/)
  })

  it('no sube un curso sin marcas ni experiencia', () => {
    expect(aNube(refuerzo, 'otro', hashDe)).toBeNull()
  })

  it('en otro equipo, cada marca vuelve a su estudiante', () => {
    const datos = aNube(refuerzo, 'c1', hashDe)
    const r = fusionar({}, 'c1', datos, claveDe)
    expect(r.c1.t3['R:111']).toEqual({ 'd:mat-3-a': 'N', 'c:mat-3-a': 'P' })
    expect(r.c1.t3['R:222']).toEqual({ 'd:mat-3-a': 'L' })
  })

  it('lo del equipo gana: la nube sólo llena lo que falta', () => {
    const datos = { periodos: { t3: { aaaa: { 'd:mat-3-a': 'N', 'c:mat-3-a': 'P' } } } }
    const local = { c1: { t3: { 'R:111': { 'd:mat-3-a': 'P' } } } }
    const r = fusionar(local, 'c1', datos, claveDe)
    expect(r.c1.t3['R:111']).toEqual({ 'd:mat-3-a': 'P', 'c:mat-3-a': 'P' })
  })

  it('sin nada nuevo devuelve el mismo objeto (no repinta el Cuaderno)', () => {
    const datos = aNube(refuerzo, 'c1', hashDe)
    const r = fusionar(refuerzo, 'c1', datos, claveDe)
    expect(r).toBe(refuerzo)
  })

  it('la experiencia viaja con las marcas y no se confunde con un curso', () => {
    let r = ponerExperiencia(refuerzo, {
      cursoId: 'c1',
      periodoId: 't3',
      id: 'funciono',
      texto: 'Las estaciones',
    })
    expect(experienciaDe(r, 'c1', 't3')).toEqual({ funciono: 'Las estaciones' })
    const datos = aNube(r, 'c1', hashDe)
    expect(datos.experiencia).toEqual({ t3: { funciono: 'Las estaciones' } })
    const otro = fusionar({}, 'c1', datos, claveDe)
    expect(experienciaDe(otro, 'c1', 't3').funciono).toBe('Las estaciones')
    r = ponerExperiencia(r, { cursoId: 'c1', periodoId: 't3', id: 'funciono', texto: '  ' })
    expect(experienciaDe(r, 'c1', 't3')).toEqual({})
  })

  it('la meta del curso no lleva estudiantes', () => {
    const m = metaDelCurso(
      { level: 'Primaria', grade: '3', parallel: 'A', students: [{ name: 'Ana', rude: '1' }] },
      'Matemática',
    )
    expect(m).toEqual({
      nivel: 'Primaria',
      grado: '3',
      paralelo: 'A',
      area: 'Matemática',
      estudiantes: 1,
    })
  })
})

describe('frase del informe', () => {
  const n = ['N', 'P', 'L']
  it('dice el cambio con cantidades de estudiantes', () => {
    expect(fraseDelCambio({ N: 12, P: 10, L: 6 }, { N: 4, P: 11, L: 13 }, n)).toBe(
      'De 12 que no lo lograban, quedan 4. Lo logran 13 (antes 6).',
    )
  })
  it('sin cierre no inventa nada', () => {
    expect(fraseDelCambio({ N: 3, P: 1, L: 0 }, { N: 0, P: 0, L: 0 }, n)).toBe(
      'Todavía sin marcas de cierre.',
    )
  })
})

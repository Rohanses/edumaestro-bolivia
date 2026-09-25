import { describe, it, expect } from 'vitest'
import {
  descripcionRespaldo,
  desempaquetarCuaderno,
  empaquetarCuaderno,
  resumenDelCuaderno,
} from './cuadernoPaquete.js'

const estado = {
  data: {
    institution: { name: 'JUAN HERSCHEL A' },
    groups: [
      { id: 'a', students: [{ name: 'UNO' }, { name: 'DOS' }] },
      { id: 'b', students: [{ name: 'TRES' }] },
    ],
  },
  config: { area: 'Educación Física y Deportes', gestion: '2026', institucion: 'JUAN HERSCHEL A' },
  selectedGroupIds: ['a'],
  groupDays: { a: [4] },
  marcas: { a: { '2026-09-03': { 'R:1': 'A' } } },
  usarPDC: true,
  eleccionesPDC: { 'a|trimestre-3|2': 'pdc-9' },
}

describe('lo que se guarda en la cuenta', () => {
  it('viaja la lista, el horario, las asistencias y las elecciones', () => {
    const p = empaquetarCuaderno(estado)
    expect(p.data.groups).toHaveLength(2)
    expect(p.marcas.a['2026-09-03']['R:1']).toBe('A')
    expect(p.eleccionesPDC['a|trimestre-3|2']).toBe('pdc-9')
    expect(p.groupDays.a).toEqual([4])
  })

  it('no viaja nada del cobro ni del saldo', () => {
    const p = empaquetarCuaderno({
      ...estado,
      cuadernoPagado: true,
      creditos: 99,
      profile: { id: 'x' },
    })
    expect(p.cuadernoPagado).toBeUndefined()
    expect(p.creditos).toBeUndefined()
    expect(p.profile).toBeUndefined()
  })

  it('sin lista no se guarda nada: un respaldo vacío sólo estorba', () => {
    expect(empaquetarCuaderno({ config: { area: 'X' } })).toBeNull()
    expect(empaquetarCuaderno({ data: { groups: [] } })).toBeNull()
  })

  it('el resumen cuenta los cursos marcados, para decir qué hay guardado', () => {
    expect(resumenDelCuaderno(estado)).toMatchObject({
      cursos: 1,
      estudiantes: 2,
      area: 'Educación Física y Deportes',
    })
    expect(resumenDelCuaderno({ ...estado, selectedGroupIds: [] })).toMatchObject({
      cursos: 2,
      estudiantes: 3,
    })
  })

  it('vuelve tal como se fue, y un paquete que no se entiende no pisa lo local', () => {
    expect(desempaquetarCuaderno(empaquetarCuaderno(estado))).toMatchObject({
      selectedGroupIds: ['a'],
      marcas: estado.marcas,
    })
    expect(desempaquetarCuaderno({ version: 99, data: { groups: [{ id: 'a' }] } })).toBeNull()
    expect(desempaquetarCuaderno({ version: 1 })).toBeNull()
    expect(desempaquetarCuaderno(null)).toBeNull()
  })

  it('describe el respaldo para que el maestro sepa qué va a traer', () => {
    const texto = descripcionRespaldo(
      { cursos: 7, estudiantes: 229, area: 'Ed. Física' },
      '2026-09-22T18:30:00Z',
    )
    expect(texto).toContain('7 cursos')
    expect(texto).toContain('229 estudiantes')
    expect(texto).toMatch(/guardado el/)
  })
})

describe('las notas, los cierres y las metas viajan y vuelven', () => {
  it('lo evaluado vuelve entero de la cuenta', () => {
    const estado = {
      data: { groups: [{ id: 'g1', students: [] }] },
      notas: { g1: { '2026-10-05': { e1: { 'x:hacer1': '7' } } } },
      cierres: { g1: { 'trimestre-3-1': '2026-10-30' } },
      metas: { g1: { 'x:hacer1': 6 } },
    }
    const vuelta = desempaquetarCuaderno(empaquetarCuaderno(estado))
    expect(vuelta.notas).toEqual(estado.notas)
    expect(vuelta.cierres).toEqual(estado.cierres)
    expect(vuelta.metas).toEqual(estado.metas)
  })
})

describe('las otras unidades educativas viajan con el cuaderno', () => {
  const otras = { activa: 'u2', otras: { u1: { nombre: 'U.E. Bolívar', estado: { data: { groups: [{ id: 'g' }] } } } } }

  it('una unidad recién creada, todavía sin lista, no deja atrás a las demás', () => {
    const paquete = empaquetarCuaderno({ config: { institucion: 'U.E. Junín' }, unidades: otras })
    expect(paquete).not.toBeNull()
    expect(desempaquetarCuaderno(paquete).unidades).toEqual(otras)
  })

  it('sin lista en ninguna unidad no hay nada que subir', () => {
    expect(empaquetarCuaderno({ config: {}, unidades: { activa: 'u1', otras: {} } })).toBeNull()
  })
})

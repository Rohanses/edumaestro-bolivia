import { describe, expect, it } from 'vitest'
import { diasQueFaltan, fusionarPaquetes, juntarPorDia } from './cuadernoFusion.js'

const B = 'lista-primaria-5-b-manana'
const A = 'lista-primaria-6-a-manana'

describe('juntarPorDia', () => {
  it('un equipo viejo no borra el día que otro registró (5.° B, 20-11-2026)', () => {
    const viejo = { [B]: { '2026-11-13': { x: 'A' } } }
    const nube = { [B]: { '2026-11-13': { x: 'A' }, '2026-11-20': { x: 'A', y: 'F' } } }
    expect(juntarPorDia(viejo, nube)[B]['2026-11-20']).toEqual({ x: 'A', y: 'F' })
  })

  it('el día que este equipo tiene manda: lo corregido aquí no revive', () => {
    const aqui = { [B]: { '2026-11-20': { x: 'F' } } }
    const nube = { [B]: { '2026-11-20': { x: 'A', y: 'A' } } }
    expect(juntarPorDia(aqui, nube)[B]['2026-11-20']).toEqual({ x: 'F' })
  })

  it('no inventa días vacíos ni toca nada si no falta nada', () => {
    const aqui = { [A]: { '2026-11-20': { x: 'A' } } }
    expect(juntarPorDia(aqui, { [A]: { '2026-11-21': {} } })).toBe(aqui)
    expect(diasQueFaltan(aqui, { [B]: { '2026-11-20': { y: 'A' } } })).toBe(1)
  })
})

describe('fusionarPaquetes', () => {
  it('junta asistencias y notas, y cuenta los días traídos', () => {
    const aqui = { marcas: { [A]: { '2026-11-20': { x: 'A' } } }, notas: {} }
    const nube = {
      marcas: { [B]: { '2026-11-20': { y: 'A' } } },
      notas: { [B]: { '2026-11-20': { y: { p1: 3 } } } },
    }
    const { paquete, traidos } = fusionarPaquetes(aqui, nube)
    expect(traidos).toBe(2)
    expect(Object.keys(paquete.marcas)).toEqual([A, B])
    expect(paquete.notas[B]['2026-11-20'].y.p1).toBe(3)
  })

  it('con otra unidad activa en la cuenta, no mezcla las listas de dos escuelas', () => {
    const aqui = { marcas: {}, unidades: { activa: 'u1', otras: { u2: { nombre: 'Tarde', estado: { marcas: {} } } } } }
    const nube = {
      marcas: { [B]: { '2026-11-20': { y: 'A' } } },
      unidades: { activa: 'u2', otras: { u1: { nombre: 'Mañana', estado: { marcas: { [A]: { '2026-11-19': { x: 'A' } } } } } } },
    }
    const { paquete, traidos } = fusionarPaquetes(aqui, nube)
    // Lo activo de la cuenta (u2) va a la u2 de aquí; la u1 de la cuenta, a lo activo de aquí.
    expect(paquete.unidades.otras.u2.estado.marcas[B]['2026-11-20']).toEqual({ y: 'A' })
    expect(paquete.marcas[A]['2026-11-19']).toEqual({ x: 'A' })
    expect(paquete.marcas[B]).toBeUndefined()
    expect(traidos).toBe(2)
  })

  it('sin nada en la cuenta deja el paquete igual', () => {
    const aqui = { marcas: { [A]: {} } }
    expect(fusionarPaquetes(aqui, null)).toEqual({ paquete: aqui, traidos: 0 })
  })
})

describe('gestiones distintas', () => {
  it('el cuaderno de 2027 no recibe los días de 2026 de otro equipo', () => {
    const aqui = { config: { gestion: '2027' }, marcas: {} }
    const nube = { config: { gestion: '2026' }, marcas: { c4a: { '2026-10-01': { x: 'F' } } } }
    const r = fusionarPaquetes(aqui, nube)
    expect(r.traidos).toBe(0)
    expect(r.paquete.marcas).toEqual({})
  })
  it('con la misma gestión se juntan como siempre', () => {
    const aqui = { config: { gestion: '2027' }, marcas: {} }
    const nube = { config: { gestion: '2027' }, marcas: { c4a: { '2027-02-03': { x: 'F' } } } }
    expect(fusionarPaquetes(aqui, nube).traidos).toBe(1)
  })
})

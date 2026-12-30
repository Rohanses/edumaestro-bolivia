import { describe, expect, it } from 'vitest'
import { ocultarCi, ocultarCisDelPaquete, recuperarCis } from './ciRespaldo.js'

const est = (name, ci, rude = '') => ({ name, ci, rude, groupId: 'lista-4a' })
const paquete = (alumnos, otras = alumnos) => ({
  version: 1,
  resumen: { cursos: 1, estudiantes: alumnos.length },
  data: { groups: [{ id: 'lista-4a', students: alumnos }] },
  notas: { x: 1 },
  unidades: { activa: 'u1', otras: { u2: { nombre: 'Otra', estado: { data: { groups: [{ id: 'lista-4a', students: otras }] } } } } },
})

describe('ocultarCi', () => {
  it('deja sólo los últimos 4 dígitos', () => {
    expect(ocultarCi('7654321 LP')).toBe('***4321')
    expect(ocultarCi('12345678-1A')).toBe('***6781')
  })
  it('no toca lo vacío ni lo ya recortado', () => {
    expect(ocultarCi('')).toBe('')
    expect(ocultarCi(undefined)).toBe(undefined)
    expect(ocultarCi('***4321')).toBe('***4321')
  })
})

describe('ocultarCisDelPaquete', () => {
  it('ningún carnet completo sube a la cuenta, tampoco en las otras unidades', () => {
    const sube = ocultarCisDelPaquete(paquete([est('ANA', '7654321', 'R1')]))
    const texto = JSON.stringify(sube)
    expect(texto).not.toContain('7654321')
    expect(sube.data.groups[0].students[0].ci).toBe('***4321')
    expect(sube.unidades.otras.u2.estado.data.groups[0].students[0].ci).toBe('***4321')
  })
  it('lo demás del paquete viaja igual y el original no se toca', () => {
    const p = paquete([est('ANA', '7654321', 'R1')])
    const sube = ocultarCisDelPaquete(p)
    expect(sube.notas).toEqual(p.notas)
    expect(sube.data.groups[0].students[0].rude).toBe('R1')
    expect(p.data.groups[0].students[0].ci).toBe('7654321')
  })
})

describe('recuperarCis', () => {
  it('el equipo que ya tenía la lista conserva el carnet completo', () => {
    const local = paquete([est('ANA', '7654321', 'R1'), est('LUIS', '9998887')])
    const baja = ocultarCisDelPaquete(local)
    const vuelto = recuperarCis(baja, local)
    expect(vuelto.data.groups[0].students.map((s) => s.ci)).toEqual(['7654321', '9998887'])
    expect(vuelto.unidades.otras.u2.estado.data.groups[0].students[0].ci).toBe('7654321')
  })
  it('si los últimos 4 no coinciden, no se pone un carnet ajeno', () => {
    const local = paquete([est('ANA', '7654321', 'R1')])
    const baja = ocultarCisDelPaquete(paquete([est('ANA', '1110000', 'R1')]))
    expect(recuperarCis(baja, local).data.groups[0].students[0].ci).toBe('***0000')
  })
  it('en un equipo nuevo queda recortado', () => {
    const baja = ocultarCisDelPaquete(paquete([est('ANA', '7654321')]))
    expect(recuperarCis(baja, null).data.groups[0].students[0].ci).toBe('***4321')
  })
})

import { describe, expect, it } from 'vitest'
import { notasDelAnio } from './notasDelAnio.js'

const periodos = [
  { id: 't1', label: '1.er trimestre' },
  { id: 't2', label: '2.º trimestre' },
  { id: 't3', label: '3.er trimestre' },
]
const notas = {
  t1: { ana: 70, luis: 40, rosa: 80 },
  t2: { ana: 75, luis: 52, rosa: null },
  t3: { ana: 81, luis: 50, rosa: 90 },
}
const calcular = (_curso, p) => ({
  filas: ['ana', 'luis', 'rosa'].map((clave, i) => ({ numero: i + 1, nombre: clave, clave, nota: notas[p.id][clave] })),
})

describe('promedio anual', () => {
  const r = notasDelAnio({ curso: {}, periodos, calcular })
  const de = (c) => r.filas.find((f) => f.clave === c)

  it('es el de los tres trimestres, redondeado como el centralizador', () => {
    expect(de('ana').promedio).toBe(75) // (70 + 75 + 81) / 3 = 75,33
    expect(de('ana').situacion).toBe('promovido')
  })

  it('menos de 51 retiene el año (Art. 58.a)', () => {
    expect(de('luis').promedio).toBe(47)
    expect(de('luis').situacion).toBe('retenido')
    expect(r.resumen.retenidos).toBe(1)
  })

  it('con un trimestre sin nota no hay promedio anual: dice cuál falta', () => {
    expect(de('rosa').promedio).toBeNull()
    expect(de('rosa').faltan).toEqual(['2.º trimestre'])
    expect(r.resumen.conPromedio).toBe(2)
  })

  it('con menos de tres trimestres nunca es anual', () => {
    const dos = notasDelAnio({ curso: {}, periodos: periodos.slice(1), calcular })
    expect(dos.filas.every((f) => f.promedio === null)).toBe(true)
  })

  it('avisa el trimestre que le falta a todo el curso', () => {
    const sinT1 = notasDelAnio({
      curso: {},
      periodos,
      calcular: (c, p) => (p.id === 't1' ? { filas: calcular(c, p).filas.map((f) => ({ ...f, nota: null })) } : calcular(c, p)),
    })
    expect(sinT1.resumen.faltaATodos).toEqual(['1.er trimestre'])
  })
})

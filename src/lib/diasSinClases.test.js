import { describe, expect, it } from 'vitest'
import {
  conDiasSinClases,
  cursosConListaEseDia,
  marcaDelDia,
  notasSinClases,
  ponerDiaSinClases,
  quitarDiaSinClases,
  sinListaEseDia,
  textoSinClases,
} from './diasSinClases.js'

describe('días sin clases', () => {
  it('sin motivo no se guarda: el motivo es lo que pide la dirección', () => {
    expect(ponerDiaSinClases({}, '2026-10-23', {})).toEqual({})
    expect(ponerDiaSinClases({}, '23/10/2026', { motivo: 'reunion' })).toEqual({})
    const dias = ponerDiaSinClases({}, '2026-10-23', {
      motivo: 'reunion',
      detalle: '  Convocada por la Distrital ',
    })
    expect(dias['2026-10-23']).toEqual({
      motivo: 'reunion',
      detalle: 'Convocada por la Distrital',
      retomar: false,
    })
  })

  it('el motivo se lee entero en el registro', () => {
    expect(textoSinClases({ motivo: 'reunion', detalle: 'Convocada por la Distrital' })).toBe(
      'Reunión extraordinaria · Convocada por la Distrital',
    )
    expect(textoSinClases({ motivo: 'paro' })).toBe('Paro o movilización')
    // «Otro motivo» con detalle: el detalle ES el motivo.
    expect(textoSinClases({ motivo: 'otro', detalle: 'Corte de agua' })).toBe('Corte de agua')
  })

  it('«Sí hubo clases» lo quita sin tocar los otros días', () => {
    let dias = ponerDiaSinClases({}, '2026-10-23', { motivo: 'paro' })
    dias = ponerDiaSinClases(dias, '2026-10-28', { motivo: 'reunion' })
    expect(Object.keys(quitarDiaSinClases(dias, '2026-10-23'))).toEqual(['2026-10-28'])
  })

  it('SC no es falta: la lista que ya estaba se borra en todos los cursos', () => {
    const marcas = {
      a: { '2026-10-23': { x: 'F', y: 'A' }, '2026-10-21': { x: 'A' } },
      b: { '2026-10-21': { z: 'R' } },
    }
    expect(cursosConListaEseDia(marcas, '2026-10-23')).toEqual(['a'])
    const limpias = sinListaEseDia(marcas, '2026-10-23')
    expect(limpias.a).toEqual({ '2026-10-21': { x: 'A' } })
    expect(limpias.b).toBe(marcas.b)
    expect(marcaDelDia('', '2026-10-23', { '2026-10-23': { motivo: 'paro' } })).toBe('SC')
    expect(marcaDelDia('A', '2026-10-21', { '2026-10-23': { motivo: 'paro' } })).toBe('A')
  })

  it('las notas al pie salen sólo para las fechas de esa hoja', () => {
    const dias = { '2026-10-23': { motivo: 'reunion' }, '2026-11-05': { motivo: 'paro' } }
    expect(notasSinClases(['2026-10-21', '2026-10-23'], dias)).toEqual([
      { fecha: '2026-10-23', texto: 'Reunión extraordinaria' },
    ])
  })
})

describe('las clases del PDC no se corren', () => {
  const clases = [
    { fecha: '2026-10-21', tema: 'Fracciones' },
    { fecha: '2026-10-23', tema: 'Fracciones equivalentes' },
    { fecha: '2026-10-28', tema: 'Suma de fracciones' },
    { fecha: '2026-10-30', tema: 'Resta de fracciones' },
  ]

  it('«seguir normal»: la clase perdida queda como no dada y nada más cambia', () => {
    const salida = conDiasSinClases(clases, { '2026-10-23': { motivo: 'reunion', retomar: false } })
    expect(salida.map((c) => [c.fecha, c.tema])).toEqual(clases.map((c) => [c.fecha, c.tema]))
    expect(salida[1].sinClases.texto).toBe('Reunión extraordinaria')
    expect(salida.some((c) => c.retomar)).toBe(false)
  })

  it('«retomarla»: sólo la próxima clase lleva el aviso', () => {
    const salida = conDiasSinClases(clases, { '2026-10-23': { motivo: 'paro', retomar: true } })
    expect(salida[2].tema).toBe('Suma de fracciones')
    expect(salida[2].retomar).toEqual([{ fecha: '2026-10-23', titulo: 'Fracciones equivalentes' }])
    expect(salida[3].retomar).toBeUndefined()
  })

  it('dos días seguidos sin clases: la próxima retoma los dos', () => {
    const salida = conDiasSinClases(clases, {
      '2026-10-23': { motivo: 'paro', retomar: true },
      '2026-10-28': { motivo: 'paro', retomar: true },
    })
    expect(salida[3].retomar.map((r) => r.titulo)).toEqual([
      'Fracciones equivalentes',
      'Suma de fracciones',
    ])
  })

  it('sin días sin clases devuelve las mismas clases', () => {
    expect(conDiasSinClases(clases, {})).toBe(clases)
  })
})

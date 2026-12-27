import { describe, it, expect } from 'vitest'
import { AREAS } from './cneb.js'
import {
  criterioDeCapacidad,
  criteriosDesdeDesempeno,
  evidenciaSugerida,
  proponerParaProposito,
} from './proponerCriterios.js'

describe('criterios desde el desempeño', () => {
  it('cada acción del desempeño es un criterio', () => {
    expect(
      criteriosDesdeDesempeno(
        'Reconoce el patrón de traslación de un tejido, lo continúa en cuadrícula y expresa la regla del patrón.',
      ),
    ).toEqual([
      'Reconoce el patrón de traslación de un tejido, lo continúa en cuadrícula',
      'Expresa la regla del patrón',
    ])
  })

  it('no corta en las comas de una lista de cosas', () => {
    const c = criteriosDesdeDesempeno(
      'Registra en una tabla la papa, el chuño y la quinua que venden las familias.',
    )
    expect(c).toEqual([
      'Registra en una tabla la papa, el chuño y la quinua que venden las familias',
    ])
  })

  it('corta en punto y coma aunque siga un pronombre', () => {
    expect(
      criteriosDesdeDesempeno(
        'Establece relaciones entre datos y acciones de agregar; y las transforma en adiciones.',
      ),
    ).toEqual([
      'Establece relaciones entre datos y acciones de agregar',
      'Las transforma en adiciones',
    ])
  })

  it('sin desempeño no inventa nada', () => {
    expect(criteriosDesdeDesempeno('')).toEqual([])
  })
})

describe('propuesta para un propósito', () => {
  it('completa con las capacidades cuando el desempeño trae una sola acción', () => {
    const p = proponerParaProposito({
      competencia: 'escribe',
      capacidades: [
        'Adecúa el texto a la situación comunicativa',
        'Utiliza convenciones del lenguaje escrito de forma pertinente',
      ],
      desempeno: 'Escribe una invitación breve para sus familias.',
      criterios: [''],
      evidencia: '',
    })
    expect(p.criterios).toEqual([
      'Escribe una invitación breve para sus familias',
      'Escribe considerando el propósito y el destinatario',
      'Usa mayúsculas y signos de puntuación donde corresponde',
    ])
    expect(p.evidencia).toBe('Texto escrito en su versión final')
  })

  it('no pisa lo que el docente ya escribió ni repite criterios', () => {
    const p = proponerParaProposito({
      competencia: 'datos',
      capacidades: [],
      desempeno: 'Registra los datos en una tabla de conteo; dice qué producto se vende más.',
      criterios: ['registra los datos en una tabla de conteo'],
      evidencia: 'Mi evidencia',
    })
    expect(p.criterios).toEqual([
      'registra los datos en una tabla de conteo',
      'Dice qué producto se vende más',
    ])
    expect(p.evidencia).toBe('Mi evidencia')
  })

  it('la evidencia sale de lo que pide el desempeño', () => {
    expect(evidenciaSugerida('Representa en barras los datos', 'cantidad')).toMatch(/gráfico/)
    expect(evidenciaSugerida('', 'regularidad')).toMatch(/Patrón/)
  })

  it('toda capacidad del CNEB tiene su criterio observable', () => {
    for (const comps of Object.values(AREAS))
      for (const c of comps)
        for (const cap of c.capacidades) expect(criterioDeCapacidad(cap)).toBeTruthy()
  })
})

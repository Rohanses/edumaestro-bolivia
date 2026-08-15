import { describe, it, expect } from 'vitest'
import {
  recursosDeSemana,
  validarCoherenciaArea,
  formatearRecurso,
  esMaterialDeAula,
} from './coherenciaPDC.js'

const recA = { id: 'a', titulo: 'Balón', autor: 'X', anio: 2020, tipo: 'material' }
const recB = { id: 'b', titulo: 'Video atletismo', url: 'http://x', tipo: 'video' }
const recTexto = {
  id: 't',
  titulo: 'Texto de aprendizaje',
  autor: 'Ministerio de Educación',
  anio: 2025,
  tipo: 'texto',
}

describe('formatearRecurso', () => {
  it('imprime solo el título, sin la cita del autor', () => {
    expect(formatearRecurso(recA)).toBe('Balón')
  })
  it('imprime el título cuando no hay autor', () => {
    expect(formatearRecurso(recB)).toBe('Video atletismo')
  })
  it('tolera recurso nulo', () => {
    expect(formatearRecurso(null)).toBe('')
  })
})

describe('esMaterialDeAula', () => {
  it('excluye los textos del Ministerio', () => {
    expect(esMaterialDeAula(recTexto)).toBe(false)
  })
  it('acepta material, audios y videos', () => {
    expect(esMaterialDeAula(recA)).toBe(true)
    expect(esMaterialDeAula(recB)).toBe(true)
    expect(esMaterialDeAula({ titulo: 'Audio', tipo: 'digital' })).toBe(true)
  })
  it('conserva los recursos sin tipo (seeds antiguos y PDC clonados)', () => {
    expect(esMaterialDeAula({ titulo: 'Aguayo' })).toBe(true)
  })
  it('rechaza nulos', () => {
    expect(esMaterialDeAula(null)).toBe(false)
  })
})

describe('recursosDeSemana', () => {
  it('deriva de los momentos sin duplicados', () => {
    const sec = {
      practica: { recursos: [recA, recB] },
      teoria: { recursos: [recA] }, // duplicado a propósito
      produccion: { recursos: [] },
      valoracion: null,
      recursos: [{ id: 'z', titulo: 'NO usar (sugerido)' }],
    }
    expect(recursosDeSemana(sec).map((r) => r.id)).toEqual(['a', 'b'])
  })

  it('cae al recursos_sugeridos de la secuencia si los momentos no tienen', () => {
    const sec = {
      practica: { recursos: [] },
      teoria: null,
      produccion: null,
      valoracion: null,
      recursos: [recA],
    }
    expect(recursosDeSemana(sec).map((r) => r.id)).toEqual(['a'])
  })

  it('devuelve [] para secuencia nula', () => {
    expect(recursosDeSemana(null)).toEqual([])
  })

  it('descarta los textos del Ministerio que traiga un momento', () => {
    const sec = {
      practica: { recursos: [recTexto, recA] },
      teoria: null,
      produccion: null,
      valoracion: null,
      recursos: [],
    }
    expect(recursosDeSemana(sec).map((r) => r.id)).toEqual(['a'])
  })
})

describe('validarCoherenciaArea', () => {
  const areaBuena = {
    objetivoAprendizaje: 'Conoce y practica...',
    semanas: [
      {
        contenido: 'Tema 1',
        momentos: 'Aprendemos... (Práctica)',
        recursos: 'Balón — X (2020)',
        periodos: '2',
      },
      {
        contenido: 'Tema 2',
        momentos: 'Respondemos: ¿Qué aprendí? (Valoración)',
        recursos: 'Video — Y',
        periodos: '2',
      },
    ],
    criterios: { ser: ['a', 'b'], saber: ['c', 'd'], hacer: ['e', 'f'] },
  }

  it('no observa un área correcta (2 períodos)', () => {
    expect(validarCoherenciaArea(areaBuena, { periodosSemana: 2 })).toEqual([])
  })

  it('detecta falta de objetivo de aprendizaje', () => {
    const a = { ...areaBuena, objetivoAprendizaje: '' }
    const obs = validarCoherenciaArea(a, { periodosSemana: 2 })
    expect(obs.some((o) => o.tipo === 'error' && /objetivo/i.test(o.mensaje))).toBe(true)
  })

  it('detecta falta de Valoración metacognitiva', () => {
    const a = {
      ...areaBuena,
      semanas: [
        {
          contenido: 'Tema',
          momentos: 'Aprendemos... (Práctica)',
          recursos: 'Balón',
          periodos: '2',
        },
      ],
    }
    const obs = validarCoherenciaArea(a, { periodosSemana: 2 })
    expect(obs.some((o) => o.tipo === 'error' && /valoraci/i.test(o.mensaje))).toBe(true)
  })

  it('detecta recursos prohibidos (cuaderno/lápiz)', () => {
    const a = {
      ...areaBuena,
      semanas: [
        {
          contenido: 'Tema',
          momentos: 'Respondemos: ¿Qué aprendí? (Valoración)',
          recursos: 'Cuaderno y lápiz',
          periodos: '2',
        },
      ],
    }
    const obs = validarCoherenciaArea(a, { periodosSemana: 2 })
    expect(obs.some((o) => o.tipo === 'error' && /cuaderno|l[aá]piz/i.test(o.mensaje))).toBe(true)
  })

  it('exige más criterios SABER/HACER con carga horaria alta (≥4)', () => {
    // 2/2/2 cumple para 2 períodos pero no para 4 (que pide 2/3/3)
    const a = { ...areaBuena, criterios: { ser: ['a', 'b'], saber: ['c', 'd'], hacer: ['e', 'f'] } }
    const obs4 = validarCoherenciaArea(a, { periodosSemana: 4 })
    expect(obs4.some((o) => /SABER/.test(o.mensaje))).toBe(true)
    expect(obs4.some((o) => /HACER/.test(o.mensaje))).toBe(true)
    expect(validarCoherenciaArea(a, { periodosSemana: 2 })).toEqual([])
  })

  it('avisa de semana con contenido pero sin recursos', () => {
    const a = {
      ...areaBuena,
      semanas: [
        {
          contenido: 'Tema',
          momentos: 'Respondemos: ¿Qué aprendí? (Valoración)',
          recursos: '',
          periodos: '2',
        },
      ],
    }
    const obs = validarCoherenciaArea(a, { periodosSemana: 2 })
    expect(obs.some((o) => o.tipo === 'aviso' && /no tiene recursos/i.test(o.mensaje))).toBe(true)
  })

  it('tolera área nula', () => {
    expect(validarCoherenciaArea(null)).toEqual([])
  })
})

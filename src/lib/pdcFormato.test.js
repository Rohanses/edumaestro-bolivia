import { describe, it, expect } from 'vitest'
import { semanaAFormato, areaAFormato } from './pdcFormato.js'

// pdcFormato sólo depende de coherenciaPDC (funciones puras): nada de Supabase,
// así que el test no arrastra el cliente ni necesita WebSocket en Node 20.

const material = { id: 'm1', titulo: 'Aguayo y objetos culturales', tipo: 'material' }
const audio = { id: 'd1', titulo: 'Audio "Leyendas del Titicaca"', tipo: 'digital' }
const textoMinisterio = {
  id: 'x1',
  titulo: 'Texto de aprendizaje del nivel y área (Ministerio de Educación)',
  autor: 'Ministerio de Educación del Estado Plurinacional de Bolivia',
  anio: 2025,
  tipo: 'texto',
}

const semana = (recursosPractica) => ({
  contenido: { titulo: 'Tema 1', descripcion: 'Detalle' },
  periodos: 4,
  secuencia: {
    practica: { texto: 'Salimos al patio…', recursos: recursosPractica },
    teoria: { texto: 'Reflexionamos…', recursos: [] },
    produccion: { texto: 'Creamos…', recursos: [] },
    valoracion: { texto: '¿Qué aprendí?', recursos: [] },
    recursos: [],
  },
})

describe('semanaAFormato — columna Recursos', () => {
  it('lista los materiales de los momentos sin la cita del autor', () => {
    const { recursos } = semanaAFormato(semana([material, audio]))
    expect(recursos).toBe('Aguayo y objetos culturales\nAudio "Leyendas del Titicaca"')
  })

  it('no menciona los textos del Ministerio', () => {
    const { recursos } = semanaAFormato(semana([textoMinisterio, material]))
    expect(recursos).toBe('Aguayo y objetos culturales')
    expect(recursos).not.toMatch(/Ministerio/)
  })

  it('deja la celda vacía si el momento sólo traía textos del Ministerio', () => {
    expect(semanaAFormato(semana([textoMinisterio])).recursos).toBe('')
  })

  it('conserva los recursos sin tipo (PDC clonados, que sólo guardan el título)', () => {
    const { recursos } = semanaAFormato(semana([{ titulo: 'Balones' }]))
    expect(recursos).toBe('Balones')
  })

  it('devuelve la semana vacía cuando no hay secuencia', () => {
    expect(semanaAFormato({ contenido: null })).toEqual({
      contenido: '',
      momentos: '',
      recursos: '',
      periodos: '',
    })
  })

  it('une los cuatro momentos en el orden del proceso formativo', () => {
    const { momentos } = semanaAFormato(semana([material]))
    expect(momentos).toBe('Salimos al patio…\n\nReflexionamos…\n\nCreamos…\n\n¿Qué aprendí?')
  })
})

describe('areaAFormato', () => {
  it('reparte los criterios de la primera semana por dimensión', () => {
    const s = semana([material])
    s.secuencia.criterios = [
      { dimension: 'SER', texto: 'Valora…' },
      { dimension: 'SABER', texto: 'Identifica…' },
      { dimension: 'HACER', texto: 'Utiliza…' },
    ]
    const area = areaAFormato({
      area: 'Lengua Originaria',
      objetivo: { texto: 'Desarrollamos…' },
      semanas: [s],
    })
    expect(area.criterios).toEqual({
      ser: ['Valora…'],
      saber: ['Identifica…'],
      hacer: ['Utiliza…'],
    })
    expect(area.objetivoAprendizaje).toBe('Desarrollamos…')
  })
})

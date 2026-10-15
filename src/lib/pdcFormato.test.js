import { describe, it, expect } from 'vitest'
import {
  areaAFormato,
  criteriosDeArea,
  cupoCriterios,
  lineasConVineta,
  semanaAFormato,
} from './pdcFormato.js'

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

  it('conserva el TEMA elegido aunque el plan no esté armado (sin secuencia)', () => {
    // El maestro elige sus temas y recién después pulsa «Arma el plan». Si entre
    // medias abre la vista previa, tiene que ver sus temas: antes se devolvía
    // todo vacío y la previa salía en blanco, como si estuviera rota.
    const sinArmar = {
      contenido: { titulo: 'Las Leyes de Exvinculación', descripcion: 'Tierras comunitarias' },
      periodos: 4,
    }
    expect(semanaAFormato(sinArmar)).toEqual({
      contenido: 'Las Leyes de Exvinculación\nTierras comunitarias',
      momentos: '',
      recursos: '',
      periodos: '4',
    })
  })

  it('devuelve la semana vacía cuando no hay secuencia NI tema', () => {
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
  it('reparte los criterios por dimensión', () => {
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

  it('resuelve el cupo con la carga oficial del área', () => {
    // Comunicación y Lenguajes de 1° de Primaria son 11 h/semana: cupo alto.
    const area = areaAFormato(
      { area: 'Comunicación y Lenguajes', semanas: cuatroSemanas() },
      { nivel: 'Primaria', grado: '1°' },
    )
    expect(area.criterios.saber).toHaveLength(3)
  })

  it('un área de 2 h/semana lleva menos criterios que una de 11', () => {
    const semanas = cuatroSemanas()
    const corta = areaAFormato(
      { area: 'Educación Musical', semanas },
      { nivel: 'Primaria', grado: '1°' },
    )
    const larga = areaAFormato(
      { area: 'Comunicación y Lenguajes', semanas },
      { nivel: 'Primaria', grado: '1°' },
    )
    expect(corta.criterios.saber.length).toBeLessThan(larga.criterios.saber.length)
  })
})

/** Cuatro semanas con criterios distintos, como las trae el catálogo. */
const cuatroSemanas = () =>
  [1, 2, 3, 4].map((n) => {
    const s = semana([material])
    s.secuencia.criterios = [
      { dimension: 'SER', texto: `Valora ${n}` },
      { dimension: 'SABER', texto: `Identifica ${n}` },
      { dimension: 'HACER', texto: `Utiliza ${n}` },
    ]
    return s
  })

/**
 * El PDC declara los criterios con que se califica el trimestre: la RM 0001/2026
 * reparte 45 puntos en Saber y 40 en Hacer, y salen de estos criterios. La
 * cantidad mínima por carga horaria está en docs/analisis-pedagogico.md §4.4.
 */
describe('criteriosDeArea', () => {
  it('toma los criterios de TODAS las semanas, no sólo los de la primera', () => {
    // El catálogo trae un criterio por dimensión en cada secuencia; leyendo sólo
    // la semana 1 el PDC salía con uno por dimensión y descartaba los otros.
    const c = criteriosDeArea({ semanas: cuatroSemanas() }, 5)
    expect(c.saber).toEqual(['Identifica 1', 'Identifica 2', 'Identifica 3'])
    expect(c.hacer).toEqual(['Utiliza 1', 'Utiliza 2', 'Utiliza 3'])
    expect(c.ser).toEqual(['Valora 1', 'Valora 2'])
  })

  it('respeta el cupo de un área de pocas horas', () => {
    const c = criteriosDeArea({ semanas: cuatroSemanas() }, 2)
    expect(c.ser).toHaveLength(2)
    expect(c.saber).toHaveLength(2)
    expect(c.hacer).toHaveLength(2)
  })

  it('no repite el mismo criterio aunque venga en varias semanas', () => {
    const semanas = cuatroSemanas()
    for (const s of semanas) {
      s.secuencia.criterios = [{ dimension: 'SABER', texto: 'Identifica las partes del texto.' }]
    }
    expect(criteriosDeArea({ semanas }, 5).saber).toEqual(['Identifica las partes del texto.'])
  })

  it('trata como repetido lo que sólo cambia en tildes o mayúsculas', () => {
    const semanas = cuatroSemanas().slice(0, 2)
    semanas[0].secuencia.criterios = [{ dimension: 'SABER', texto: 'Identifica la oración.' }]
    semanas[1].secuencia.criterios = [{ dimension: 'SABER', texto: 'IDENTIFICA LA ORACION' }]
    expect(criteriosDeArea({ semanas }, 5).saber).toEqual(['Identifica la oración.'])
  })

  it('no inventa criterios cuando el plan trae menos que el cupo', () => {
    const c = criteriosDeArea({ semanas: cuatroSemanas().slice(0, 1) }, 5)
    expect(c).toEqual({ ser: ['Valora 1'], saber: ['Identifica 1'], hacer: ['Utiliza 1'] })
  })

  it('ignora dimensiones que no van al PDC', () => {
    const semanas = cuatroSemanas()
    semanas[0].secuencia.criterios = [
      { dimension: 'DECIDIR', texto: 'Asume compromiso comunitario.' },
      { dimension: 'SABER', texto: 'Explica el proceso.' },
    ]
    const c = criteriosDeArea({ semanas }, 5)
    // DECIDIR se valora en la autoevaluación (Art. 29 II), no como criterio.
    expect(JSON.stringify(c)).not.toContain('compromiso comunitario')
    expect(c.saber[0]).toBe('Explica el proceso.')
  })

  it('no revienta sin semanas ni sin criterios', () => {
    expect(criteriosDeArea({}, 4)).toEqual({ ser: [], saber: [], hacer: [] })
    expect(criteriosDeArea(undefined, 4)).toEqual({ ser: [], saber: [], hacer: [] })
  })
})

describe('cupoCriterios', () => {
  it('crece con la carga horaria del área', () => {
    expect(cupoCriterios(2)).toEqual({ SER: 2, SABER: 2, HACER: 2 })
    expect(cupoCriterios(5)).toEqual({ SER: 2, SABER: 3, HACER: 3 })
    expect(cupoCriterios(11)).toEqual({ SER: 2, SABER: 3, HACER: 3 })
  })

  it('nunca deja una dimensión con un solo criterio', () => {
    // Un criterio por dimensión no alcanza para calificar un trimestre.
    for (const p of [null, undefined, 0, 1, 2, 4, 12]) {
      const cupo = cupoCriterios(p)
      for (const dim of ['SER', 'SABER', 'HACER']) {
        expect(cupo[dim], `${dim} con ${p} períodos`).toBeGreaterThanOrEqual(2)
      }
    }
  })
})

describe('lineasConVineta — separación en las celdas', () => {
  it('viñetea cada elemento cuando hay varios', () => {
    expect(lineasConVineta(['Cinta métrica', 'Papelógrafos'].join('\n'))).toEqual([
      '• Cinta métrica',
      '• Papelógrafos',
    ])
  })

  it('un solo elemento va sin viñeta: es un párrafo, no una lista', () => {
    expect(lineasConVineta('Analizamos la historia comunitaria')).toEqual([
      'Analizamos la historia comunitaria',
    ])
  })

  it('no duplica la viñeta de los perfiles, que ya vienen marcados del catálogo', () => {
    const perfil = ['• Identifica las Leyes', '• Explica los procesos'].join('\n')
    expect(lineasConVineta(perfil)).toEqual(['• Identifica las Leyes', '• Explica los procesos'])
  })

  it('descarta las líneas en blanco que dejan los dobles saltos', () => {
    expect(lineasConVineta('Uno\n\nDos')).toEqual(['• Uno', '• Dos'])
  })

  it('sin texto no devuelve nada', () => {
    expect(lineasConVineta('')).toEqual([])
    expect(lineasConVineta(null)).toEqual([])
  })
})

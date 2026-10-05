import { describe, it, expect } from 'vitest'
import {
  ordenarAnios,
  columnasDeAnios,
  demandaDeColumna,
  enMinuscula,
  criteriosDeColumna,
  objetivoIntegralDeColumna,
  tablaIntegracion,
  rotacionSugerida,
  validarMultigrado,
} from './multigradoDiferenciacion.js'

describe('ordenarAnios', () => {
  it('devuelve los años en el orden del nivel, no en el que se marcaron', () => {
    expect(ordenarAnios(['4°', '1°', '2°'])).toEqual(['1°', '2°', '4°'])
  })

  it('descarta lo que no es un año de Primaria', () => {
    expect(ordenarAnios(['1°', '7°', ''])).toEqual(['1°'])
  })
})

describe('columnasDeAnios', () => {
  it('por año: una columna por cada año atendido', () => {
    expect(columnasDeAnios(['1°', '2°', '3°'], 'anio')).toEqual([
      { etiqueta: '1°', anios: ['1°'] },
      { etiqueta: '2°', anios: ['2°'] },
      { etiqueta: '3°', anios: ['3°'] },
    ])
  })

  it('por grupo: junta los años del mismo nivel de demanda', () => {
    const cols = columnasDeAnios(['1°', '2°', '3°', '4°'], 'grupo')
    expect(cols.map((c) => c.etiqueta)).toEqual(['1° y 2°', '3° y 4°'])
  })

  it('no rotula "1° y 2°" cuando solo uno de los dos está en el aula', () => {
    const cols = columnasDeAnios(['2°', '5°', '6°'], 'grupo')
    expect(cols.map((c) => c.etiqueta)).toEqual(['2°', '5° y 6°'])
  })

  it('tolera un aula vacía', () => {
    expect(columnasDeAnios([], 'grupo')).toEqual([])
  })
})

describe('demandaDeColumna', () => {
  it('en un grupo manda el año mayor, para no planificar por debajo', () => {
    const demanda = demandaDeColumna({ etiqueta: '1° y 2°', anios: ['1°', '2°'] })
    expect(demanda.verbos).toMatch(/^Describe, ordena/)
  })

  it('devuelve null si la columna no tiene años válidos', () => {
    expect(demandaDeColumna({ anios: [] })).toBeNull()
  })
})

describe('enMinuscula', () => {
  it('baja la primera letra para encajar tras un verbo', () => {
    expect(enMinuscula('El texto narrativo')).toBe('el texto narrativo')
  })

  it('respeta las siglas', () => {
    expect(enMinuscula('TIC en el aula')).toBe('TIC en el aula')
  })

  it('tolera vacío', () => {
    expect(enMinuscula()).toBe('')
  })
})

describe('criteriosDeColumna', () => {
  const columna = { etiqueta: '3°', anios: ['3°'] }

  it('redacta Ser, Saber y Hacer con la demanda del año', () => {
    const c = criteriosDeColumna(columna, [{ titulo: 'El ciclo del agua' }])
    expect(c.ser).toBe('Propone y sostiene un acuerdo del grupo.')
    expect(c.saber).toBe('Explica relaciones, compara y justifica el ciclo del agua.')
    expect(c.hacer).toBe('Demuestra lo aprendido con informe corto, gráfico y argumento.')
  })

  it('enumera varios temas en castellano, con "y" al final', () => {
    const c = criteriosDeColumna(columna, [
      { titulo: 'El agua' },
      { titulo: 'La salud' },
      { titulo: 'El territorio' },
    ])
    expect(c.saber).toContain('el agua, la salud y el territorio')
  })

  it('no deja el criterio a medias cuando el año todavía no tiene temas', () => {
    expect(criteriosDeColumna(columna, []).saber).toContain('el núcleo común del plan')
  })

  it('el mismo tema produce criterios distintos en años distintos', () => {
    const temas = [{ titulo: 'El ciclo del agua' }]
    const primero = criteriosDeColumna({ anios: ['1°'] }, temas)
    const sexto = criteriosDeColumna({ anios: ['6°'] }, temas)
    expect(primero.saber).not.toBe(sexto.saber)
    expect(primero.hacer).not.toBe(sexto.hacer)
  })
})

describe('objetivoIntegralDeColumna', () => {
  it('nombra el núcleo común y la demanda del año', () => {
    const o = objetivoIntegralDeColumna(
      { anios: ['3°'] },
      { nucleo: 'El agua que usamos', temas: [{ titulo: 'El ciclo del agua' }] },
    )
    expect(o).toContain('Explica relaciones, compara y justifica el ciclo del agua')
    expect(o).toContain('«El agua que usamos»')
    expect(o).toContain('informe corto, gráfico y argumento')
  })

  it('sigue siendo una oración válida sin núcleo ni temas', () => {
    const o = objetivoIntegralDeColumna({ anios: ['1°'] })
    expect(o).toContain('los contenidos del trimestre')
    expect(o).not.toContain('«»')
    expect(o.endsWith('.')).toBe(true)
  })

  it('devuelve vacío si la columna no tiene año válido', () => {
    expect(objetivoIntegralDeColumna({ anios: [] })).toBe('')
  })
})

describe('tablaIntegracion', () => {
  const areas = [
    {
      area: 'Matemática',
      temasPorAnio: {
        '1°': [{ titulo: 'Conteo' }, { titulo: 'Comparación' }],
        '3°': [{ titulo: 'Medición' }],
      },
    },
  ]
  const columnas = [
    { etiqueta: '1°', anios: ['1°'] },
    { etiqueta: '3°', anios: ['3°'] },
  ]

  it('arma una fila por área dentro de cada semana', () => {
    const tabla = tablaIntegracion(areas, columnas, 2)
    expect(tabla).toHaveLength(2)
    expect(tabla[0].filas[0].area).toBe('Matemática')
    expect(tabla[0].filas[0].porColumna).toEqual({ '1°': 'Conteo', '3°': 'Medición' })
  })

  // 05-10-2026: con menos temas que semanas, cada tema ocupa varias, como en el
  // plan (repartirSemanas). Antes esa semana salía con un guion.
  it('un año con menos temas que semanas reparte su tema en las semanas', () => {
    const tabla = tablaIntegracion(areas, columnas, 2)
    expect(tabla[1].filas[0].porColumna).toEqual({ '1°': 'Comparación', '3°': 'Medición' })
  })

  it('deja la celda vacía cuando ese año no tiene ningún tema', () => {
    const sinTemas = [{ area: 'Matemática', temasPorAnio: { '1°': [{ titulo: 'Conteo' }] } }]
    const tabla = tablaIntegracion(sinTemas, columnas, 2)
    expect(tabla[0].filas[0].porColumna['3°']).toBe('')
  })
})

describe('rotacionSugerida', () => {
  const columnas = [
    { etiqueta: '1°', anios: ['1°'] },
    { etiqueta: '2°', anios: ['2°'] },
    { etiqueta: '3°', anios: ['3°'] },
  ]

  it('da atención directa a TODAS las columnas (nadie queda siempre autónomo)', () => {
    const filas = rotacionSugerida(columnas)
    for (const c of columnas) {
      expect(filas.some((f) => f.organizacion.includes(c.etiqueta))).toBe(true)
    }
  })

  it('abre y cierra con todo el curso', () => {
    const filas = rotacionSugerida(columnas)
    expect(filas[0].organizacion).toBe('Todo el curso')
    expect(filas.at(-1).organizacion).toBe('Individual')
  })

  it('no se pasa del bloque ni deja huecos', () => {
    const filas = rotacionSugerida(columnas, 100)
    expect(filas[0].desde).toBe(0)
    expect(filas.at(-1).hasta).toBe(100)
    for (let i = 1; i < filas.length; i++) expect(filas[i].desde).toBe(filas[i - 1].hasta)
  })

  it('sin columnas no inventa un bloque', () => {
    expect(rotacionSugerida([])).toEqual([])
  })
})

describe('validarMultigrado', () => {
  const base = {
    anios: ['1°', '2°'],
    nucleo: 'El agua que usamos',
    areas: [],
    columnas: [],
  }

  it('exige al menos dos años', () => {
    const obs = validarMultigrado({ ...base, anios: ['1°'] })
    expect(obs.some((o) => o.tipo === 'error' && /2 años/.test(o.mensaje))).toBe(true)
  })

  // El mensaje dice QUÉ HACER y trae el campo al que llevar el foco: antes
  // enunciaba la falta y dejaba al maestro buscando dónde escribirla.
  it('el error del núcleo dice qué escribir y señala su campo', () => {
    const obs = validarMultigrado({ anios: ['1°', '2°'], nucleo: '   ' })
    const falta = obs.find((o) => o.tipo === 'error' && /núcleo común/.test(o.mensaje))
    expect(falta.mensaje).toMatch(/^Escribe/)
    expect(falta.campo).toBe('mg-nucleo')
  })

  // De la lista de errores frecuentes: un criterio que no se puede observar no
  // sirve para retroalimentar ni para sostener la nota ante la dirección.
  it('avisa de los criterios que no se pueden observar', () => {
    const obs = validarMultigrado({
      anios: ['1°', '2°'],
      nucleo: 'El agua que usamos: conocerla, medirla y cuidarla',
      porColumna: { '1°': { criterios: { ser: ['Participa adecuadamente en el grupo'] } } },
    })
    expect(obs.some((o) => o.tipo === 'aviso' && /observar/.test(o.mensaje))).toBe(true)
  })

  it('exige el núcleo común', () => {
    const obs = validarMultigrado({ ...base, nucleo: '   ' })
    expect(obs.some((o) => o.tipo === 'error' && /núcleo común/.test(o.mensaje))).toBe(true)
  })

  it('avisa cuando todos los años llevan exactamente los mismos temas', () => {
    const obs = validarMultigrado({
      ...base,
      columnas: [
        { etiqueta: '1°', anios: ['1°'] },
        { etiqueta: '2°', anios: ['2°'] },
      ],
      areas: [
        {
          area: 'Matemática',
          temasPorAnio: { '1°': [{ titulo: 'Conteo' }], '2°': [{ titulo: 'Conteo' }] },
        },
      ],
    })
    expect(obs.some((o) => o.tipo === 'aviso' && /mismos temas/.test(o.mensaje))).toBe(true)
  })

  it('avisa de la sobrecarga de contenidos', () => {
    const obs = validarMultigrado({
      ...base,
      areas: [
        {
          area: 'Matemática',
          temasPorAnio: { '1°': [1, 2, 3, 4, 5].map((n) => ({ titulo: `T${n}` })) },
        },
      ],
    })
    expect(obs.some((o) => /más de 4 temas/.test(o.mensaje))).toBe(true)
  })

  it('un plan bien armado no genera observaciones', () => {
    expect(validarMultigrado(base)).toEqual([])
  })
})

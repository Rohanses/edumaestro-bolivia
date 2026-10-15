import { describe, expect, it } from 'vitest'
import { datosDelInforme } from './informeFortalecimiento.js'
import { ponerMarca, mensajeFamilia, indicadoresDe } from './rutaRefuerzo.js'
import { capacidadesTrabajadas, indDeCapacidad, lineaDeCapacidad } from './capacidades.js'
import { actividadDeCasa } from './familia.js'

const curso = {
  id: 'c1',
  level: 'SECUNDARIA',
  grade: '3',
  students: [{ name: 'ANA' }, { name: 'LUIS' }, { name: 'EVA' }],
}
const claveDe = (s) => s.name
const lectura = indDeCapacidad('lectura')

function marcas() {
  let r = {}
  const m = (clave, momento, valor) =>
    (r = ponerMarca(r, { cursoId: 'c1', periodoId: 't1', clave, momento, indId: lectura, valor }))
  m('ANA', 'd', 'N')
  m('ANA', 'c', 'P') // subió
  m('LUIS', 'd', 'P')
  m('LUIS', 'c', 'P') // sigue
  m('EVA', 'd', 'L')
  m('EVA', 'c', 'L')
  return r
}

describe('informe del trimestre de la Ruta de refuerzo (RM 0001/2026, Art. 50)', () => {
  it('cuenta inicio y cierre, quién subió y quién sigue necesitando apoyo', () => {
    const { filas } = datosDelInforme({
      refuerzo: marcas(),
      curso,
      periodoId: 't1',
      areaClave: 'cap',
      claveDe,
      trabajadas: { lectura: 3 },
    })
    expect(filas).toHaveLength(1)
    const f = filas[0]
    expect(f.semanas).toBe(3)
    expect(f.inicio).toMatchObject({ N: 1, P: 1, L: 1 })
    expect(f.cierre).toMatchObject({ N: 0, P: 2, L: 1 })
    expect(f.subieron).toBe(1)
    // Ana subió, así que no se cuenta como «sigue»; Luis quedó igual.
    expect(f.siguen.map((s) => s.name)).toEqual(['LUIS'])
  })

  it('una capacidad trabajada en el PDC sale aunque no tenga marcas', () => {
    const { filas } = datosDelInforme({
      refuerzo: {},
      curso,
      periodoId: 't1',
      areaClave: 'cap',
      claveDe,
      trabajadas: { escritura: 2 },
    })
    expect(filas.map((f) => f.indicador.id)).toEqual([indDeCapacidad('escritura')])
  })

  it('resume las respuestas de las familias de ESTE curso', () => {
    const { familia } = datosDelInforme({
      refuerzo: {},
      curso,
      periodoId: 't1',
      areaClave: 'cap',
      claveDe,
      familias: {
        codigos: [{ codigo: 'AAAA1111' }, { codigo: 'BBBB2222' }],
        vinculos: [{ codigo: 'AAAA1111' }, { codigo: 'ZZZZ9999' }],
        registros: [{ resultado: 'si' }, { resultado: 'si' }, { resultado: 'costo' }],
      },
    })
    expect(familia).toEqual({ codigos: 2, vinculadas: 1, respuestas: { si: 2, costo: 1, no: 0 } })
  })
})

describe('capacidades en la Ruta y en casa', () => {
  it('lee las capacidades trabajadas del texto guardado del PDC', () => {
    const linea = lineaDeCapacidad({
      nombre: 'Lectura',
      respaldo: 'RM 0001/2026, Art. 52',
      actividad: 'x',
    })
    expect(capacidadesTrabajadas([`Práctica\n${linea}`, linea, 'nada'])).toEqual({ lectura: 2 })
  })

  it('el mensaje a la familia nombra la capacidad y trae qué hacer en casa', () => {
    const ind = indicadoresDe('cap', '3').find((i) => i.id === lectura)
    const m = mensajeFamilia({ nombre: 'ANA', areaClave: 'cap', indicador: ind, nivel: 'N' })
    expect(m).toContain('En lectura, Ana')
    expect(m).toMatch(/papel/)
    expect(actividadDeCasa({ areaClave: 'cap', indId: lectura, nivel: 'P' }).explicar[0]).toMatch(
      /voz alta/,
    )
  })
})

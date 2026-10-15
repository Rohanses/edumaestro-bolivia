import { describe, expect, it } from 'vitest'
import { datosDelInforme } from './informeFortalecimiento.js'
import { ponerMarca, indicadoresDe } from './rutaRefuerzo.js'

const curso = {
  id: 'c1',
  level: 'PRIMARIA',
  grade: '3',
  students: [{ name: 'ANA' }, { name: 'LUIS' }, { name: 'EVA' }],
}
const claveDe = (s) => s.name
const ind = indicadoresDe('mat', '3')[0].id

function marcas() {
  let r = {}
  const m = (clave, momento, valor) =>
    (r = ponerMarca(r, { cursoId: 'c1', periodoId: 't1', clave, momento, indId: ind, valor }))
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
      areaClave: 'mat',
      claveDe,
    })
    expect(filas).toHaveLength(1)
    const f = filas[0]
    // La fila nombra el contenido del Anexo 1 que se fortaleció.
    expect(f.indicador.fundamental).toMatch(/Multiplicación y división exacta/)
    expect(f.inicio).toMatchObject({ N: 1, P: 1, L: 1 })
    expect(f.cierre).toMatchObject({ N: 0, P: 2, L: 1 })
    expect(f.subieron).toBe(1)
    // Ana subió, así que no se cuenta como «sigue»; Luis quedó igual.
    expect(f.siguen.map((s) => s.name)).toEqual(['LUIS'])
  })

  it('sin marcas no hay filas', () => {
    expect(datosDelInforme({ refuerzo: {}, curso, periodoId: 't1', areaClave: 'mat', claveDe }).filas).toEqual([])
  })

  it('resume las respuestas de las familias de ESTE curso', () => {
    const { familia } = datosDelInforme({
      refuerzo: {},
      curso,
      periodoId: 't1',
      areaClave: 'mat',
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

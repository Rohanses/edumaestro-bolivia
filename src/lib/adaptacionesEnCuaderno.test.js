import { describe, expect, it } from 'vitest'
import { propuestaParaPdc, temasDelPdcGuardado, unirAdaptaciones } from './adaptacionesEnCuaderno.js'

const area = 'Educación Física y Deportes'
// Un banco mínimo con la forma de cat_adaptaciones.
const banco = [
  { id: 1, ambito: 'significativa', tipo_nee: 'Dificultad de aprendizaje', subtipo: 'General', categoria: 'metodologia', etiqueta: 'Consignas cortas', adaptacion: 'Consignas de un paso, con demostración.', criterio: 'Realiza la tarea con apoyo.', barrera: 'Comprensión de consignas largas.', indicador: 'Sigue la consigna demostrada.', orden: 1 },
  { id: 2, ambito: 'significativa', tipo_nee: 'Trastorno del espectro autista (TEA)', subtipo: '', categoria: 'metodologia', etiqueta: 'Anticipación', adaptacion: 'Anticipar la secuencia de la clase con imágenes.', criterio: 'Participa en la rutina anticipada.', barrera: 'Cambios imprevistos.', indicador: 'Se integra a la rutina.', orden: 1 },
]
const pdc = {
  id: 'p1',
  adaptaciones: null,
  pdc_areas: [{ area, semanas: [{ contenido: 'Voleibol: el saque bajo\nDescripción' }, { contenido: 'Voleibol: voleo de dedos' }] }],
}
const nec = (tipo, subtipo = '', alcance = 'significativa') => ({ curso: '4° A', tipo, subtipo, tipoOtro: '', apoyo: '', alcance })

describe('las adaptaciones de los PDC, desde el cuaderno', () => {
  it('los temas del PDC guardado, una línea por tema', () => {
    expect(temasDelPdcGuardado(pdc, area)).toBe('Voleibol: el saque bajo\nVoleibol: voleo de dedos')
  })

  it('arma desde el banco lo que el PDC no cubre: una fila por necesidad, con cuántos estudiantes, sin nombres', () => {
    const p = propuestaParaPdc({
      pdc,
      banco,
      area,
      necesidades: [nec('Dificultad de aprendizaje', 'General'), nec('Dificultad de aprendizaje', 'General'), nec('Trastorno del espectro autista (TEA)')],
    })
    expect(p.cuantos).toBe(3)
    expect(p.significativas).toHaveLength(2)
    const da = p.significativas.find((e) => e.tipo === 'Dificultad de aprendizaje')
    expect(da.cantidad).toBe(2)
    expect(da.adaptacion).toContain('Consignas de un paso')
    expect(da.contenido).toContain('Voleibol: el saque bajo')
    expect(JSON.stringify(p)).not.toMatch(/ESTUDIANTE|nombre/i)
  })

  it('lo de acceso va a la adaptación general del curso', () => {
    const p = propuestaParaPdc({ pdc, banco, area, necesidades: [nec('Dificultad de aprendizaje', 'General', 'acceso')] })
    expect(p.significativas).toHaveLength(0)
    expect(p.general).toMatch(/Apoyos de acceso/)
  })

  it('si el PDC ya las cubre, no propone nada; y al unir no borra lo que ya tenía', () => {
    const p = propuestaParaPdc({ pdc, banco, area, necesidades: [nec('Trastorno del espectro autista (TEA)')] })
    const conTodo = { ...pdc, adaptaciones: unirAdaptaciones({ general: 'Lo mío', significativas: [] }, p) }
    expect(conTodo.adaptaciones.general).toBe('Lo mío')
    expect(conTodo.adaptaciones.significativas).toHaveLength(1)
    expect(propuestaParaPdc({ pdc: conTodo, banco, area, necesidades: [nec('Trastorno del espectro autista (TEA)')] })).toBeNull()
  })
})

describe('los cursos de un PDC guardado', () => {
  it('separa el grado del paralelo: el PDC de 4° A no es de todos los 4°', async () => {
    const { cursoDelPdcGuardado } = await import('./adaptacionesEnCuaderno.js')
    const { cursosDelPdc } = await import('./neeCuaderno.js')
    const cursos = ['A', 'B', 'C'].map((parallel) => ({ id: parallel, level: 'Primaria', grade: '4', parallel }))
    const de = (grado) => cursosDelPdc(cursos, cursoDelPdcGuardado({ nivel: 'Primaria', grado })).map((c) => c.id)
    expect(de('4° A')).toEqual(['A'])
    expect(de('4° A, B y C')).toEqual(['A', 'B', 'C'])
    expect(de('4°')).toEqual(['A', 'B', 'C'])
  })
})

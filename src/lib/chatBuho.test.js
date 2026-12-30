import { describe, expect, it } from 'vitest'
import { historialDelChat, lineaDelBuho, respuestaDe } from './chatBuho.js'

const datos = {
  destino: 'mios',
  nivel: 'Secundaria',
  areas_iniciales: ['Matemática'],
  grado: '1°',
  paralelo: 'A',
  num_pdc: 2,
  trimestre: 1,
}

describe('chat del búho', () => {
  it('muestra sólo las últimas respuestas, con el nivel junto al año', () => {
    const pasos = ['destino', 'nivel', 'areas', 'grado', 'pdc']
    const h = historialDelChat(pasos, 4, datos)
    expect(h.map((x) => x.respuesta)).toEqual(['Matemática', '1.° A de Secundaria'])
  })

  it('no inventa respuestas para lo que todavía no se contestó', () => {
    expect(historialDelChat(['nivel', 'areas'], 1, { ...datos, nivel: '' })).toEqual([])
    expect(respuestaDe('pdc', {})).toBe('')
  })

  it('el búho nombra el PDC, la materia y el curso', () => {
    expect(
      lineaDelBuho('temas', {
        numero: 'PDC 2',
        area: 'Matemática',
        grado: '1°',
        paralelo: 'A',
        nivel: 'Secundaria',
      }),
    ).toBe('Te toca el PDC 2 de Matemática de 1.° A de Secundaria. Te sugiero estos temas:')
    expect(
      lineaDelBuho('temas', {
        numero: 'PDC 1',
        area: 'X',
        variasAreas: true,
        grado: '3°',
        nivel: 'Primaria',
      }),
    ).toBe('Te toca el PDC 1 de 3.° de Primaria. Te sugiero estos temas:')
    expect(lineaDelBuho('listo', { numero: 'PDC 2' })).toBe('¡Tu PDC 2 está armado!')
  })
})

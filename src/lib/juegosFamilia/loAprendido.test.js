import { describe, expect, it } from 'vitest'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'
import { enVerbo, loAprendido } from './loAprendido.js'

describe('El búho dice lo aprendido', () => {
  it('cada aprendizaje fundamental de Primaria se puede decir con un verbo', () => {
    const sin = APRENDIZAJES.filter((a) => a.nivel === 'Primaria' && !enVerbo(a.texto))
    expect(sin.map((a) => a.texto)).toEqual([])
  })
  it('habla como al niño: sumas y restas, sin la cola técnica', () => {
    expect(enVerbo('Resolución de adiciones y sustracciones con números naturales.')).toBe(
      'resolver sumas y restas con números naturales',
    )
    expect(
      enVerbo(
        'Lectura y escritura de números naturales mediante el sistema de numeración decimal.',
      ),
    ).toBe('leer y escribir números naturales')
    expect(
      loAprendido('Resolución de adiciones y sustracciones con números naturales.', true),
    ).toBe('¡Ya sabes resolver sumas y restas con números naturales!')
    expect(loAprendido('Medición y comparación de magnitudes.', false)).toMatch(
      /^Estás aprendiendo a medir y comparar magnitudes/,
    )
  })
  it('si no lo puede pasar a verbo, dice el aprendizaje tal cual', () => {
    expect(loAprendido('Algo raro.', true)).toBe('¡Ya lo sabes: Algo raro!')
  })
})

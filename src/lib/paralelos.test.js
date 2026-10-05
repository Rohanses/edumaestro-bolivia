// @vitest-environment happy-dom
import { describe, expect, it } from 'vitest'
import { etiquetaDeGrupo, gruposDeParalelos } from './paralelos.js'
import { crearEvaluacionLogrosPdf } from './evaluacionLogrosPdf.js'

const curso = (id, grade, parallel, level = 'primaria') => ({
  id,
  level,
  grade,
  parallel,
  label: `Primaria ${grade} ${parallel}`,
  students: [{ name: `ALUMNO ${id}` }],
})

describe('paralelos de un mismo grado', () => {
  it('agrupa sólo los grados con dos o más paralelos, ordenados', () => {
    const grupos = gruposDeParalelos([
      curso('c', '4°', 'C'),
      curso('a', '4°', 'A'),
      curso('b', '4°', 'B'),
      curso('x', '6°', 'A'),
    ])
    expect(grupos).toHaveLength(1)
    expect(grupos[0].cursos.map((c) => c.id)).toEqual(['a', 'b', 'c'])
    expect(grupos[0].etiqueta).toBe('Primaria 4° A, B y C')
  })

  it('el mismo número en otro nivel es otro grado', () => {
    expect(gruposDeParalelos([curso('a', '4°', 'A'), curso('s', '4°', 'B', 'secundaria')])).toEqual(
      [],
    )
  })

  it('con un solo curso, la etiqueta es la del curso', () => {
    expect(etiquetaDeGrupo([curso('a', '4°', 'A')])).toBe('Primaria 4° A')
  })

  it('la evaluación de logros del grado lleva una planilla por paralelo', () => {
    const cursos = [curso('a', '4°', 'A'), curso('b', '4°', 'B'), curso('c', '4°', 'C')]
    const args = {
      config: { area: 'Matemática' },
      periodo: { id: 't1', label: 'Trimestre 1' },
      items: [{ id: 'i1', pdc: 1, dimension: 'saber', texto: 'Suma' }],
      claveDe: (s) => s.name,
    }
    const uno = crearEvaluacionLogrosPdf({ ...args, curso: cursos[0] })
    const tres = crearEvaluacionLogrosPdf({
      ...args,
      curso: cursos[0],
      cursos,
      etiqueta: etiquetaDeGrupo(cursos),
      delPeriodoDe: () => ({}),
    })
    expect(tres.getNumberOfPages()).toBe(uno.getNumberOfPages() + 2)
  })
})

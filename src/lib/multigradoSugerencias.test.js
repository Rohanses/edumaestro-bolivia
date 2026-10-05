import { describe, expect, it } from 'vitest'
import { holisticoDesdeNucleo, preseleccionar, sugeridosDe } from './multigradoSugerencias.js'

const doce = Array.from({ length: 12 }, (_, i) => ({ id: `c${i + 1}`, titulo: `Tema ${i + 1}` }))
const catalogo = { Matemática: { '1°': doce, '2°': doce } }
const ids = (lista) => (lista ?? []).map((t) => t.id)

describe('la preselección de temas del multigrado', () => {
  it('el PDC 2 trae los temas siguientes, no los mismos del PDC 1', () => {
    const [pdc1] = preseleccionar([{ area: 'Matemática' }], catalogo, 1)
    const [pdc2] = preseleccionar([{ area: 'Matemática' }], catalogo, 2)
    expect(ids(pdc1.temasPorAnio['1°'])).toEqual(['c1', 'c2', 'c3', 'c4'])
    expect(ids(pdc2.temasPorAnio['1°'])).toEqual(['c5', 'c6', 'c7', 'c8'])
  })

  it('no toca lo que el maestro eligió a mano', () => {
    const propia = [{ id: 'c9', titulo: 'Tema 9' }]
    const [a] = preseleccionar(
      [{ area: 'Matemática', temasPorAnio: { '1°': propia }, elegidos: { '1°': true } }],
      catalogo,
      1,
    )
    expect(ids(a.temasPorAnio['1°'])).toEqual(['c9'])
    expect(ids(a.temasPorAnio['2°'])).toEqual(['c1', 'c2', 'c3', 'c4'])
  })

  it('si cambia el N° de PDC, cambia lo que había propuesto la app', () => {
    const [primero] = preseleccionar([{ area: 'Matemática' }], catalogo, 1)
    const [luego] = preseleccionar([primero], catalogo, 3)
    expect(ids(luego.temasPorAnio['1°'])).toEqual(['c9', 'c10', 'c11', 'c12'])
  })

  it('los temas de un borrador o de un plan ya armado se respetan', () => {
    const delBorrador = [{ id: 'c2', titulo: 'Tema 2' }]
    const [a] = preseleccionar(
      [{ area: 'Matemática', temasPorAnio: { '1°': delBorrador } }],
      catalogo,
      2,
    )
    expect(ids(a.temasPorAnio['1°'])).toEqual(['c2'])
  })

  it('«Marcar los sugeridos» usa la misma ventana', () => {
    expect(ids(sugeridosDe(catalogo, 'Matemática', '2°', 2))).toEqual(['c5', 'c6', 'c7', 'c8'])
  })
})

describe('el objetivo holístico desde el núcleo', () => {
  it('nombra el núcleo y las cuatro dimensiones', () => {
    const t = holisticoDesdeNucleo('El agua que usamos: conocerla, medirla y cuidarla.')
    expect(t).toContain('«El agua que usamos: conocerla, medirla y cuidarla»')
    for (const d of ['(ser)', '(saber)', '(hacer)', '(decidir)']) expect(t).toContain(d)
    expect(holisticoDesdeNucleo('')).toBe('')
  })
})

import { describe, it, expect } from 'vitest'
import { holisticosDelDocumento } from './holisticoDocumento.js'
import { OBJETIVOS_HOLISTICOS } from '../constants/sep.js'

// Plantillas oficiales del PDC 2026 (Inicial, Primaria, Secundaria): «2. Desarrollo»
// abre con el «Objetivo holístico de nivel», texto fijo. Decisión del dueño
// (2026-12-12): ese va arriba siempre; el del área se conserva, rotulado aparte.
describe('holisticosDelDocumento', () => {
  it('el de nivel es siempre el texto oficial, aunque el plan traiga otro', () => {
    const h = holisticosDelDocumento({
      nivel: 'Secundaria',
      objetivoHolistico: 'Valoramos la ciencia…',
      areas: [{ objetivoHolistico: 'Valoramos la ciencia…' }],
    })
    expect(h.deNivel).toEqual({
      rotulo: 'Objetivo holístico de nivel',
      texto: OBJETIVOS_HOLISTICOS.Secundaria,
    })
    expect(h.delAreaUnico).toEqual({
      rotulo: 'Objetivo holístico del área',
      texto: 'Valoramos la ciencia…',
    })
  })

  it('si el del área es el mismo de nivel, no se repite', () => {
    const h = holisticosDelDocumento({
      nivel: 'Primaria',
      objetivoHolistico: OBJETIVOS_HOLISTICOS.Primaria,
      areas: [{}],
    })
    expect(h.delAreaUnico).toBeNull()
    expect(h.delArea({})).toBeNull()
  })

  it('con áreas de holísticos distintos, cada área lleva el suyo', () => {
    const areas = [{ objetivoHolistico: 'A' }, { objetivoHolistico: 'B' }]
    const h = holisticosDelDocumento({ nivel: 'Primaria', areas })
    expect(h.delAreaUnico).toBeNull()
    expect(h.delArea(areas[0]).texto).toBe('A')
    expect(h.delArea(areas[1]).texto).toBe('B')
  })

  it('un nivel sin texto oficial conserva el rótulo de siempre', () => {
    const h = holisticosDelDocumento({ nivel: 'CEA', objetivoHolistico: 'X', areas: [{}] })
    expect(h.deNivel).toEqual({ rotulo: 'Objetivo holístico', texto: 'X' })
  })
})

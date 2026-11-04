import { describe, expect, it } from 'vitest'
import { indicadoresDe, sugerencia, textoWhatsApp, tocaRevision } from './revision.js'

describe('Revisión del trimestre', () => {
  it('usa los indicadores del Anexo 2: 9 en Matemática y 6 en Lenguaje', () => {
    expect(indicadoresDe('mat', 3)).toHaveLength(9)
    expect(indicadoresDe('cyl', 3)).toHaveLength(6)
  })

  it('sugiere el escalón más bajo del dominio, sólo en lo que ya jugó', () => {
    const lista = [{ id: 'mat-3-n-f0' }, { id: 'mat-3-n-f1' }, { id: 'mat-3-g-f0' }]
    const prog = {
      'mat-3-n-f0': { nivel: 'OK', historial: [{}] },
      'mat-3-n-f1': { nivel: 'P', historial: [{}] },
    }
    const s = sugerencia('mat', 3, lista, prog)
    const n = indicadoresDe('mat', 3).filter((i) => i.dominio === 'n')
    expect(n.every((i) => s[i.id] === 'P')).toBe(true)
    // Geometría no la jugó: queda sin marca para que la familia decida.
    const g = indicadoresDe('mat', 3).find((i) => i.dominio === 'g')
    expect(s[g.id]).toBeUndefined()
  })

  it('toca cada 90 días, o la primera vez que ya jugaron', () => {
    const lista = [{ id: 'a' }]
    expect(tocaRevision(null, {}, lista, '2026-11-04')).toBe(false)
    expect(tocaRevision(null, { a: { historial: [{}] } }, lista, '2026-11-04')).toBe(true)
    expect(tocaRevision({ fecha: '2026-10-01' }, {}, lista, '2026-11-04')).toBe(false)
    expect(tocaRevision({ fecha: '2026-08-01' }, {}, lista, '2026-11-04')).toBe(true)
  })

  it('el mensaje a la maestra usa las palabras del Anexo 2', () => {
    const i = indicadoresDe('cyl', 2)[0]
    const t = textoWhatsApp({
      hijo: { apodo: 'Sofía', grado: 2 },
      area: 'cyl',
      nombreArea: 'Comunicación y Lenguajes',
      marcas: { [i.id]: 'P' },
    })
    expect(t).toContain('Sofía (2.°)')
    expect(t).toContain(`${i.texto} → En proceso`)
    expect(t).toContain('Anexo 2')
  })
})

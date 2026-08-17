import { describe, it, expect } from 'vitest'
import {
  criterioVacio,
  estaGeneralizada,
  esNivelApoyoValido,
  etiquetaApoyo,
  indicadorSugerido,
  lineaBaseVacia,
  motivoDelIndicador,
  validarEvaluacionEspecial,
} from './evaluacionEspecial.js'
import {
  CODIGOS_INDICADOR,
  ESCALA_APOYOS,
  HABILIDADES_LINEA_BASE,
  SIN_OPORTUNIDAD,
} from '../constants/evaluacionEspecial.js'

describe('escala de apoyos', () => {
  it('va de 0 (independiente) a 6 (ayuda física total), sin huecos', () => {
    expect(ESCALA_APOYOS.map((e) => e.nivel)).toEqual([0, 1, 2, 3, 4, 5, 6])
    expect(ESCALA_APOYOS[0].etiqueta).toBe('Independiente')
    expect(ESCALA_APOYOS.at(-1).etiqueta).toBe('Ayuda física total')
  })

  it('«no hubo oportunidad» no es un nivel de la escala', () => {
    expect(esNivelApoyoValido(SIN_OPORTUNIDAD)).toBe(false)
    expect(etiquetaApoyo(SIN_OPORTUNIDAD)).toBe('No hubo oportunidad de observar')
  })
})

describe('generalización', () => {
  it('exige 2 ambientes Y 2 personas, no uno de los dos', () => {
    expect(estaGeneralizada({ contextos: 2, personas: 2 })).toBe(true)
    expect(estaGeneralizada({ contextos: 2, personas: 1 })).toBe(false)
    expect(estaGeneralizada({ contextos: 1, personas: 2 })).toBe(false)
    expect(estaGeneralizada({})).toBe(false)
  })
})

describe('indicadorSugerido', () => {
  it('sin logro es N.A.O.', () => {
    expect(indicadorSugerido({ logrado: false, nivelApoyo: 3 })).toBe('N.A.O.')
  })

  it('con cualquier apoyo es A.O.C.A.', () => {
    for (const nivel of [1, 2, 3, 4, 5, 6]) {
      expect(indicadorSugerido({ logrado: true, nivelApoyo: nivel })).toBe('A.O.C.A.')
    }
  })

  // La regla que el reglamento exige y que era imposible de aplicar en la app.
  it('independiente pero SIN generalizar es A.O.C.A., no A.O.S.A.', () => {
    expect(indicadorSugerido({ logrado: true, nivelApoyo: 0, contextos: 1, personas: 1 })).toBe(
      'A.O.C.A.',
    )
    expect(indicadorSugerido({ logrado: true, nivelApoyo: 0, contextos: 2, personas: 1 })).toBe(
      'A.O.C.A.',
    )
  })

  it('independiente y generalizado es A.O.S.A.', () => {
    expect(indicadorSugerido({ logrado: true, nivelApoyo: 0, contextos: 2, personas: 2 })).toBe(
      'A.O.S.A.',
    )
  })

  it('sin oportunidad de observar no sugiere ningún código', () => {
    expect(indicadorSugerido({ logrado: true, nivelApoyo: SIN_OPORTUNIDAD })).toBeNull()
    expect(indicadorSugerido({})).toBeNull()
  })

  it('siempre devuelve un código oficial o null', () => {
    for (const nivel of [...ESCALA_APOYOS.map((e) => e.nivel), SIN_OPORTUNIDAD]) {
      for (const logrado of [true, false]) {
        const r = indicadorSugerido({ logrado, nivelApoyo: nivel, contextos: 2, personas: 2 })
        expect(r === null || CODIGOS_INDICADOR.includes(r)).toBe(true)
      }
    }
  })
})

describe('motivoDelIndicador', () => {
  it('cuando falta generalizar, dice cuánto falta', () => {
    const m = motivoDelIndicador({ logrado: true, nivelApoyo: 0, contextos: 1, personas: 1 })
    expect(m).toMatch(/falta generalizar/i)
    expect(m).toContain('van 1 y 1')
  })

  it('cuando hay apoyo, nombra cuál', () => {
    expect(motivoDelIndicador({ logrado: true, nivelApoyo: 2 })).toMatch(/apoyo visual/i)
  })
})

describe('validarEvaluacionEspecial', () => {
  const criterio = (extra) => ({ ...criterioVacio(), criterio: 'Lava sus manos', ...extra })

  it('bloquea A.O.S.A. sin generalización', () => {
    const obs = validarEvaluacionEspecial({
      criterios: [criterio({ indicador: 'A.O.S.A.', contextos: 1, personas: 1 })],
    })
    const err = obs.filter((o) => o.tipo === 'error')
    expect(err).toHaveLength(1)
    expect(err[0].mensaje).toMatch(/A\.O\.S\.A\./)
  })

  it('acepta A.O.S.A. cuando está generalizado', () => {
    const obs = validarEvaluacionEspecial({
      lineaBase: [{ registro: 'algo' }],
      criterios: [criterio({ indicador: 'A.O.S.A.', contextos: 2, personas: 2 })],
    })
    expect(obs.filter((o) => o.tipo === 'error')).toHaveLength(0)
  })

  it('avisa si falta la línea de base, sin bloquear', () => {
    const obs = validarEvaluacionEspecial({ criterios: [] })
    expect(obs).toHaveLength(1)
    expect(obs[0].tipo).toBe('aviso')
    expect(obs[0].mensaje).toMatch(/línea de base/i)
  })

  it('avisa si A.O.C.A. dice «independiente» (no describe apoyo alguno)', () => {
    const obs = validarEvaluacionEspecial({
      lineaBase: [{ registro: 'x' }],
      criterios: [criterio({ indicador: 'A.O.C.A.', nivelApoyo: 0 })],
    })
    expect(obs.some((o) => o.tipo === 'aviso' && /cuál apoyo/i.test(o.mensaje))).toBe(true)
  })

  it('rechaza códigos que no son de Modalidad Directa', () => {
    // El error clásico: traer la escala numérica de Educación Regular.
    const obs = validarEvaluacionEspecial({
      lineaBase: [{ registro: 'x' }],
      criterios: [criterio({ indicador: '85' })],
    })
    expect(obs.some((o) => o.tipo === 'error' && /no es un indicador válido/i.test(o.mensaje))).toBe(
      true,
    )
  })

  it('ignora los criterios que aún están vacíos', () => {
    const obs = validarEvaluacionEspecial({
      lineaBase: [{ registro: 'x' }],
      criterios: [criterioVacio(), criterioVacio()],
    })
    expect(obs).toHaveLength(0)
  })
})

describe('estructuras vacías', () => {
  it('la línea de base trae las 10 habilidades con su pregunta', () => {
    const lb = lineaBaseVacia(HABILIDADES_LINEA_BASE)
    expect(lb).toHaveLength(10)
    expect(lb.every((l) => l.pregunta && l.registro === '')).toBe(true)
    expect(lb[0].habilidad).toBe('Comunicación')
  })

  it('el criterio vacío arranca sin oportunidad observada', () => {
    expect(criterioVacio().nivelApoyo).toBe(SIN_OPORTUNIDAD)
    expect(indicadorSugerido(criterioVacio())).toBeNull()
  })
})

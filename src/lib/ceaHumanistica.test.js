import { describe, expect, it } from 'vitest'
import {
  NUM_EMERGENTE_PRIMARIA,
  NUM_EMERGENTE_SECUNDARIA,
  esCeaHumanistica,
  filasHumanistica,
  ETAPAS_HUMANISTICA,
  holisticoBaseHumanistica,
  objetivoDeEtapa,
  moduloHumanistica,
  moduloSiguienteHumanistica,
  modulosHumanistica,
  nombreModuloHumanistica,
  planHumanistica,
  rotuloDocumento,
  temasDelModulo,
} from './ceaHumanistica.js'
import { MIF_PRIMARIA_EPJA, MODULOS_SECUNDARIA_EPJA } from './ceaHumanisticaDatos.js'
import { encabezadoDeNivel, formacionCEA } from '../constants/sep.js'
import { nombreDelNumero } from './ceaSemestral.js'
import { evaluarObjetivoHolistico, holisticoParaTemas } from './objetivoHolistico.js'

const APLICADOS = 'Aprendizajes Aplicados (3er. Año)'
const ELEMENTALES = 'Aprendizajes Elementales (1er. Año)'
const AVANZADOS = 'Aprendizajes Avanzados (2do. Año)'

describe('datos de los Planes y Programas EPJA 2023', () => {
  it('primaria: 12 MIF, 3 por semestre, y cada semestre suma 400 h con sus emergentes', () => {
    expect(MIF_PRIMARIA_EPJA.map((m) => m.n)).toEqual([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12])
    for (const etapa of [ELEMENTALES, AVANZADOS])
      for (const s of [1, 2]) {
        const filas = filasHumanistica({ etapa, semestreEtapa: s })
        expect(filas.filter((f) => f.tipo === 'integrado')).toHaveLength(3)
        expect(filas.reduce((a, f) => a + f.horas, 0)).toBe(400)
      }
  })

  it('cada MIF integra las cuatro áreas', () => {
    for (const m of MIF_PRIMARIA_EPJA)
      expect(Object.keys(m.contenidos).sort()).toEqual([
        'Ciencias Naturales',
        'Ciencias Sociales',
        'Comunicación y Lenguajes',
        'Matemática',
      ])
  })

  it('secundaria: las tres etapas tienen las cuatro áreas, cada una con su Módulo I', () => {
    expect(Object.keys(MODULOS_SECUNDARIA_EPJA)).toHaveLength(3)
    for (const areas of Object.values(MODULOS_SECUNDARIA_EPJA)) {
      expect(Object.keys(areas)).toHaveLength(4)
      for (const mods of Object.values(areas)) {
        expect(mods[0].n).toBe(1)
        expect(mods[0].unidades.length).toBeGreaterThan(0)
      }
    }
  })
})

describe('módulos que se pueden planificar', () => {
  it('secundaria: Módulo I, Módulo II y el emergente, con sus unidades', () => {
    const mods = modulosHumanistica('Matemática', APLICADOS)
    expect(mods.map((m) => m.num)).toEqual([1, 2, NUM_EMERGENTE_SECUNDARIA])
    expect(mods[0].titulo).toBe('Números racionales en la vida familiar y comunitaria')
    expect(mods[0].temas[1].titulo).toBe('Potenciación y radicación')
    expect(mods[0].temas[1].descripcion).toContain('Propiedades')
  })

  it('primaria: el área ve sus contenidos dentro de cada MIF', () => {
    const mods = modulosHumanistica('Matemática', AVANZADOS)
    expect(mods.map((m) => m.num)).toEqual([1, 2, 3, 4, 5, 6, NUM_EMERGENTE_PRIMARIA])
    expect(mods[0].mif).toBe(7)
    expect(mods[0].temas.map((t) => t.titulo)).toEqual([
      'Operaciones con fracciones',
      'Potenciación de números naturales',
    ])
  })

  it('el documento nombra el módulo como la norma', () => {
    expect(rotuloDocumento(moduloHumanistica('Matemática', ELEMENTALES, 1))).toBe(
      'MÓDULO INTEGRADO FUNDAMENTAL 1 · «La salud de la familia» (120 h)',
    )
    expect(rotuloDocumento(moduloHumanistica('Matemática', APLICADOS, 2))).toBe(
      'MÓDULO II · Expresiones algebraicas en la vida social y económica',
    )
    expect(rotuloDocumento(moduloHumanistica('Matemática', APLICADOS, 3))).toBe('MÓDULO EMERGENTE')
  })

  it('«Mis PDC» rotula módulos y MIF, no «PDC N»', () => {
    expect(nombreModuloHumanistica(APLICADOS, 2)).toBe('Módulo II')
    expect(nombreModuloHumanistica(AVANZADOS, 1)).toBe('MIF 7')
    expect(nombreDelNumero({ nivel: 'CEA', grado: ELEMENTALES, num_pdc: 4 })).toBe('MIF 4')
    expect(nombreDelNumero({ nivel: 'CEA', grado: APLICADOS, num_pdc: 9 })).toBe('Plan semestral')
    expect(esCeaHumanistica({ nivel: 'CEA', grado: 'Técnico Básico' })).toBe(false)
  })

  it('el siguiente: del I al II en secundaria; el MIF 3 pasa al segundo semestre', () => {
    expect(moduloSiguienteHumanistica({ grado: APLICADOS, trimestre: 2, num_pdc: 1 })).toEqual({
      trimestre: 2,
      num_pdc: 2,
    })
    expect(moduloSiguienteHumanistica({ grado: APLICADOS, trimestre: 2, num_pdc: 2 })).toBeNull()
    expect(moduloSiguienteHumanistica({ grado: ELEMENTALES, trimestre: 1, num_pdc: 3 })).toEqual({
      trimestre: 2,
      num_pdc: 4,
    })
    expect(moduloSiguienteHumanistica({ grado: ELEMENTALES, trimestre: 2, num_pdc: 6 })).toBeNull()
  })
})

describe('temas del módulo para el panel', () => {
  it('usa la fila del catálogo si existe y, si no, arma el tema con un id que no va a la base', () => {
    const modulo = moduloHumanistica('Matemática', APLICADOS, 1)
    const catalogo = [{ id: 'uuid-pot', titulo: 'POTENCIACIÓN Y RADICACIÓN', trimestre: 1 }]
    const temas = temasDelModulo(modulo, { area: 'Matemática', etapa: APLICADOS, catalogo })
    expect(temas).toHaveLength(3)
    expect(temas[1].id).toBe('uuid-pot')
    expect(temas[0].id).toContain('#')
    expect(temas.map((t) => t.semana_sugerida)).toEqual([1, 2, 3])
  })

  it('el emergente no trae temas: los escribe el facilitador', () => {
    const m = moduloHumanistica('Matemática', APLICADOS, NUM_EMERGENTE_SECUNDARIA)
    expect(temasDelModulo(m, { area: 'Matemática', etapa: APLICADOS })).toEqual([])
  })
})

describe('plan semestral humanístico', () => {
  it('secundaria: el par de áreas del art. 45, dos módulos por área, en dos mitades', () => {
    const plan = planHumanistica({ etapa: APLICADOS, semestre: 1, par: 'cyl-cs' })
    expect(plan.map((f) => f.area)).toEqual([
      'Comunicación y Lenguajes',
      'Comunicación y Lenguajes',
      'Ciencias Sociales',
      'Ciencias Sociales',
    ])
    // Sociales de Aplicados trae un solo módulo: el otro es emergente.
    expect(plan[3].tipo).toBe('emergente')
    expect(plan[3].objetivo).toBe('')
    expect(plan[0].tiempo).toBe(plan[2].tiempo)
    expect(plan[0].tiempo).not.toBe(plan[1].tiempo)
    expect(plan[0].criterios.decidir).not.toBe('')
  })

  it('primaria: los MIF duran según sus horas y llevan los contenidos de las cuatro áreas', () => {
    const plan = planHumanistica({ etapa: ELEMENTALES, semestre: 1, semestreEtapa: 1 })
    expect(plan.map((f) => f.horas)).toEqual([120, 120, 120, 40])
    expect(plan[0].contenidos).toHaveLength(4)
    expect(plan[0].unidades[0]).toBe('Alimentación saludable')
    expect(plan[0].tiempo).toMatch(/^9 de febrero al /)
    expect(plan.at(-1).tiempo).toMatch(/29 de junio$/)
  })
})

describe('objetivos y criterios desde la etapa', () => {
  const COMPLEMENTARIOS = 'Aprendizajes Complementarios (4to. Año)'

  it('cada etapa de secundaria escribe su propio objetivo, no el mismo genérico', () => {
    const [a] = filasHumanistica({ etapa: APLICADOS, par: 'mat-cn' })
    const [c] = filasHumanistica({ etapa: COMPLEMENTARIOS, par: 'mat-cn' })
    expect(a.objetivo).toMatch(/^Valoramos nuestra historia propia/)
    expect(c.objetivo).toMatch(/^Fortalecemos los principios, los valores sociocomunitarios/)
    expect(c.criterios.decidir).toContain('postura crítica')
    expect(a.criterios.ser).not.toBe(c.criterios.ser)
  })

  it('el objetivo del PDC de un módulo nombra los temas elegidos y conserva las 4 dimensiones', () => {
    const base = holisticoBaseHumanistica(APLICADOS, 'Matemática')
    const r = holisticoParaTemas(base, ['Operaciones algebraicas', 'Fracciones algebraicas'])
    expect(r).toContain('comprendiendo las operaciones algebraicas y las fracciones algebraicas,')
    expect(r).not.toContain('los contenidos del módulo')
    expect(r).toContain('mediante la aplicación del cálculo')
    expect(
      evaluarObjetivoHolistico(r, { temas: ['Operaciones algebraicas'], conDecidir: true }).dimensionesCount,
    ).toBe(4)
  })

  it('en todas las etapas y áreas el objetivo tiene Ser, Saber, Hacer y Decidir', () => {
    const AREAS = [
      'Matemática',
      'Ciencias Naturales',
      'Comunicación y Lenguajes',
      'Ciencias Sociales',
    ]
    for (const etapa of Object.keys(ETAPAS_HUMANISTICA))
      for (const area of AREAS) {
        const r = holisticoParaTemas(holisticoBaseHumanistica(etapa, area), ['Tema elegido'])
        const { dimensiones } = evaluarObjetivoHolistico(r, { temas: ['Tema elegido'], conDecidir: true })
        expect({ etapa, area, ...dimensiones }).toEqual({
          etapa,
          area,
          ser: true,
          saber: true,
          hacer: true,
          decidir: true,
        })
      }
    for (const f of [
      ...filasHumanistica({ etapa: ELEMENTALES, semestreEtapa: 1 }),
      ...filasHumanistica({ etapa: APLICADOS, par: 'cyl-cs' }),
    ].filter((x) => x.tipo !== 'emergente'))
      expect(evaluarObjetivoHolistico(f.objetivo, { conDecidir: true }).dimensionesCount).toBe(4)
  })

  it('el objetivo de la etapa va tal cual está en los Planes y Programas', () => {
    expect(objetivoDeEtapa('Aprendizajes Especializados (5to. Año)')).toMatch(
      /^Promovemos la convivencia armónica con la Madre Tierra y el Cosmos/,
    )
    expect(objetivoDeEtapa(ELEMENTALES)).toBe(objetivoDeEtapa(AVANZADOS))
  })
})

describe('encabezado del documento de CEA', () => {
  it('la humanística ya no dice «Técnica Tecnológica Productiva»', () => {
    expect(encabezadoDeNivel('CEA', APLICADOS)).toBe(
      'PLANIFICACIÓN MODULAR · EDUCACIÓN SECUNDARIA DE PERSONAS JÓVENES Y ADULTAS',
    )
    expect(formacionCEA(ELEMENTALES)).toBe('EDUCACIÓN PRIMARIA DE PERSONAS JÓVENES Y ADULTAS')
    expect(encabezadoDeNivel('CEA', 'Técnico Básico')).toContain('TÉCNICA TECNOLÓGICA')
    expect(encabezadoDeNivel('Primaria', '3°')).toBe('EDUCACIÓN PRIMARIA COMUNITARIA VOCACIONAL')
  })
})

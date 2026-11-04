import { describe, expect, it } from 'vitest'
import {
  esCeaTecnica,
  esPlanSemestral,
  filaDelModulo,
  moduloSiguiente,
  modulosDeEtapa,
  nombreDelNumero,
  planDelSemestre,
  romanoDelModulo,
  textoSemestre,
  tiemposDelSemestre,
} from './ceaSemestral.js'

const mod = (titulo, trimestre, semana, descripcion = '• 1. TEMA UNO\n• 2. TEMA DOS') => ({
  titulo,
  trimestre,
  semana_sugerida: semana,
  descripcion,
})

describe('CEA técnico: semestre y módulo', () => {
  it('reconoce sólo la formación técnica (la humanística va por años)', () => {
    expect(esCeaTecnica({ nivel: 'CEA', grado: 'Técnico Auxiliar' })).toBe(true)
    expect(esCeaTecnica({ nivel: 'CEA', grado: 'Aprendizajes Aplicados (3er. Año)' })).toBe(false)
    expect(esCeaTecnica({ nivel: 'BTH', grado: 'Técnico Básico' })).toBe(false)
  })

  it('numera los módulos de I a XX a lo largo de los cuatro semestres', () => {
    expect(romanoDelModulo('Técnico Básico', 1)).toBe('I')
    expect(romanoDelModulo('Técnico Auxiliar', 5)).toBe('X')
    expect(romanoDelModulo('Técnico Medio I', 5)).toBe('XV')
    expect(romanoDelModulo('Técnico Medio II', 5)).toBe('XX')
  })

  it('ordena los módulos como el catálogo y descarta el sexto sin desglose', () => {
    const lista = modulosDeEtapa([
      mod('C', 2, 3),
      mod('A', 1, 1),
      mod('SOBRA II', 3, 3, ''),
      mod('B', 1, 2),
      mod('D', 2, 4),
      mod('E', 3, 1),
    ])
    expect(lista.map((m) => m.contenido.titulo)).toEqual(['A', 'B', 'C', 'D', 'E'])
    expect(lista.map((m) => m.pos)).toEqual([1, 2, 3, 4, 5])
  })

  it('del 5.º módulo se pasa al 1.º del otro semestre; del 2.º semestre no hay más', () => {
    expect(moduloSiguiente({ trimestre: 1, num_pdc: 3 })).toEqual({ trimestre: 1, num_pdc: 4 })
    expect(moduloSiguiente({ trimestre: 1, num_pdc: 5 })).toEqual({ trimestre: 2, num_pdc: 1 })
    expect(moduloSiguiente({ trimestre: 2, num_pdc: 5 })).toBeNull()
  })

  it('nombra el número según el plan', () => {
    expect(nombreDelNumero({ nivel: 'CEA', grado: 'Técnico Básico', num_pdc: 3 })).toBe('Módulo 3')
    expect(nombreDelNumero({ nivel: 'CEA', grado: 'Técnico Básico', num_pdc: 9 })).toBe(
      'Plan semestral',
    )
    expect(nombreDelNumero({ nivel: 'Primaria', grado: '4°', num_pdc: 2 })).toBe('PDC 2')
    expect(esPlanSemestral({ nivel: 'CEA', num_pdc: 9 })).toBe(true)
  })

  it('el semestre de la gestión va escrito como lo pide el documento', () => {
    expect(textoSemestre(2, 2026)).toBe('Segundo Semestre / 2026')
  })
})

describe('el plan del semestre', () => {
  it('reparte el desarrollo curricular en cinco tramos, uno por módulo', () => {
    const t = tiemposDelSemestre(1)
    expect(t).toHaveLength(5)
    expect(t[0]).toMatch(/^9 de febrero al/)
    expect(t[4]).toMatch(/al 29 de junio$/)
  })

  it('cada módulo con sus unidades, objetivo, producto y criterios en las 4 dimensiones', () => {
    const [m] = modulosDeEtapa([mod('NUTRICIÓN Y DIETÉTICA I', 1, 1)])
    const f = filaDelModulo('Técnico Auxiliar', m, 'febrero')
    expect(f.romano).toBe('VI')
    expect(f.unidades).toEqual(['Tema uno', 'Tema dos'])
    expect(f.objetivo).toMatch(/tema uno y tema dos/)
    for (const d of ['ser', 'saber', 'hacer', 'decidir']) expect(f.criterios[d]).toBeTruthy()
    // Auxiliar «implementa» (Lineamientos §5.17.3), no «ejecuta».
    expect(f.criterios.hacer).toMatch(/^Implementa/)
  })

  it('el emergente trae las unidades que sugiere la malla SEP, sin «Otros»', () => {
    // Electricidad Industrial, Técnico Básico, Módulo V (Planes y Programas
    // Técnica EPJA 2023).
    const [m] = modulosDeEtapa([
      mod(
        'EMERGENTE',
        3,
        1,
        '• 1. DISEÑO MECÁNICO ASISTIDO POR COMPUTADORA\n• 2. RESISTENCIA DE LOS MATERIALES\n• 3. OTROS',
      ),
    ])
    const f = filaDelModulo('Técnico Básico', m)
    expect(f.tipo).toBe('emergente')
    expect(f.unidades).toHaveLength(2)
    expect(f.unidades.join(' ')).not.toMatch(/otros/i)
    expect(f.objetivo).toMatch(/resistencia de los materiales/i)
    expect(f.objetivo).not.toMatch(/de emergente/i)
    expect(f.producto).toBeTruthy()
    for (const d of ['ser', 'saber', 'hacer', 'decidir']) expect(f.criterios[d]).toBeTruthy()
    expect(f.aviso).toMatch(/comunidad/)
  })

  it('el emergente sin sugerencias sale en blanco: lo definen el centro y la comunidad', () => {
    const [m] = modulosDeEtapa([mod('MÓDULO EMERGENTE', 3, 3, '')])
    const f = filaDelModulo('Técnico Básico', m)
    expect(f.tipo).toBe('emergente')
    expect(f.objetivo).toBe('')
    expect(f.aviso).toMatch(/comunidad/)
  })

  it('arma las cinco filas con su tiempo', () => {
    const modulos = modulosDeEtapa([1, 2, 3, 4, 5].map((i) => mod(`M${i}`, 1, i)))
    const plan = planDelSemestre({ etapa: 'Técnico Medio II', semestre: 2, modulos })
    expect(plan.map((f) => f.romano)).toEqual(['XVI', 'XVII', 'XVIII', 'XIX', 'XX'])
    expect(plan.every((f) => f.tiempo)).toBe(true)
  })
})

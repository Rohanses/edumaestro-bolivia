import { describe, it, expect } from 'vitest'
import {
  holisticoParaTemas,
  componerHolisticoConTema,
  evaluarObjetivoHolistico,
} from './objetivoHolistico.js'

// Holístico real del catálogo (Secundaria · Matemática · 1° · T1)
const BASE_MAT =
  'Desarrollamos el pensamiento lógico y los valores de responsabilidad, comprendiendo los conjuntos numéricos, los números naturales y enteros, la divisibilidad con el MCM y el MCD, y la potenciación y radicación, mediante la resolución práctica de problemas del contexto productivo, para tomar decisiones fundamentadas con sentido crítico en la comunidad.'

describe('holisticoParaTemas — el borrador nombra SOLO los temas del plan', () => {
  it('con 1 tema recorta la enumeración trimestral a ese tema', () => {
    const r = holisticoParaTemas(BASE_MAT, ['El plano cartesiano y los pares ordenados'])
    expect(r).toContain('comprendiendo el plano cartesiano y los pares ordenados,')
    expect(r).not.toContain('divisibilidad')
    expect(r).not.toContain('potenciación')
    // conserva apertura (Ser) y cierre (Hacer + Decidir)
    expect(r).toMatch(/^Desarrollamos el pensamiento lógico/)
    expect(r).toContain('mediante la resolución práctica')
    expect(r).toContain('para tomar decisiones')
  })

  it('con varios temas los enumera con comas e "y"', () => {
    const r = holisticoParaTemas(BASE_MAT, [
      'Los números enteros (Z)',
      'Divisibilidad: múltiplos, divisores, MCM y MCD',
      'Potenciación y radicación',
    ])
    expect(r).toContain(
      'comprendiendo los números enteros (Z), divisibilidad: múltiplos, divisores, MCM y MCD y potenciación y radicación,',
    )
  })

  it('el resultado pasa el checklist de la app (persona, evaluable, temas, 3 dimensiones)', () => {
    const temas = ['Geometría plana: rectas, segmentos y ángulos']
    const r = holisticoParaTemas(BASE_MAT, temas)
    const ev = evaluarObjetivoHolistico(r, { temas })
    const regla = (id) => ev.reglas.find((x) => x.id === id).estado
    expect(regla('persona')).toBe('ok')
    expect(regla('evaluable')).toBe('ok')
    expect(regla('tema')).toBe('ok')
    expect(ev.dimensionesCount).toBe(3)
    expect(regla('dimensiones')).toBe('ok')
  })

  it('respeta siglas y nombres propios al bajar la inicial del título', () => {
    const r = holisticoParaTemas(BASE_MAT, [
      'Laboratorio matemático: GeoGebra y juegos de razonamiento',
    ])
    expect(r).toContain('comprendiendo laboratorio matemático: GeoGebra y juegos')
  })

  it('sin estructura reconocible cae al anexado clásico', () => {
    const libre = 'Fortalecemos nuestros valores para vivir bien en comunidad.'
    const r = holisticoParaTemas(libre, ['El plano cartesiano y los pares ordenados'])
    expect(r).toBe(componerHolisticoConTema(libre, ['El plano cartesiano y los pares ordenados']))
    expect(r).toContain('a partir del contenido «El plano cartesiano')
  })

  it('sin temas o sin base devuelve lo mismo que el anexado clásico', () => {
    expect(holisticoParaTemas(BASE_MAT, [])).toBe(componerHolisticoConTema(BASE_MAT, []))
    expect(holisticoParaTemas('', ['Tema'])).toBe(componerHolisticoConTema('', ['Tema']))
  })
})

describe('dimensiones del objetivo holístico', () => {
  // RM 0001/2026, Art. 29 II: en Regular se evalúan Ser · Saber · Hacer. El
  // Decidir no se pide ni se cuenta; sí en EPJA (CEA), con su propia norma.
  const texto = 'Fortalecemos el respeto analizando los números y aplicando lo aprendido para la comunidad.'

  it('en Regular pide tres dimensiones y nunca nombra Decidir', () => {
    const ev = evaluarObjetivoHolistico(texto)
    const regla = ev.reglas.find((r) => r.id === 'dimensiones')
    expect(Object.keys(ev.dimensiones)).toEqual(['ser', 'saber', 'hacer'])
    expect(regla.etiqueta).toBe('Integra las 3 dimensiones (3/3)')
    expect(regla.estado).toBe('ok')
    expect(JSON.stringify(ev.reglas)).not.toMatch(/decidir/i)
  })

  it('en CEA sigue pidiendo las cuatro', () => {
    const ev = evaluarObjetivoHolistico('Fortalecemos el respeto analizando los números.', { conDecidir: true })
    const regla = ev.reglas.find((r) => r.id === 'dimensiones')
    expect(Object.keys(ev.dimensiones)).toContain('decidir')
    expect(regla.ayuda).toMatch(/Ser, Saber, Hacer y Decidir/)
  })
})

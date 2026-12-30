import { describe, expect, it } from 'vitest'
import {
  FENOMENOS,
  MARCA_UNIDAD,
  agregarUnidadIntegrada,
  claveDeArea,
  puedeLlevarUnidad,
  unidadesParaPdc,
} from './unidadIntegrada.js'

const area = (nombre) => ({
  area: nombre,
  semanas: [
    { secuencia: { produccion: { texto: 'Resuelven la guía.' } } },
    { secuencia: { produccion: { texto: '' } } },
  ],
})

describe('unidad integrada del trimestre', () => {
  it('cada fenómeno junta al menos tres áreas, porque integrar es más de una', () => {
    for (const f of FENOMENOS) expect(Object.keys(f.aportes).length).toBeGreaterThanOrEqual(3)
  })

  it('Educación Física no se confunde con Física', () => {
    expect(claveDeArea('Educación Física y Deportes')).toBeNull()
    expect(claveDeArea('Física')).toBe('fisica')
  })

  it('sólo en Secundaria, y primero los fenómenos que cubren más áreas del PDC', () => {
    expect(unidadesParaPdc([area('Física')], { nivel: 'Primaria' })).toEqual([])
    const l = unidadesParaPdc([area('Física'), area('Química'), area('Matemática')], {
      nivel: 'Secundaria',
    })
    expect(l[0].aportes.fisica && l[0].aportes.quimica && l[0].aportes.matematica).toBeTruthy()
  })

  it('va en la Producción de la primera semana, una sola vez, y nunca como PSP', () => {
    const a = agregarUnidadIntegrada(area('Química'), { fenomenoId: 'agua' })
    const t = a.semanas[0].secuencia.produccion.texto
    expect(t).toMatch(/^Resuelven la guía\.\n/)
    expect(t).toContain(MARCA_UNIDAD)
    expect(t).toContain('pH')
    expect(t).not.toMatch(/PSP|socioproductivo/i)
    expect(a.semanas[1].secuencia.produccion.texto).toBe('')
    expect(puedeLlevarUnidad(a)).toBe(false)
    expect(agregarUnidadIntegrada(a, { fenomenoId: 'agua' })).toBe(a)
  })

  it('un área sin aporte en ese fenómeno queda igual', () => {
    const a = area('Artes Plásticas y Visuales')
    expect(agregarUnidadIntegrada(a, { fenomenoId: 'agua' })).toBe(a)
  })

  it('el texto cabe en el PDF (WinAnsi)', () => {
    expect(JSON.stringify(FENOMENOS)).not.toMatch(/[^\t\n -\u00ff]/)
  })
})

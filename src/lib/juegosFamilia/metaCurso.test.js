import { describe, expect, it } from 'vitest'
import { proximaMeta, textoMeta, tieneMedallas } from './metaCurso.js'

describe('meta del curso por temas con medalla', () => {
  it('la próxima meta siempre queda por delante, y la de 50 existe', () => {
    expect(proximaMeta(0)).toBe(10)
    expect(proximaMeta(10)).toBe(25)
    expect(proximaMeta(30)).toBe(50)
    expect(proximaMeta(499)).toBe(500)
    expect(proximaMeta(500)).toBe(750)
    for (let n = 0; n < 2000; n += 7) expect(proximaMeta(n)).toBeGreaterThan(n)
  })

  it('sin la migración (sin medallas) o con menos de 3 niños, no hay meta por medallas', () => {
    expect(tieneMedallas(null)).toBe(false)
    expect(tieneMedallas({ ninos: 14, monedas: 1240 })).toBe(false)
    expect(tieneMedallas({ ninos: 2, pocos: true, medallas: 3 })).toBe(false)
    expect(tieneMedallas({ ninos: 14, medallas: 0 })).toBe(true)
  })

  it('habla del curso como equipo: sin primeros ni últimos', () => {
    const t = textoMeta(
      { ninos: 14, medallas: 37, con_medalla: 9, dias_reto: 40 },
      { enReto: true },
    )
    expect(t.meta).toBe(50)
    expect(t.faltan).toBe(13)
    const todo = t.lineas.join(' ')
    expect(todo).toContain('Faltan 13 temas para llegar a 50 entre todos.')
    expect(todo).toContain('9 de 14 niños ya aportaron')
    expect(todo).toContain('40 días hechos')
    expect(todo).not.toMatch(/primer lugar|último|ranking|puesto/i)
  })

  it('fuera del reto no menciona los días del reto', () => {
    const t = textoMeta({ ninos: 5, medallas: 0, con_medalla: 0, dias_reto: 4 })
    expect(t.lineas.join(' ')).not.toContain('reto')
    expect(t.lineas.join(' ')).toContain('La primera medalla del curso puede ser la tuya.')
  })
})

import { describe, expect, it } from 'vitest'
import { APRENDIZAJES } from './familiaAprendizajesIndice.js'
import { ESCALONES_GUIA, PIE, REGLAS, guiaPrimaria, guiaSecundaria } from './guiaFamilia.js'

const cargar = async (g) => (await import(`./familiaAprendizajes/primaria-${g}.js`)).ACTIVIDADES

describe('guía para la familia', () => {
  it('la hoja general es corta: 5 reglas y los 3 escalones con las palabras de la Estrategia', () => {
    expect(REGLAS).toHaveLength(5)
    expect(ESCALONES_GUIA.map((e) => e.estrategia)).toEqual(['No logrado', 'En proceso', 'Logrado'])
  })

  it('dice que no es un documento oficial del Ministerio', () => {
    expect(PIE).toContain('no es un documento oficial del Ministerio')
  })

  for (const g of [1, 2, 3, 4, 5, 6])
    it(`${g}.° de Primaria: los aprendizajes del Anexo 1, cada uno con su actividad en casa`, async () => {
      const act = await cargar(g)
      const guia = guiaPrimaria(g, (id, n) => act[id]?.[n] ?? null)
      const delAnexo = APRENDIZAJES.filter((a) => a.nivel === 'Primaria' && a.grado === g)
      const enGuia = guia.areas.flatMap((x) => x.aprendizajes)
      expect(enGuia.map((a) => a.id)).toEqual(delAnexo.map((a) => a.id))
      expect(guia.areas.map((x) => x.area)).toEqual(['mat', 'cyl'])
      for (const a of enGuia) {
        expect(a.enCasa?.titulo, a.id).toBeTruthy()
        expect(a.logro, a.id).toBeTruthy()
      }
    })

  it('sin las actividades cargadas, igual muestra los aprendizajes', () => {
    const guia = guiaPrimaria(3, () => null)
    expect(guia.areas[0].aprendizajes).toHaveLength(6)
    expect(guia.areas[0].aprendizajes[0].enCasa).toBeNull()
  })

  it('Secundaria: las 5 capacidades, no una lista inventada por año', () => {
    const guia = guiaSecundaria(4)
    const caps = guia.areas[0].aprendizajes
    expect(caps).toHaveLength(5)
    expect(caps.map((c) => c.id)).toEqual(['sec-lec', 'sec-log', 'sec-esc', 'sec-ora', 'sec-ind'])
    for (const c of caps) expect(c.enCasa?.titulo).toBeTruthy()
  })
})

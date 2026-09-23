import { describe, it, expect } from 'vitest'
import { clasesDelPeriodo, rotuloDeClase } from './clasesDelMes.js'
import { planDelTrimestre } from './cuadernoPDC.js'

const curso = { level: 'Primaria', grade: '5', parallel: 'A' }
const T3 = { inicio: '2026-09-01', fin: '2026-12-02' }
const area = 'Educación Física y Deportes'

const pdc = (num, tema) => ({
  id: `p${num}`,
  nivel: 'Primaria',
  grado: '5°',
  trimestre: 3,
  num_pdc: num,
  created_at: `2026-09-0${num}`,
  pdc_areas: [
    {
      area,
      objetivoAprendizaje: 'Desarrollamos habilidades del voleibol en juegos cooperativos.',
      criterios: { ser: ['Coopera'], saber: ['Reconoce las reglas'], hacer: ['Ejecuta el voleo'] },
      semanas: [1, 2, 3, 4].map((s) => ({ contenido: `${tema} ${s}`, momentos: `Practicamos ${tema} en parejas, semana ${s}.` })),
    },
  ],
})

// Doce clases: una por semana, como el usuario (2 periodos por semana).
const fechas = Array.from({ length: 12 }, (_, i) => `2026-09-${String(i + 1).padStart(2, '0')}`)
const plan = planDelTrimestre({
  pdcs: [pdc(1, 'Voleibol: el voleo'), pdc(2, 'Voleibol: el saque'), pdc(3, 'Voleibol: el partido')],
  curso,
  periodoId: 'trimestre-3',
  rango: T3,
  fechas,
  area,
})

describe('el cronograma diario que sale del PDC mensual', () => {
  const clases = clasesDelPeriodo({ plan, fechas, curso, area })

  it('una ficha por clase, con el tema de la semana que le toca', () => {
    expect(clases).toHaveLength(12)
    expect(clases[0]).toMatchObject({ numero: 1, fecha: fechas[0], num: 1, semana: 1 })
    expect(clases[0].tema).toContain('Voleibol: el voleo')
    expect(clases[4]).toMatchObject({ num: 2, semana: 1 })
    expect(rotuloDeClase(clases[4])).toBe('PDC 2 · semana 1')
  })

  it('cada clase trae lo que se evalúa ese día: cuerpo, cuaderno y actitud', () => {
    for (const clase of clases) {
      expect(clase.productos).toHaveLength(3)
      expect(clase.productos.map((p) => p.dimension)).toEqual(['hacer', 'saber', 'ser'])
    }
  })

  it('las cuatro clases de un mismo PDC no evalúan siempre lo mismo', () => {
    const delMes = clases.slice(0, 4).map((c) => c.productos[0].id)
    expect(new Set(delMes).size).toBeGreaterThan(1)
  })

  it('sin fechas no hay cronograma, y sin PDC la ficha lo dice', () => {
    expect(clasesDelPeriodo({ plan, fechas: [], curso, area })).toEqual([])
    expect(rotuloDeClase({})).toBe('Sin PDC conectado')
  })
})

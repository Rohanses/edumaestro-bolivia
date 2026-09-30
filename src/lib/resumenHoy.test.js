import { describe, expect, it } from 'vitest'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { armarResumenHoy, hoySegunResumen } from './resumenHoy.js'

const curso = (id, label, dias) => ({
  id,
  label,
  students: [{ name: 'APAZA ANA' }, { name: 'BLANCO LUIS' }],
  dias,
})
const c5 = curso('c5', '5° A', [4])
const c6 = curso('c6', '6° B', [4])
const jueves = new Date(2026, 9, 1, 8, 30) // jueves 1 de octubre, 08:30
const resumen = armarResumenHoy({
  grupos: [c5, c6],
  fechasDe: (g) => (g.id === 'c5' ? ['2026-09-24', '2026-10-01', '2026-10-08'] : ['2026-10-08']),
  diasPorCurso: { c5: [4], c6: [4] },
  horasPorCurso: { c5: { 4: { inicio: '08:00', fin: '09:20' } } },
  marcas: { c5: { '2026-10-01': { [claveEstudiante(c5.students[0], c5)]: 'A' } } },
  ausencias: {
    c5: {
      [claveEstudiante(c5.students[1], c5)]: { desde: '2026-09-28', hasta: '2026-10-10' },
    },
  },
  claveDe: claveEstudiante,
  ahora: jueves,
})

describe('lo de hoy en Inicio', () => {
  it('guarda cursos, fechas que vienen y cuentas, sin nombres de estudiantes', () => {
    expect(resumen.cursos[0]).toMatchObject({
      id: 'c5',
      total: 2,
      fechas: ['2026-10-01', '2026-10-08'],
      lista: 1,
      ausentes: 1,
    })
    expect(JSON.stringify(resumen)).not.toMatch(/APAZA|BLANCO/)
  })

  it('muestra sólo los cursos que tienen clase hoy según el calendario, con su hora', () => {
    const { items, proxima } = hoySegunResumen(resumen, jueves)
    expect(items.map((x) => [x.curso.label, x.estado])).toEqual([['5° A', 'en-curso']])
    expect(proxima).toBeNull()
  })

  it('sin clases hoy, dice la próxima; con un resumen de otro día no inventa cuentas', () => {
    const viernes = new Date(2026, 9, 2, 8, 0)
    const r = hoySegunResumen(resumen, viernes)
    expect(r.items).toEqual([])
    expect(r.proxima).toMatchObject({ fecha: '2026-10-08' })
    const otroJueves = new Date(2026, 9, 8, 8, 30)
    expect(hoySegunResumen(resumen, otroJueves).items[0].curso.lista).toBe(0)
  })

  it('sin resumen no muestra nada', () => {
    expect(hoySegunResumen(null)).toBeNull()
  })
})

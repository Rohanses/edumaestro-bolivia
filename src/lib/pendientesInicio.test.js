import { describe, expect, it } from 'vitest'
import { armarPendientes, esperaEnPalabras, semanaDelResumen } from './pendientesInicio.js'

const grupos = [
  { id: 'a', label: '3° A' },
  { id: 'b', label: '4° B' },
]

describe('pendientes para Inicio', () => {
  it('junta las tareas por curso y no guarda nombres de estudiantes', () => {
    const avisos = [
      { tipo: 'tareas', cursoId: 'a', texto: 'Luis Apaza (3° A): 2 semanas de tareas sin anotar.' },
      { tipo: 'tareas', cursoId: 'a', texto: 'Ana Condori (3° A): 1 semana de tareas sin anotar.' },
      { tipo: 'lista', cursoId: 'b', fecha: '2026-11-20', texto: '4° B: la lista del 20/11 está sin pasar.' },
    ]
    const p = armarPendientes(avisos, grupos)
    expect(p).toHaveLength(2)
    expect(p[0].tipo).toBe('lista')
    expect(p[1].texto).toBe('3° A: 2 estudiantes ausentes con tareas sin anotar.')
    expect(JSON.stringify(p)).not.toMatch(/Luis|Ana/)
  })

  it('ordena como el Cuaderno: calendario, PDC, lista, tareas, cierre', () => {
    const p = armarPendientes(
      [
        { tipo: 'confirmar', texto: 'x' },
        { tipo: 'lista', cursoId: 'a', texto: 'y' },
        { tipo: 'pdc', cursoId: 'a', texto: 'z' },
      ],
      grupos,
    )
    expect(p.map((x) => x.tipo)).toEqual(['pdc', 'lista', 'confirmar'])
  })
})

describe('horario de la semana', () => {
  it('agrupa por día de lunes a domingo y ordena por hora', () => {
    const resumen = {
      cursos: [
        { id: 'a', label: '3° A', dias: [1, 3], horas: { 1: { inicio: '10:00', fin: '11:20' }, 3: { inicio: '08:00' } } },
        { id: 'b', label: '4° B', dias: [1], horas: { 1: { inicio: '08:00', fin: '09:20' } } },
      ],
    }
    const s = semanaDelResumen(resumen)
    expect(s.map((d) => d.nombre)).toEqual(['Lun', 'Mié'])
    expect(s[0].clases.map((c) => c.label)).toEqual(['4° B', '3° A'])
  })

  it('sin cuaderno no hay horario', () => {
    expect(semanaDelResumen(null)).toEqual([])
  })
})

describe('esperaEnPalabras', () => {
  it('dice cuánto queda de la clase de ahora y cuánto falta para la de la tarde', () => {
    expect(esperaEnPalabras('en-curso', { inicio: '10:00', fin: '11:00' }, 635)).toBe('Faltan 25 min para que termine')
    expect(esperaEnPalabras('siguiente', { inicio: '14:30' }, 635)).toBe('En 3 h 55 min')
    expect(esperaEnPalabras('siguiente', { inicio: '11:00' }, 635)).toBe('Empieza en 25 min')
    expect(esperaEnPalabras('terminada', { inicio: '08:00', fin: '09:00' }, 635)).toBe('')
  })
})

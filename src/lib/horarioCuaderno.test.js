import { describe, it, expect } from 'vitest'
import {
  aMinutos,
  avisoCarga,
  bloquesDeCurso,
  minutosDeHoraPedagogica,
  periodosDeBloque,
  periodosSemana,
  rejillaHorario,
} from './horarioCuaderno.js'

describe('la hora pedagógica', () => {
  it('dura 40 minutos, y 35 en el turno de la noche (RM 0001/2026, Art. 7)', () => {
    expect(minutosDeHoraPedagogica('MAÑANA')).toBe(40)
    expect(minutosDeHoraPedagogica('NOCHE')).toBe(35)
    expect(minutosDeHoraPedagogica('Nocturno')).toBe(35)
    expect(minutosDeHoraPedagogica()).toBe(40)
  })

  it('cuenta los periodos de un bloque redondeando: el recreo no parte una hora', () => {
    expect(periodosDeBloque({ inicio: '08:00', fin: '09:20' })).toBe(2)
    expect(periodosDeBloque({ inicio: '08:00', fin: '09:30' })).toBe(2)
    expect(periodosDeBloque({ inicio: '08:00', fin: '08:40' })).toBe(1)
    expect(periodosDeBloque({ inicio: '07:30', fin: '10:00' })).toBe(4)
    expect(periodosDeBloque({ inicio: '19:00', fin: '20:10' }, 35)).toBe(2)
  })

  it('no inventa horas: lo que está mal escrito o al revés no suma', () => {
    expect(aMinutos('8:00')).toBe(480)
    expect(aMinutos('25:00')).toBeNull()
    expect(aMinutos('ocho')).toBeNull()
    expect(periodosDeBloque({ inicio: '09:00', fin: '08:00' })).toBe(0)
    expect(periodosDeBloque({ inicio: '', fin: '' })).toBe(0)
  })
})

describe('el horario de un curso', () => {
  const horas = { 1: { inicio: '08:00', fin: '09:20' }, 4: { inicio: '10:00', fin: '10:40' } }

  it('ordena de lunes a domingo y cuenta los periodos de la semana', () => {
    const bloques = bloquesDeCurso({ dias: [4, 1], horas, turno: 'MAÑANA' })
    expect(bloques.map((b) => b.dia)).toEqual([1, 4])
    expect(periodosSemana(bloques)).toBe(3)
  })

  it('un día sin hora escrita sigue contando como día de clase, con 0 periodos', () => {
    const bloques = bloquesDeCurso({ dias: [1, 3], horas })
    expect(bloques).toHaveLength(2)
    expect(bloques[1]).toMatchObject({ dia: 3, inicio: '', fin: '', periodos: 0 })
    expect(periodosSemana(bloques)).toBe(2)
  })

  it('avisa sólo cuando hay con qué comparar', () => {
    expect(avisoCarga({ periodos: 3, oficial: 4 })).toMatchObject({ diferencia: -1, faltan: true })
    expect(avisoCarga({ periodos: 5, oficial: 4 })).toMatchObject({ diferencia: 1, faltan: false })
    expect(avisoCarga({ periodos: 4, oficial: 4 })).toBeNull()
    expect(avisoCarga({ periodos: 0, oficial: 4 })).toBeNull()
    expect(avisoCarga({ periodos: 3, oficial: null })).toBeNull()
  })
})

describe('la rejilla semanal que se imprime', () => {
  it('una fila por franja y una columna por día, con los cursos en su celda', () => {
    const rej = rejillaHorario([
      { label: '4° A', bloques: bloquesDeCurso({ dias: [1], horas: { 1: { inicio: '08:00', fin: '09:20' } } }) },
      { label: '4° B', bloques: bloquesDeCurso({ dias: [1, 3], horas: { 1: { inicio: '09:20', fin: '10:00' }, 3: { inicio: '08:00', fin: '09:20' } } }) },
    ])
    expect(rej.dias).toEqual([1, 3])
    expect(rej.filas.map((f) => f.inicio)).toEqual(['08:00', '09:20'])
    expect(rej.filas[0].porDia[1]).toBe('4° A')
    expect(rej.filas[0].porDia[3]).toBe('4° B')
    expect(rej.filas[1].porDia[3]).toBe('')
  })

  it('sin horas escritas, la rejilla queda vacía y la hoja no se imprime', () => {
    const rej = rejillaHorario([{ label: '4° A', bloques: bloquesDeCurso({ dias: [1] }) }])
    expect(rej.vacia).toBe(true)
  })
})

import { describe, expect, it } from 'vitest'
import { INVITA_EN_CERO, fechasDeJuego, fraseKusi, materiaFuerte } from './kusiHabla.js'

const areas = [
  { nombre: 'Matemática', aprendizajes: [{ id: 'm1' }, { id: 'm2' }] },
  { nombre: 'Lenguaje', aprendizajes: [{ id: 'l1' }] },
]
const jugo = (fechas) => ({
  m1: { nivel: 'AV', historial: fechas.map((fecha) => ({ fecha })) },
  m2: { nivel: 'OK', historial: [{ fecha: fechas[0] }] },
})

describe('Kusi le habla al niño', () => {
  it('lo saluda por su nombre e invita a empezar si nunca jugó, sin hablar de ceros', () => {
    const f = fraseKusi({ nombre: 'Ana', prog: {}, hoy: '2026-11-24' })
    expect(f).toMatch(/^¡Hola, Ana!/)
    expect(f).toMatch(/primera estrella/)
    expect(f).not.toMatch(/\b0\b/)
  })

  it('mientras carga sólo saluda', () => {
    expect(fraseKusi({ nombre: 'Ana', prog: null })).toBe('¡Hola, Ana!')
  })

  it('felicita si ya jugó hoy', () => {
    expect(fraseKusi({ nombre: 'Ana', prog: jugo(['2026-11-24']), hoy: '2026-11-24' })).toMatch(
      /Muy bien, Ana! Hoy ya jugaste/,
    )
  })

  it('lo extraña si hace días que no juega, sin regañar', () => {
    const f = fraseKusi({ nombre: 'Ana', prog: jugo(['2026-11-18']), hoy: '2026-11-24' })
    expect(f).toMatch(/Te extrañé, Ana/)
  })

  it('nombra la materia donde más avanzó', () => {
    const f = fraseKusi({
      nombre: 'Ana',
      prog: jugo(['2026-11-23']),
      areas,
      hoy: '2026-11-24',
      dia: 0,
    })
    expect(f).toBe('¡Hola, Ana! Avanzaste mucho en Matemática. ¿Seguimos?')
    expect(materiaFuerte(jugo(['2026-11-23']), areas)).toBe('Matemática')
  })

  it('Inicial (sin juegos) también recibe saludo', () => {
    expect(fraseKusi({ nombre: 'Luz', prog: null, conJuegos: false })).toMatch(/Hola, Luz/)
  })

  it('junta las fechas de días e historial sin repetir', () => {
    expect(
      fechasDeJuego({
        a: { dias: ['2026-11-02'], historial: [{ fecha: '2026-11-02' }, { fecha: '2026-11-01' }] },
      }),
    ).toEqual(['2026-11-01', '2026-11-02'])
  })

  it('las invitaciones en lugar de «0» no llevan números', () => {
    for (const t of Object.values(INVITA_EN_CERO)) expect(t).not.toMatch(/\d/)
  })
})

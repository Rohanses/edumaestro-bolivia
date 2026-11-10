import { describe, it, expect } from 'vitest'
import { armarRonda, juegosDe } from './generadores.js'
import { ANIMALES, TODO } from './cosas1.js'
import { avanzar } from './escalera.js'

// Dueño, 10-11-2026: en 1.° «todo el tiempo habla de manzanas y naranjas y
// otro se juega con solo cuatro animales». Estas pruebas cuidan que no vuelva.
const dibujosDe = (rondas) => {
  const vistos = new Set()
  const todos = TODO.map((x) => x.e)
  for (const r of rondas)
    for (const e of r) {
      const txt = [e.visual, e.serie, e.items, e.ops].flat().join(' ')
      for (const d of todos) if (txt.includes(d)) vistos.add(d)
    }
  return vistos
}

describe('juegos de 1.° variados (10-11-2026)', () => {
  it('«¿Cuántos hay?» cuenta muchas cosas distintas y las nombra', () => {
    const rondas = Array.from({ length: 15 }, () => armarRonda('mat-1-n-f0', 'N', false, null))
    expect(dibujosDe(rondas).size).toBeGreaterThanOrEqual(30)
    expect(rondas.flat().some((e) => e.pregunta === '¿Cuántos hay?')).toBe(false)
  })

  it('la serie de «¿Cuál es la regla?» ya no usa sólo cuatro animales', () => {
    const rondas = Array.from({ length: 15 }, () => armarRonda('mat-1-e-f0', 'N', false, 'regla'))
    expect(dibujosDe(rondas).size).toBeGreaterThan(10)
  })

  it('la balanza de 1.° no es siempre manzanas y naranjas', () => {
    const preguntas = Array.from({ length: 10 }, () =>
      armarRonda('mat-1-g-f1', 'L', false, 'pesa').map((e) => e.pregunta),
    ).flat()
    const conManzanaYNaranja = preguntas.filter((p) => /manzanas.*naranjas/.test(p))
    expect(conManzanaYNaranja.length).toBe(0)
  })

  it('sumas y restas de 1.° traen cuentitos, no sólo la cuenta', () => {
    const ronda = Array.from({ length: 6 }, () => armarRonda('mat-1-n-f1', 'N', false, null)).flat()
    expect(
      ronda.some((e) => /corral|árbol|lago|canasta|maestra|cumpleaños|abuela/.test(e.pregunta)),
    ).toBe(true)
  })

  it('cada aprendizaje de Matemática 1.° tiene al menos 4 juegos', () => {
    for (const id of [
      'mat-1-n-f0',
      'mat-1-n-f1',
      'mat-1-g-f0',
      'mat-1-g-f1',
      'mat-1-e-f0',
      'mat-1-e-f1',
    ])
      expect(juegosDe(id).length, id).toBeGreaterThanOrEqual(4)
  })

  it('el banco de animales es grande', () => {
    expect(ANIMALES.length).toBeGreaterThanOrEqual(30)
    expect(TODO.length).toBeGreaterThanOrEqual(70)
  })
})

describe('⭐ pide dos días distintos, y lo dice', () => {
  it('lograrlo otra vez el mismo día explica que falta otro día', () => {
    const pr = { nivel: 'L', dias: [], historial: [], repasoEn: null }
    const d1 = avanzar(pr, true, '2026-11-09')
    expect(d1.tipo).toBe('dia1')
    const otraVez = avanzar(d1.pr, true, '2026-11-09')
    expect(otraVez.tipo).toBe('dia1')
    expect(otraVez.pr.dias).toEqual(['2026-11-09'])
    expect(otraVez.msg).toMatch(/otro día/)
    const manana = avanzar(otraVez.pr, true, '2026-11-10')
    expect(manana.tipo).toBe('super')
  })
})

describe('2.° a 6.° variados, balones y reto con monedas (10-11-2026)', () => {
  it('los gráficos de barras de 3.° no son siempre papa, choclo y tomate', () => {
    const preguntas = Array.from({ length: 20 }, () =>
      armarRonda('mat-3-e-f1', 'N', false, 'barras3').map((e) => e.pregunta),
    ).flat()
    const verduras = new Set(
      preguntas.map((p) => p.match(/bolsas de (.+) se/)?.[1]).filter(Boolean),
    )
    expect(verduras.size).toBeGreaterThan(5)
  })

  it('la pregunta del balón ya no dice «cada ⚽ vale 2 niños»', () => {
    const p = Array.from({ length: 10 }, () =>
      armarRonda('mat-1-e-f1', 'L', false, 'tabla').map((e) => e.pregunta),
    ).flat()
    expect(p.some((x) => /vale 2 niños/.test(x))).toBe(false)
    expect(new Set(p.map((x) => x.split('.')[0])).size).toBeGreaterThan(2)
  })

  it('el reto se abre con 100 monedas de la materia, sin gastarlas', async () => {
    const { retoDelGrado, MONEDAS_PARA_RETO } = await import('./escalera.js')
    const lista = [{ id: 'mat-1-n-f0' }, { id: 'mat-1-n-f1' }]
    expect(MONEDAS_PARA_RETO).toBe(100)
    expect(retoDelGrado(lista, { 'mat-1-n-f0': { monedas: 60 } })).toEqual({
      monedas: 60,
      abierto: false,
      faltan: 40,
    })
    expect(
      retoDelGrado(lista, { 'mat-1-n-f0': { monedas: 60 }, 'mat-1-n-f1': { monedas: 45 } }).abierto,
    ).toBe(true)
  })
})

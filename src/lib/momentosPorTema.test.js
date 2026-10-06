import { describe, expect, it } from 'vitest'
import { elegirMomento, indexar, momentoNeutro, subtemasDe } from './momentosPorTema.js'

// Momentos genéricos reales del área (cat_momentos_formativos, EF Primaria).
const PRACTICA = [
  'Jugamos juegos motores tradicionales y populares corriendo, saltando, lanzando y atrapando, combinando movimientos. (Práctica)',
  'Nos pesamos y medimos entre compañeros con ayuda del maestro y observamos cómo somos cada uno. (Práctica)',
  'Armamos el tablero, ubicamos las piezas y jugamos a moverlas según sus reglas básicas. (Práctica)',
  'En parejas practicamos el voleo de dedos y el golpe de antebrazo, cuidando la posición de las manos. (Práctica)',
  'Conducimos el balón con el pie entre conos y hacemos pases al compañero. (Práctica)',
].map((texto) => ({ texto }))

const tema = (titulo, descripcion = '') => ({ titulo, descripcion })

describe('los momentos de una semana sin secuencia hablan de SU tema', () => {
  // Casos reales del 28-09-2026: voleibol con práctica de ajedrez, fútbol con balonmano.
  it('una semana de voleibol recibe la práctica de voleibol, no la de ajedrez', () => {
    const m = elegirMomento(
      indexar(PRACTICA),
      tema('Mini Voleibol: Posiciones y desplazamientos (voleo por arriba)'),
    )
    expect(m.texto).toMatch(/voleo/)
  })

  it('una de fútbol recibe la de conducción y pase', () => {
    const m = elegirMomento(
      indexar(PRACTICA),
      tema('Fútbol: Pase, recepción y conducción con reglas de juego'),
    )
    expect(m.texto).toMatch(/Conducimos el balón/)
  })

  it('una de ajedrez, la del tablero; y la descripción también cuenta', () => {
    expect(
      elegirMomento(indexar(PRACTICA), tema('Deportes de mesa: Ajedrez, tablero y piezas')).texto,
    ).toMatch(/tablero/)
    expect(
      elegirMomento(indexar(PRACTICA), tema('Mi cuerpo', 'Medimos el peso y la talla')).texto,
    ).toMatch(/pesamos/)
  })

  it('no repite en el mismo PDC si hay otro igual de bueno', () => {
    const indice = indexar([
      { texto: 'Practicamos el voleo de dedos en parejas. (Práctica)' },
      { texto: 'Practicamos el voleo de dedos en tríos. (Práctica)' },
    ])
    const usados = new Set()
    const a = elegirMomento(indice, tema('Voleo de dedos'), usados)
    const b = elegirMomento(indice, tema('Voleo de dedos'), usados)
    expect(a.texto).not.toBe(b.texto)
  })

  it('si nada se parece, devuelve null y el neutro nombra el tema', () => {
    expect(elegirMomento(indexar(PRACTICA), tema('Natación: patada y flotación'))).toBeNull()
    const n = momentoNeutro('Práctica', tema('Natación: patada y flotación'), {
      area: 'Educación Física y Deportes',
    })
    expect(n.texto).toContain('«Natación: patada y flotación»')
    expect(n.texto).toMatch(/\(Práctica\)$/)
  })

  it('el neutro aprovecha los subtemas del enunciado oficial', () => {
    const t = tema(
      'Tipos de articulaciones',
      'Tipos de articulaciones: Articulaciones según su estructura; Articulaciones según su función',
    )
    expect(subtemasDe(t)).toEqual([
      'articulaciones según su estructura',
      'articulaciones según su función',
    ])
    expect(momentoNeutro('Teoría', t, { area: 'Biología-Geografía' }).texto).toBe(
      'Aprendemos los conceptos centrales de «Tipos de articulaciones»: articulaciones según su estructura y articulaciones según su función y los registramos en el cuaderno. (Teoría)',
    )
    // Si la descripción sólo repite el título, no inventa subtemas.
    expect(subtemasDe(tema('Miología', 'Miología'))).toEqual([])
  })
})

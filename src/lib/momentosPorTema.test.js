import { describe, expect, it } from 'vitest'
import {
  criteriosNeutros,
  elegirMomento,
  familiaDelArea,
  indexar,
  momentoNeutro,
  subtemasDe,
} from './momentosPorTema.js'
import { criteriosDeArea } from './pdcFormato.js'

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
      'Explicamos «Tipos de articulaciones»: articulaciones según su estructura y articulaciones según su función a partir de lo observado, con esquemas y textos de consulta. (Teoría)',
    )
    // Si la descripción sólo repite el título, no inventa subtemas.
    expect(subtemasDe(tema('Miología', 'Miología'))).toEqual([])
  })
})

describe('la semana de relleno propone lo que se hace en SU área', () => {
  const t = tema('Ecuaciones de primer grado')
  const AREAS = [
    'Matemática',
    'Comunicación y Lenguajes',
    'Lengua Extranjera',
    'Química',
    'Ciencias Sociales',
    'Educación Musical',
    'Técnica Tecnológica General',
    'Valores, Espiritualidades y Religiones',
    'Educación Física y Deportes',
  ]

  it('Física de Secundaria no es Educación Física', () => {
    expect(familiaDelArea('Física')).toBe('cie')
    expect(familiaDelArea('Educación Física y Deportes')).toBe('ef')
    expect(familiaDelArea('Lengua Extranjera')).toBe('ext')
    expect(familiaDelArea('Comunicación y Lenguajes')).toBe('len')
  })

  it('áreas distintas reciben prácticas distintas, y todas nombran el tema', () => {
    const practicas = AREAS.map((area) => momentoNeutro('Práctica', t, { area }).texto)
    expect(new Set(practicas).size).toBe(AREAS.length)
    for (const p of practicas) {
      expect(p).toContain('«Ecuaciones de primer grado»')
      expect(p).toMatch(/\(Práctica\)$/)
    }
  })

  it('dos semanas de relleno del mismo PDC no repiten la frase', () => {
    for (const tipo of ['Práctica', 'Teoría', 'Producción', 'Valoración']) {
      const a = momentoNeutro(tipo, t, { area: 'Matemática', variante: 0 }).texto
      const b = momentoNeutro(tipo, t, { area: 'Matemática', variante: 1 }).texto
      expect(a).not.toBe(b)
    }
  })

  it('la valoración es metacognitiva: qué aprendí y cómo lo aprendí', () => {
    for (const area of AREAS) {
      for (const variante of [0, 1]) {
        const v = momentoNeutro('Valoración', t, { area, variante }).texto
        expect(v).toMatch(/qu[eé] aprend[ií]/i)
        expect(v).toMatch(/\(Valoraci[oó]n\)$/)
      }
    }
  })
})

describe('los criterios de una semana de relleno son de SU tema', () => {
  const t = tema('El texto argumentativo', 'El texto argumentativo: tesis; argumentos; conclusión')

  it('uno por dimensión, sin DECIDIR, y nombran el tema', () => {
    const c = criteriosNeutros(t, { area: 'Comunicación y Lenguajes' })
    expect(c.map((x) => x.dimension)).toEqual(['SER', 'SABER', 'HACER'])
    expect(c[0].texto).toContain('«El texto argumentativo»')
    expect(c[2].texto).toContain('«El texto argumentativo»')
  })

  it('el SABER aprovecha los subtemas del enunciado oficial', () => {
    const c = criteriosNeutros(t, { area: 'Comunicación y Lenguajes', variante: 1 })
    expect(c[1].texto).toBe('Identifica y describe tesis, argumentos y conclusión.')
  })

  it('cuatro semanas de relleno llenan el cupo de 4 h/sem (SER 2 · SABER 3 · HACER 3)', () => {
    const semanas = [0, 1, 2, 3].map((i) => ({
      secuencia: { criterios: criteriosNeutros(t, { area: 'Matemática', variante: i }) },
    }))
    const r = criteriosDeArea({ semanas }, 4)
    expect(r.ser).toHaveLength(2)
    expect(r.saber).toHaveLength(3)
    expect(r.hacer).toHaveLength(3)
  })
})

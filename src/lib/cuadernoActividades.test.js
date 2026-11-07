import { describe, expect, it } from 'vitest'
import {
  lineaDelCuaderno,
  paginasDelCuaderno,
  parecido,
  temaDelCuaderno,
} from './cuadernoActividades.js'
import { CUADERNOS_ACTIVIDADES_2025 } from './cuadernosActividades2025Datos.js'
import { semanaAFormato } from './pdcFormato.js'

const primaria = (area, grado, trimestre, titulo) =>
  temaDelCuaderno({ nivel: 'Primaria', area, grado, trimestre, titulo })

describe('el índice de los Cuadernos de Actividades 2025', () => {
  it('tiene los seis grados con las tres áreas y los tres trimestres', () => {
    for (const grado of ['1°', '2°', '3°', '4°', '5°', '6°']) {
      for (const area of ['Comunicación y Lenguajes', 'Ciencias Naturales', 'Matemática']) {
        for (const trimestre of [1, 2, 3]) {
          const temas = CUADERNOS_ACTIVIDADES_2025[grado].filter(
            (t) => t.area === area && t.trimestre === trimestre,
          )
          expect(temas.length, `${grado} ${area} T${trimestre}`).toBeGreaterThan(0)
        }
      }
    }
  })

  it('cada tema tiene páginas válidas y van en orden dentro del cuaderno', () => {
    for (const temas of Object.values(CUADERNOS_ACTIVIDADES_2025)) {
      let anterior = 0
      for (const { paginas } of temas) {
        const [desde, hasta] = paginas
        expect(desde).toBeGreaterThanOrEqual(anterior)
        expect(hasta).toBeGreaterThanOrEqual(desde)
        anterior = desde
      }
    }
  })
})

describe('temaDelCuaderno', () => {
  it('encuentra el tema cuando el título es el mismo', () => {
    expect(
      primaria('Matemática', '4°', 1, 'Valor posicional: centena de mil, unidad de millón'),
    ).toMatchObject({
      titulo: 'Valor posicional: centena de mil, unidad de millón',
      paginas: [51, 53],
    })
  })

  it('encuentra el tema aunque el catálogo lo diga con otras palabras', () => {
    expect(primaria('Matemática', '1°', 3, 'Números hasta 100')?.titulo).toBe(
      'Ampliando los números naturales hasta el 100',
    )
  })

  it('recompone las ligaduras rotas del PDF', () => {
    expect(
      primaria(
        'Matemática',
        '4°',
        2,
        'Multi plicación de números naturales con 3 y 4 dígitos en el multiplicador',
      )?.titulo,
    ).toBe('Multiplicación de Números Naturales con 3 y 4 dígitos en el multiplicador')
    expect(parecido('Caracterís� cas de las plantas', 'Características de las plantas')).toBe(1)
  })

  it('no empareja dos temas que sólo comparten «expresión oral»', () => {
    expect(parecido('El reportaje: expresión oral', 'La entrevista: expresión oral')).toBe(0)
  })

  it('no confunde la división con la multiplicación por compartir «números naturales»', () => {
    expect(
      primaria('Matemática', '4°', 2, 'División de números naturales exacta e inexacta')?.titulo,
    ).toBe('División de números naturales exacta e inexacta')
  })

  it('sólo hay cuaderno para Primaria y para sus tres áreas', () => {
    expect(
      temaDelCuaderno({
        nivel: 'Secundaria',
        area: 'Matemática',
        grado: '4°',
        trimestre: 1,
        titulo: 'Números naturales',
      }),
    ).toBeNull()
    expect(primaria('Ciencias Sociales', '4°', 1, 'Números naturales')).toBeNull()
  })

  it('no inventa un tema cuando nada se parece', () => {
    expect(
      primaria('Matemática', '4°', 1, 'Fortalecemos valores de respeto en la comunidad'),
    ).toBeNull()
  })
})

describe('la línea del cuaderno en el PDC', () => {
  const tema = { titulo: 'Números naturales', paginas: [49, 50] }

  it('cita el cuaderno y sus páginas en primera persona plural', () => {
    expect(paginasDelCuaderno([67, 67])).toBe('pág. 67')
    expect(lineaDelCuaderno(tema)).toBe(
      'Desarrollamos las actividades del Cuaderno de Actividades 2025 del Ministerio de Educación: «Números naturales» (págs. 49–50).',
    )
  })

  const semana = (cuaderno) => ({
    contenido: { id: 'c1', titulo: 'Números naturales' },
    secuencia: {
      practica: { texto: 'Contamos objetos del aula (Práctica)' },
      teoria: { texto: 'Conceptualizamos (Teoría)' },
    },
    cuaderno,
  })

  it('se suma al final de la Práctica cuando el maestro la incluye', () => {
    const { momentos } = semanaAFormato(semana({ contenidoId: 'c1', ...tema }))
    expect(momentos).toBe(
      `Contamos objetos del aula (Práctica)\n${lineaDelCuaderno(tema)}\n\nConceptualizamos (Teoría)`,
    )
  })

  it('no aparece si el maestro no la incluyó, ni si cambió el tema de la semana', () => {
    expect(semanaAFormato(semana(null)).momentos).not.toContain('Cuaderno de Actividades')
    expect(semanaAFormato(semana({ contenidoId: 'otro', ...tema })).momentos).not.toContain(
      'Cuaderno de Actividades',
    )
  })

  it('no se repite en un PDC reabierto que ya la trae en la Práctica', () => {
    const reabierta = semana({ contenidoId: 'c1', ...tema })
    reabierta.secuencia.practica.texto = `Contamos objetos del aula (Práctica)\n${lineaDelCuaderno(tema)}`
    const veces = semanaAFormato(reabierta).momentos.split('Cuaderno de Actividades').length - 1
    expect(veces).toBe(1)
  })
})

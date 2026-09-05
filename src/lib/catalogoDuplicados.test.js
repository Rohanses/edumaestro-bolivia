import { describe, it, expect, vi } from 'vitest'

vi.mock('./supabase.js', () => ({
  supabase: { from: () => ({}) },
  authReady: Promise.resolve(),
}))

const { sinDuplicados } = await import('./catalogoQueries.js')

/**
 * El mismo contenido de la norma, cargado dos veces con distinta tipografía.
 *
 * Salió al auditar los tres niveles: once pares que se diferencian sólo en una
 * tilde o en una mayúscula, repartidos entre Primaria y Secundaria. El maestro
 * los ve como dos temas distintos en la ventana de selección y puede gastar DOS
 * de sus cuatro huecos —y dos de las cuatro semanas del PDC— en lo mismo.
 *
 * Los casos de abajo son los del catálogo real, con sus notas de origen.
 */

const c = (id, titulo, descripcion = '', extra = {}) => ({
  id,
  titulo,
  descripcion,
  semana_sugerida: id,
  ...extra,
})

describe('un mismo tema escrito de dos formas', () => {
  it('la tilde no hace dos temas', () => {
    // Valores, Primaria 1°, tercer trimestre.
    const lista = sinDuplicados([c(1, 'La inclusión'), c(2, 'La inclusion')])
    expect(lista).toHaveLength(1)
  })

  it('la mayúscula tampoco', () => {
    // Valores, Primaria 4°, segundo trimestre; y Artes, Secundaria 1°.
    expect(sinDuplicados([c(1, 'El Vivir Bien: interrelación'), c(2, 'El Vivir bien: interrelación')])).toHaveLength(1)
    expect(sinDuplicados([c(1, 'Arte prehistórico universal'), c(2, 'Arte prehistórico Universal')])).toHaveLength(1)
  })

  it('ni los espacios de más', () => {
    expect(sinDuplicados([c(1, 'La  reciprocidad '), c(2, 'La reciprocidad')])).toHaveLength(1)
  })

  // La descripción es donde vive el vocabulario de la norma: es lo que el
  // maestro busca con la lupa y lo que alimenta la propuesta del PDC. Ante dos
  // títulos equivalentes gana el que trae más plan detrás.
  it('conserva la versión con más descripción', () => {
    const [elegido] = sinDuplicados([
      c(1, 'La inclusion', 'Breve.'),
      c(2, 'La inclusión', 'Reconocemos que todas y todos somos parte de la comunidad educativa.'),
    ])
    expect(elegido.id).toBe(2)
    expect(elegido.titulo).toBe('La inclusión')
  })

  // `ventanaDelPdc` corta esta lista POR POSICIÓN para repartir los tres PDC
  // del trimestre: si al deduplicar se reordenara, el PDC 2 traería otros temas.
  it('no altera el orden del catálogo', () => {
    const lista = sinDuplicados([
      c(1, 'El respeto'),
      c(2, 'Las emociones', 'x'),
      c(3, 'las emociones', 'descripción más larga'),
      c(4, 'Mitos y costumbres'),
    ])
    expect(lista.map((x) => x.titulo)).toEqual(['El respeto', 'las emociones', 'Mitos y costumbres'])
  })

  it('deja en paz lo que de verdad es distinto', () => {
    // Dos unidades reales de Valores 1°: parecidas, no iguales.
    const lista = sinDuplicados([
      c(1, 'Las emociones: alegría, tristeza y miedo'),
      c(2, 'Las emociones: la ira'),
      c(3, 'Mitos y costumbres de mi comunidad'),
    ])
    expect(lista).toHaveLength(3)
  })

  it('no se atraganta con la lista vacía ni con títulos en blanco', () => {
    expect(sinDuplicados([])).toEqual([])
    expect(sinDuplicados([c(1, ''), c(2, '   ')])).toEqual([])
  })
})

import { describe, it, expect } from 'vitest'
import {
  buscarTemas,
  buscarEnCatalogo,
  terminosDe,
  semanaPedida,
  normalizar,
  partirResaltado,
} from './buscarTemas.js'

/**
 * El buscador de temas del catálogo.
 *
 * Lo que se prueba aquí es lo que decide si el maestro encuentra su tema: que
 * la tilde no lo esconda —escriba o no la escriba—, que la lista salga limpia
 * porque se busca por el TÍTULO, y que la palabra de la norma, que vive en la
 * descripción, siga rescatándose cuando ningún título responde.
 */
const CATALOGO = [
  {
    id: 1,
    titulo: 'La Guerra del Pacífico',
    descripcion: 'Causas y consecuencias de la pérdida del litoral boliviano.',
    eje_articulador: 'Educación intracultural',
    semana_sugerida: 1,
  },
  {
    id: 2,
    titulo: 'Los recursos naturales de Bolivia',
    descripcion: 'Las Leyes de Exvinculación y la tierra comunitaria.',
    semana_sugerida: 2,
  },
  {
    id: 3,
    titulo: 'Fracciones propias e impropias',
    descripcion: 'Representación gráfica de la fracción y sus partes.',
    semana_sugerida: 3,
  },
  {
    id: 4,
    titulo: 'El Pacífico y los océanos',
    descripcion: 'Los mares del planeta.',
    semana_sugerida: 4,
  },
  {
    id: 5,
    titulo: 'La paz y la convivencia',
    descripcion: 'Resolución de conflictos en el aula.',
    semana_sugerida: 3,
  },
]

const ids = (lista) => lista.map((c) => c.id)

describe('cómo se leen las palabras', () => {
  it('quita las tildes pero respeta la ñ', () => {
    expect(normalizar('Divis1ón ÁÉÍÓÚ')).toBe('divis1on aeiou')
    expect(normalizar('El año del niño')).toBe('el año del niño')
  })

  it('descarta las palabras que no discriminan nada', () => {
    expect(terminosDe('la guerra del pacífico')).toEqual(['guerra', 'pacifico'])
    expect(terminosDe('  ')).toEqual([])
  })

  it('entiende que se pregunta por una semana', () => {
    expect(semanaPedida('semana 3')).toBe(3)
    expect(semanaPedida('Semana3')).toBe(3)
    expect(semanaPedida('fracciones')).toBe(null)
  })
})

describe('encontrar el tema', () => {
  it('sin consulta devuelve el catálogo tal cual, en su orden de semanas', () => {
    expect(ids(buscarTemas(CATALOGO, ''))).toEqual([1, 2, 3, 4, 5])
  })

  // Nadie escribe las tildes en un buscador, y menos en el celular.
  it('encuentra aunque se escriba sin tildes', () => {
    expect(ids(buscarTemas(CATALOGO, 'pacifico'))).toContain(1)
  })

  // Sólo el título: la descripción entra en la segunda pasada, no aquí.
  it('no mezcla en la lista lo que sólo aparece en la descripción', () => {
    expect(ids(buscarTemas(CATALOGO, 'exvinculación'))).toEqual([])
    expect(ids(buscarTemas(CATALOGO, 'litoral'))).toEqual([])
  })

  it('busca por varias palabras sueltas, en cualquier orden', () => {
    expect(ids(buscarTemas(CATALOGO, 'pacifico guerra'))).toEqual([1])
    expect(ids(buscarTemas(CATALOGO, 'guerra pacifico'))).toEqual([1])
  })

  // Si bastara una palabra, «guerra pacifico» traería todo lo que diga pacífico.
  it('exige que aparezcan todas las palabras', () => {
    expect(ids(buscarTemas(CATALOGO, 'guerra océanos'))).toEqual([])
  })

  it('el que se llama así va primero', () => {
    expect(ids(buscarTemas(CATALOGO, 'pacifico'))[0]).toBe(1)
  })

  // Buscar en singular tiene que traer el plural del catálogo, y al revés.
  it('no se traba con el singular ni el plural', () => {
    expect(ids(buscarTemas(CATALOGO, 'fraccion'))).toEqual([3])
    expect(ids(buscarTemas(CATALOGO, 'fracciones'))).toEqual([3])
    expect(ids(buscarTemas(CATALOGO, 'recurso natural'))).toEqual([2])
  })

  it('filtra por la semana cuando se la nombra', () => {
    expect(ids(buscarTemas(CATALOGO, 'semana 3'))).toEqual([3, 5])
    expect(ids(buscarTemas(CATALOGO, 'semana 9'))).toEqual([])
  })

  // Al revés también: quien SÍ escribe la tilde tiene que encontrar el catálogo
  // aunque esté escrito sin ella.
  it('encuentra escribiendo con tilde un catálogo sin tildes', () => {
    const sinTildes = [{ id: 7, titulo: 'La Guerra del Pacifico' }]
    expect(ids(buscarTemas(sinTildes, 'Pacífico'))).toEqual([7])
  })

  it('no rompe con un catálogo vacío ni con campos faltantes', () => {
    expect(buscarTemas([], 'algo')).toEqual([])
    expect(buscarTemas([{ id: 9, titulo: 'Solo título' }], 'titulo')).toHaveLength(1)
  })
})

describe('el rescate por la descripción', () => {
  // La lista sale limpia —sólo títulos— pero el vocabulario de la norma, que
  // sólo vive en la descripción, no puede quedar inalcanzable.
  it('si ningún título responde, busca en la descripción y lo devuelve aparte', () => {
    const r = buscarEnCatalogo(CATALOGO, 'exvinculación')
    expect(ids(r.porTitulo)).toEqual([])
    expect(ids(r.rescatados)).toEqual([2])
  })

  it('si el título ya respondió, no rescata nada: la lista no se ensucia', () => {
    const r = buscarEnCatalogo(CATALOGO, 'pacifico')
    expect(ids(r.porTitulo)).toEqual([1, 4])
    expect(r.rescatados).toEqual([])
  })

  it('sin consulta devuelve el catálogo entero y ningún rescate', () => {
    const r = buscarEnCatalogo(CATALOGO, '')
    expect(ids(r.porTitulo)).toEqual([1, 2, 3, 4, 5])
    expect(r.rescatados).toEqual([])
  })

  it('cuando no hay nada en ningún lado, los dos grupos quedan vacíos', () => {
    const r = buscarEnCatalogo(CATALOGO, 'zzz mineria')
    expect(r.porTitulo).toEqual([])
    expect(r.rescatados).toEqual([])
  })
})

describe('resaltar lo que coincide', () => {
  it('marca el trozo que coincide y deja el resto sin marcar', () => {
    const trozos = partirResaltado('La Guerra del Pacífico', ['guerra'])
    expect(trozos.map((t) => t.texto).join('')).toBe('La Guerra del Pacífico')
    expect(trozos.filter((t) => t.resalta).map((t) => t.texto)).toEqual(['Guerra'])
  })

  // El texto original conserva sus tildes aunque se busque sin ellas: por eso
  // el normalizador no puede cambiar la longitud del texto.
  it('resalta sobre el texto con tildes buscando sin ellas', () => {
    const trozos = partirResaltado('El Pacífico', ['pacifico'])
    expect(trozos.filter((t) => t.resalta).map((t) => t.texto)).toEqual(['Pacífico'])
  })

  it('sin términos devuelve el texto entero sin marcar', () => {
    expect(partirResaltado('Nada que marcar', [])).toEqual([
      { texto: 'Nada que marcar', resalta: false },
    ])
  })
})

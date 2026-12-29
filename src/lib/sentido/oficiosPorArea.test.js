import { readFileSync, readdirSync } from 'node:fs'
import { describe, expect, it } from 'vitest'
import { OFICIOS_POR_AREA, fichaDeOficios } from './oficiosPorArea.js'
import { fichaOficiosPdf } from './fichaOficiosPdf.js'

const AREAS_SECUNDARIA = [
  ['Matemática', 'matematica'],
  ['Física', 'fisica'],
  ['Química', 'quimica'],
  ['Biología-Geografía', 'biologia'],
  ['Ciencias Sociales', 'sociales'],
  ['Comunicación y Lenguajes', 'comunicacion'],
  ['Lengua Originaria', 'comunicacion'],
  ['Lengua Extranjera', 'extranjera'],
  ['Educación Física y Deportes', 'educacion-fisica'],
  ['Educación Musical', 'musica'],
  ['Artes Plásticas y Visuales', 'artes'],
  ['Técnica Tecnológica General', 'tecnica'],
  ['Cosmovisiones, Filosofía y Psicología', 'cosmovisiones'],
  ['Valores, Espiritualidades y Religiones', 'valores'],
]

// Las carreras BTH tal como están en el catálogo (nombre en la columna «area»).
const dir = new URL('../../../supabase/migrations/', import.meta.url)
const carrerasBTH = new Set(
  readdirSync(dir)
    .filter((f) => /bth/.test(f))
    .flatMap((f) =>
      [...readFileSync(new URL(f, dir), 'utf8').matchAll(/\('BTH',\s*'([^']+)'/g)].map((m) => m[1]),
    ),
)

describe('las fichas de oficios y carreras por área', () => {
  it.each(AREAS_SECUNDARIA)('«%s» tiene su ficha (%s)', (area, id) => {
    expect(fichaDeOficios({ nivel: 'Secundaria Comunitaria Productiva', area })?.id).toBe(id)
  })

  it('«Educación Física» no toma la ficha de Física, y Primaria no lleva ficha', () => {
    expect(fichaDeOficios({ nivel: 'Secundaria', area: 'Educación Física y Deportes' }).id).toBe(
      'educacion-fisica',
    )
    expect(
      fichaDeOficios({ nivel: 'Primaria Comunitaria Vocacional', area: 'Matemática' }),
    ).toBeNull()
  })

  it('son 13 fichas, cada una con al menos 6 oficios y 3 carreras BTH que existen en el catálogo', () => {
    expect(OFICIOS_POR_AREA).toHaveLength(13)
    for (const f of OFICIOS_POR_AREA) {
      expect(f.oficios.length).toBeGreaterThanOrEqual(6)
      expect(f.bth.length).toBeGreaterThanOrEqual(3)
      for (const c of f.bth) expect(carrerasBTH.has(c), `${f.id}: ${c}`).toBe(true)
    }
  })

  it('sólo usa letras que el PDF sabe dibujar (WinAnsi)', () => {
    const winAnsi = /^[\x20-\x7e¡-ÿ€‚ƒ„…†‡ˆ‰Š‹ŒŽ‘’“”•–—˜™š›œžŸ]*$/
    for (const f of OFICIOS_POR_AREA)
      for (const t of [
        f.nombre,
        f.intro,
        ...f.bth,
        ...f.oficios.flatMap((o) => [o.nombre, o.hace, o.temas]),
      ])
        expect(t).toMatch(winAnsi)
  })

  it('cada ficha sale en una sola página', () => {
    for (const f of OFICIOS_POR_AREA) expect(fichaOficiosPdf(f).getNumberOfPages()).toBe(1)
  })
})

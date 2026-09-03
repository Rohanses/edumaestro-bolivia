import { describe, it, expect } from 'vitest'
import {
  temasDeArea,
  alternarTema,
  mapaTemasDelPlan,
  areasSinTemas,
  ventanaDelPdc,
  MAX_TEMAS,
} from './temasSugeridos.js'

// El catálogo llega ordenado por semana_sugerida (así lo pide fetchContenidos),
// así que el orden de esta lista es el orden en que se dictan.
const mate = [
  { id: 'm1', titulo: 'Semana 1' },
  { id: 'm2', titulo: 'Semana 2' },
  { id: 'm3', titulo: 'Semana 3' },
  { id: 'm4', titulo: 'Semana 4' },
  { id: 'm5', titulo: 'Extra' },
]
const catalogo = {
  Matemática: mate,
  'Educación Física y Deportes': [{ id: 'e1', titulo: 'Atletismo' }],
  'Lengua Originaria': [],
}

describe('temasDeArea', () => {
  it('propone los primeros temas del catálogo cuando el área está vacía', () => {
    const { temas, sugeridos } = temasDeArea({ area: 'Matemática' }, mate)
    expect(temas.map((t) => t.id)).toEqual(['m1', 'm2', 'm3', 'm4'])
    expect(sugeridos).toBe(true)
  })

  it('no propone más del tope aunque el catálogo tenga más', () => {
    expect(temasDeArea({ area: 'Matemática' }, mate).temas).toHaveLength(MAX_TEMAS)
  })

  it('respeta lo que el maestro ya eligió en vez de pisarlo', () => {
    const area = { area: 'Matemática', temas: [{ id: 'm5', titulo: 'Extra' }] }
    const { temas, sugeridos } = temasDeArea(area, mate)
    expect(temas.map((t) => t.id)).toEqual(['m5'])
    expect(sugeridos).toBe(false)
  })

  it('propone lo que haya cuando el catálogo tiene menos que el tope', () => {
    const { temas } = temasDeArea({ area: 'x' }, catalogo['Educación Física y Deportes'])
    expect(temas.map((t) => t.id)).toEqual(['e1'])
  })

  it('deja vacía el área sin catálogo, sin romperse', () => {
    expect(temasDeArea({ area: 'Lengua Originaria' }, []).temas).toEqual([])
    expect(temasDeArea(undefined).temas).toEqual([])
  })

  // El maestro vació la lista a propósito. Sin la marca, esto devolvía la
  // sugerencia del catálogo y veía reaparecer justo lo que acababa de quitar.
  it('respeta que el maestro haya elegido NINGUNO', () => {
    const area = { area: 'Matemática', temas: [], temasElegidos: true }
    const { temas, sugeridos } = temasDeArea(area, mate)
    expect(temas).toEqual([])
    expect(sugeridos).toBe(false)
  })

  // Los PDC guardados antes del cambio no traen la marca: lista vacía sigue
  // significando «no eligió», así que se les propone como siempre.
  it('a un PDC viejo sin la marca se le sigue proponiendo', () => {
    const { temas, sugeridos } = temasDeArea({ area: 'Matemática', temas: [] }, mate)
    expect(temas.map((t) => t.id)).toEqual(['m1', 'm2', 'm3', 'm4'])
    expect(sugeridos).toBe(true)
  })

  // El fallback al generar se mantiene: quien nunca entró a elegir recibe la
  // propuesta del catálogo, no un PDC en blanco.
  it('el fallback sigue vivo para quien no entró a elegir', () => {
    const mapa = mapaTemasDelPlan([{ area: 'Matemática' }], { Matemática: mate })
    expect(mapa['Matemática'].map((t) => t.id)).toEqual(['m1', 'm2', 'm3', 'm4'])
  })

  // Pero quien vació a propósito queda avisado en vez de recibir temas que no pidió.
  it('quien vació a propósito sale en areasSinTemas', () => {
    const areas = [{ area: 'Matemática', temas: [], temasElegidos: true }]
    expect(areasSinTemas(areas, { Matemática: mate })).toEqual(['Matemática'])
  })
})

describe('alternarTema', () => {
  it('agrega el tema respetando el orden del catálogo, no el de los clics', () => {
    const sel = alternarTema([mate[2]], mate[0], mate)
    expect(sel.map((t) => t.id)).toEqual(['m1', 'm3'])
  })

  it('quita un tema ya marcado', () => {
    const sel = alternarTema([mate[0], mate[1]], mate[0], mate)
    expect(sel.map((t) => t.id)).toEqual(['m2'])
  })

  // Antes se prohibía: con la lista vacía reaparecía la sugerencia del catálogo
  // porque no se distinguía «no eligió» de «desmarcó todo». Ahora esa marca
  // existe (`temasElegidos`), así que vaciar es legítimo — y es lo que permite
  // elegir desde cero en vez de desmarcar los sugeridos uno a uno.
  it('deja quitar el último tema: vaciar la selección es una decisión válida', () => {
    expect(alternarTema([mate[0]], mate[0], mate)).toEqual([])
  })

  it('no deja pasar del tope', () => {
    const sel = mate.slice(0, MAX_TEMAS)
    expect(alternarTema(sel, mate[4], mate)).toBe(sel)
  })

  it('conserva al final un tema elegido que ya no está en el catálogo', () => {
    // PDC clonado: el tema viejo sigue siendo parte del plan del maestro.
    const viejo = { id: 'zz', titulo: 'Tema de otro trimestre' }
    const sel = alternarTema([viejo], mate[1], mate)
    expect(sel.map((t) => t.id)).toEqual(['m2', 'zz'])
  })

  it('ignora un contenido sin id', () => {
    const sel = [mate[0]]
    expect(alternarTema(sel, { titulo: 'suelto' }, mate)).toBe(sel)
  })
})

describe('mapaTemasDelPlan', () => {
  it('cubre todas las áreas de un PDC que mezcla troncales y especialidad', () => {
    const mapa = mapaTemasDelPlan(
      [{ area: 'Matemática' }, { area: 'Educación Física y Deportes' }],
      catalogo,
    )
    expect(Object.keys(mapa)).toEqual(['Matemática', 'Educación Física y Deportes'])
    expect(mapa['Educación Física y Deportes'].map((t) => t.id)).toEqual(['e1'])
  })

  it('manda lo elegido por el maestro donde lo haya y la sugerencia donde no', () => {
    const areas = [{ area: 'Matemática', temas: [{ id: 'm5' }] }, { area: 'Lengua Originaria' }]
    const mapa = mapaTemasDelPlan(areas, catalogo)
    expect(mapa['Matemática'].map((t) => t.id)).toEqual(['m5'])
    expect(mapa['Lengua Originaria']).toEqual([])
  })

  it('tolera listas vacías', () => {
    expect(mapaTemasDelPlan()).toEqual({})
  })
})

describe('areasSinTemas', () => {
  it('nombra solo el área que se quedará sin nada que armar', () => {
    const areas = [{ area: 'Matemática' }, { area: 'Lengua Originaria' }]
    expect(areasSinTemas(areas, catalogo)).toEqual(['Lengua Originaria'])
  })

  it('no nombra un área sin catálogo si el maestro ya le puso temas a mano', () => {
    const areas = [{ area: 'Lengua Originaria', temas: [{ id: 'x', titulo: 'Saludos' }] }]
    expect(areasSinTemas(areas, catalogo)).toEqual([])
  })
})

/**
 * Un trimestre son unas 12 semanas y cada PDC cubre 4: en un trimestre entran
 * tres PDC. Si los tres proponen los mismos contenidos, el maestro entrega tres
 * veces el mismo plan — que es lo que pasaba.
 */
describe('cada PDC del trimestre avanza en el catálogo', () => {
  // Doce contenidos ordenados por semana_sugerida, como los devuelve el catálogo.
  const doce = Array.from({ length: 12 }, (_, i) => ({ id: `c${i + 1}`, titulo: `Tema ${i + 1}` }))

  it('el PDC 1 toma los primeros cuatro', () => {
    expect(ventanaDelPdc(doce, 1).map((t) => t.id)).toEqual(['c1', 'c2', 'c3', 'c4'])
  })

  it('el PDC 2 sigue donde terminó el 1, y el 3 donde terminó el 2', () => {
    expect(ventanaDelPdc(doce, 2).map((t) => t.id)).toEqual(['c5', 'c6', 'c7', 'c8'])
    expect(ventanaDelPdc(doce, 3).map((t) => t.id)).toEqual(['c9', 'c10', 'c11', 'c12'])
  })

  it('los tres PDC del trimestre no repiten ningún contenido', () => {
    const ids = [1, 2, 3].flatMap((n) => ventanaDelPdc(doce, n).map((t) => t.id))
    expect(new Set(ids).size).toBe(ids.length)
  })

  it('devuelve lo que haya cuando el catálogo no llega a ese PDC', () => {
    // Cosmos y Pensamiento de 2° de Inicial, 2° trimestre: 10 contenidos. El
    // PDC 3 alcanza para dos semanas y el 4 para ninguna: hay que decirlo, no
    // rellenarlo repitiendo lo del PDC anterior.
    const diez = doce.slice(0, 10)
    expect(ventanaDelPdc(diez, 3).map((t) => t.id)).toEqual(['c9', 'c10'])
    expect(ventanaDelPdc(diez, 4)).toEqual([])
  })

  it('avisa del campo que se queda sin temas en ese PDC', () => {
    const areas = [{ area: 'Cosmos y Pensamiento' }]
    const cat = { 'Cosmos y Pensamiento': doce.slice(0, 10) }
    expect(areasSinTemas(areas, cat, 1)).toEqual([])
    expect(areasSinTemas(areas, cat, 3)).toEqual([])
    expect(areasSinTemas(areas, cat, 4)).toEqual(['Cosmos y Pensamiento'])
  })

  it('el plan que se manda a armar es el del PDC elegido', () => {
    const areas = [{ area: 'Matemática' }]
    const cat = { Matemática: doce }
    expect(mapaTemasDelPlan(areas, cat, MAX_TEMAS, 2).Matemática.map((t) => t.id)).toEqual([
      'c5',
      'c6',
      'c7',
      'c8',
    ])
  })

  it('lo que el maestro eligió manda sobre el número de PDC', () => {
    const area = { area: 'Matemática', temas: [{ id: 'c1', titulo: 'Tema 1' }] }
    expect(temasDeArea(area, doce, MAX_TEMAS, 3).temas.map((t) => t.id)).toEqual(['c1'])
  })

  // Los enunciados oficiales llegaron sin secuencia didáctica y ordenan
  // alfabéticamente antes que los curados: se colaban en la propuesta y el PDC
  // salía con semanas en blanco. Se proponen sólo los que arman su semana.
  it('no propone contenidos que dejarían la semana en blanco', () => {
    const mezcla = [
      { id: 'x1', titulo: 'Oficial A', tiene_secuencia: false },
      { id: 'c1', titulo: 'Curado 1', tiene_secuencia: true },
      { id: 'x2', titulo: 'Oficial B', tiene_secuencia: false },
      { id: 'c2', titulo: 'Curado 2', tiene_secuencia: true },
      { id: 'c3', titulo: 'Curado 3', tiene_secuencia: true },
      { id: 'c4', titulo: 'Curado 4', tiene_secuencia: true },
    ]
    expect(ventanaDelPdc(mezcla, 1).map((t) => t.id)).toEqual(['c1', 'c2', 'c3', 'c4'])
  })

  // Si NINGUNO tiene secuencia, mejor proponer algo que el maestro completa
  // que dejarlo sin propuesta.
  it('si ninguno arma plan, propone lo que haya', () => {
    const todos = [
      { id: 'x1', tiene_secuencia: false },
      { id: 'x2', tiene_secuencia: false },
    ]
    expect(ventanaDelPdc(todos, 1).map((t) => t.id)).toEqual(['x1', 'x2'])
  })

  // Caché viejo, PDC clonado o tests: sin el dato cuenta como utilizable.
  it('un contenido sin el dato sigue contando', () => {
    const sinDato = [{ id: 'a' }, { id: 'b' }]
    expect(ventanaDelPdc(sinDato, 1).map((t) => t.id)).toEqual(['a', 'b'])
  })

  it('un num_pdc raro no rompe la propuesta', () => {
    for (const n of [0, -1, null, undefined, NaN, '2']) {
      expect(Array.isArray(ventanaDelPdc(doce, n))).toBe(true)
    }
    expect(ventanaDelPdc(doce, '2').map((t) => t.id)).toEqual(['c5', 'c6', 'c7', 'c8'])
    expect(ventanaDelPdc(doce, 0).map((t) => t.id)).toEqual(['c1', 'c2', 'c3', 'c4'])
  })
})

describe('la propuesta por defecto en BTH y CEA', () => {
  // El módulo es el contenedor de los temas que vienen detrás: proponerlo
  // gastaría uno de los cuatro huecos en algo que no se planifica por semana.
  it('no propone los módulos, sino los temas que llevan dentro', () => {
    const lista = [
      { id: 1, titulo: 'MÓDULO SEGURIDAD', esModulo: true, tiene_secuencia: false },
      { id: '1#1', titulo: 'Seguridad y salud ocupacional', idModulo: 1, tiene_secuencia: false },
      { id: '1#2', titulo: 'Primeros auxilios', idModulo: 1, tiene_secuencia: false },
      { id: 2, titulo: 'MÓDULO METROLOGÍA', esModulo: true, tiene_secuencia: false },
      { id: '2#1', titulo: 'Fundamentos de la metrología', idModulo: 2, tiene_secuencia: false },
      { id: '2#2', titulo: 'Instrumentos de medición', idModulo: 2, tiene_secuencia: false },
    ]
    const propuesta = ventanaDelPdc(lista, 1, MAX_TEMAS)
    expect(propuesta).toHaveLength(4)
    expect(propuesta.some((c) => c.esModulo)).toBe(false)
  })

  // En Educación Regular no hay módulos y todo sigue igual que siempre.
  it('sin módulos, la propuesta no cambia', () => {
    const lista = [
      { id: 1, titulo: 'Tema uno' },
      { id: 2, titulo: 'Tema dos' },
    ]
    expect(ventanaDelPdc(lista, 1, MAX_TEMAS).map((c) => c.id)).toEqual([1, 2])
  })
})

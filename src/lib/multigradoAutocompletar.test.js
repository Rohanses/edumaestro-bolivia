import { describe, it, expect, vi } from 'vitest'

// `multigradoAutocompletar.js` importa `catalogoQueries.js`, que a su vez crea
// el cliente de Supabase AL CARGAR EL MÓDULO. En Node 20 —la versión que fija
// .nvmrc y usa CI— eso revienta: @supabase/realtime-js exige WebSocket nativo,
// que llegó en Node 22. Sin este mock el archivo ni siquiera se colecta, y el
// fallo no aparece en un entorno con Node 22.
// Aquí sólo se prueban las funciones puras, así que basta con cortar la cadena.
vi.mock('./catalogoQueries.js', () => ({
  fetchContenidos: vi.fn(),
  autoCompletarPorTemas: vi.fn(),
}))

const { momentosDeAnio, recursosDeAnio, periodosDeAnio } = await import(
  './multigradoAutocompletar.js'
)

/**
 * Semana con la forma REAL que devuelve `fetchSecuenciasCompletas`: los momentos
 * llegan como cuatro propiedades sueltas con `.texto`, NO como un arreglo
 * `momentos`. Los tests anteriores no fijaban esta forma, y por eso el apartado
 * "Momentos del proceso formativo" salía vacío en todos los PDC multigrado.
 */
const semanaDelCatalogo = (n) => ({
  contenido: { id: `c${n}`, titulo: `Contenido ${n}`, descripcion: 'desc' },
  periodos: 4,
  secuencia: {
    id: `s${n}`,
    duracion_periodos: 4,
    practica: { momento: 'practica', texto: `Práctica ${n}` },
    teoria: { momento: 'teoria', texto: `Teoría ${n}` },
    produccion: { momento: 'produccion', texto: `Producción ${n}` },
    valoracion: { momento: 'valoracion', texto: `Valoración ${n}` },
    recursos: [{ titulo: `Material ${n}`, tipo: 'material' }],
  },
})

const planDeArea = (area, anio, semanas) => ({
  area,
  temasPorAnio: { [anio]: [] },
  planPorAnio: { [anio]: { area, semanas } },
})

describe('momentosDeAnio', () => {
  it('extrae los cuatro momentos de la secuencia del catálogo', () => {
    const areas = [planDeArea('Matemática', '1°', [semanaDelCatalogo(1)])]
    const texto = momentosDeAnio(areas, '1°')

    expect(texto).not.toBe('')
    for (const m of ['Práctica 1', 'Teoría 1', 'Producción 1', 'Valoración 1']) {
      expect(texto).toContain(m)
    }
  })

  it('rotula cada bloque con su área y numera las semanas', () => {
    const areas = [
      planDeArea('Matemática', '1°', [semanaDelCatalogo(1), semanaDelCatalogo(2)]),
      planDeArea('Comunicación y Lenguajes', '1°', [semanaDelCatalogo(3)]),
    ]
    const texto = momentosDeAnio(areas, '1°')

    expect(texto).toContain('MATEMÁTICA')
    expect(texto).toContain('COMUNICACIÓN Y LENGUAJES')
    expect(texto).toContain('Semana 1')
    expect(texto).toContain('Semana 2')
  })

  it('diferencia por año: cada año trae los suyos', () => {
    const areas = [
      {
        area: 'Matemática',
        planPorAnio: {
          '1°': { semanas: [semanaDelCatalogo(1)] },
          '3°': { semanas: [semanaDelCatalogo(9)] },
        },
      },
    ]
    expect(momentosDeAnio(areas, '1°')).toContain('Práctica 1')
    expect(momentosDeAnio(areas, '1°')).not.toContain('Práctica 9')
    expect(momentosDeAnio(areas, '3°')).toContain('Práctica 9')
  })

  it('omite las semanas sin secuencia en vez de dejar huecos', () => {
    const areas = [
      planDeArea('Matemática', '1°', [
        { contenido: { titulo: 'X' }, secuencia: null, periodos: null },
        semanaDelCatalogo(2),
      ]),
    ]
    const texto = momentosDeAnio(areas, '1°')
    expect(texto).toContain('Práctica 2')
    expect(texto).not.toContain('Semana 1')
  })

  it('devuelve cadena vacía sin datos, sin reventar', () => {
    expect(momentosDeAnio([], '1°')).toBe('')
    expect(momentosDeAnio(undefined, '1°')).toBe('')
    expect(momentosDeAnio([{ area: 'X', planPorAnio: {} }], '1°')).toBe('')
  })
})

describe('recursosDeAnio y periodosDeAnio siguen leyendo la misma forma', () => {
  it('toma los materiales de la secuencia', () => {
    const areas = [planDeArea('Matemática', '1°', [semanaDelCatalogo(1)])]
    expect(recursosDeAnio(areas, '1°')).toContain('Material 1')
  })

  it('suma los periodos del año', () => {
    const areas = [planDeArea('Matemática', '1°', [semanaDelCatalogo(1), semanaDelCatalogo(2)])]
    expect(periodosDeAnio(areas, '1°')).toBeGreaterThan(0)
  })
})

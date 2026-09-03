import { describe, it, expect, vi, beforeEach } from 'vitest'

/**
 * Los temas que se abren de un módulo de BTH o CEA no existen en el catálogo:
 * su id compone el del módulo («4321#2»). Mandarlo a Postgres hacía FALLAR la
 * consulta entera —no puede comparar ese texto con la columna—, la promesa se
 * rechazaba y el PDC salía sin ninguna semana. Así lo reportó el maestro:
 * «elegí Mecánica 4to, elegí dos temas y no se genera nada».
 *
 * Esto fija las dos mitades del arreglo: que el id compuesto no llegue a la
 * consulta, y que el tema herede las secuencias de SU módulo, que sí está en el
 * catálogo.
 */

const consultado = { ids: null }

// BTH tal como está en la base HOY: cero secuencias didácticas (0 de 1.295),
// pero con sus momentos formativos y sus criterios por área. De ahí sale el
// relleno que arma las cuatro semanas.
const DATOS = {
  cat_secuencias_didacticas: [],
  cat_momentos_formativos: ['Práctica', 'Teoría', 'Valoración', 'Producción'].flatMap((m) => [
    { momento: m, texto: `${m}: partimos del taller de mecánica` },
    { momento: m, texto: `${m}: segunda opción del área` },
  ]),
  cat_criterios_evaluacion: [
    { dimension: 'SER', texto: 'Cuida las herramientas del taller' },
    { dimension: 'SABER', texto: 'Reconoce los instrumentos de medición' },
    { dimension: 'HACER', texto: 'Mide con el calibrador' },
  ],
}

vi.mock('./supabase.js', () => {
  const hacerCadena = (tabla) => {
    const respuesta = { data: DATOS[tabla] ?? [], error: null }
    const cadena = {
      select: () => cadena,
      eq: () => cadena,
      order: () => cadena,
      limit: () => cadena,
      // El objetivo holístico y el de aprendizaje se piden con maybeSingle;
      // aquí no hay ninguno y la app degrada con elegancia, que es justo lo que
      // pasa hoy en BTH.
      neq: () => cadena,
      not: () => cadena,
      or: () => cadena,
      maybeSingle: () => Promise.resolve({ data: null, error: null }),
      single: () => Promise.resolve({ data: null, error: null }),
      in: (_columna, ids) => {
        if (tabla === 'cat_secuencias_didacticas') consultado.ids = ids
        return cadena
      },
      then: (r) => Promise.resolve(respuesta).then(r),
    }
    return cadena
  }
  return { supabase: { from: hacerCadena }, authReady: Promise.resolve() }
})

const { fetchSecuenciasPorContenidos, autoCompletarPorTemas } = await import(
  './catalogoQueries.js'
)

beforeEach(() => {
  consultado.ids = null
})

describe('las secuencias de un tema abierto de un módulo', () => {
  it('el id compuesto NUNCA llega a la consulta', async () => {
    await fetchSecuenciasPorContenidos(['4321#1', '4321#2'])
    // Sin ids reales no hay ni consulta que hacer.
    expect(consultado.ids).toBeNull()
  })

  it('los ids reales sí pasan, y los compuestos se quedan fuera', async () => {
    await fetchSecuenciasPorContenidos([101, '4321#2', 102])
    expect(consultado.ids).toEqual([101, 102])
  })

  it('devuelve un mapa vacío en vez de reventar', async () => {
    const mapa = await fetchSecuenciasPorContenidos(['4321#2'])
    expect(mapa instanceof Map).toBe(true)
    expect(mapa.size).toBe(0)
  })

  it('no se atraganta con nulos', async () => {
    expect((await fetchSecuenciasPorContenidos([null, undefined])).size).toBe(0)
    expect((await fetchSecuenciasPorContenidos()).size).toBe(0)
  })
})

describe('el PDC de BTH se arma con temas abiertos de un módulo', () => {
  // El caso exacto que se reportó: Mecánica Automotriz, 4° año, dos temas
  // sacados del mismo módulo. Antes salía sin una sola semana.
  const TEMAS = [
    { id: '4321#1', idModulo: 4321, titulo: 'Fundamentos de mecánica de banco', descripcion: 'Limado' },
    { id: '4321#2', idModulo: 4321, titulo: 'Fundamentos de la metrología', descripcion: 'Calibrador' },
  ]
  const CTX = { nivel: 'BTH', area: 'Mecánica Automotriz', grado: '4°', trimestre: 1 }

  it('no revienta: antes la consulta fallaba y no devolvía nada', async () => {
    const plan = await autoCompletarPorTemas(CTX, TEMAS)
    expect(plan).toBeTruthy()
    expect(plan.semanas).toHaveLength(4)
  })

  it('las cuatro semanas salen con contenido, no en blanco', async () => {
    const { semanas } = await autoCompletarPorTemas(CTX, TEMAS)
    for (const s of semanas) {
      // Cada semana trae su tema y sus cuatro momentos: es lo que llena el PDC.
      expect(s.contenido?.titulo).toBeTruthy()
      expect(s.secuencia?.practica?.texto).toBeTruthy()
      expect(s.secuencia?.teoria?.texto).toBeTruthy()
      expect(s.secuencia?.criterios?.length).toBeGreaterThan(0)
    }
  })

  it('las semanas llevan el título del TEMA, no el del módulo', async () => {
    const { semanas } = await autoCompletarPorTemas(CTX, TEMAS)
    const texto = semanas.map((s) => s.contenido?.titulo).join(' | ')
    expect(texto).toContain('Fundamentos de mecánica de banco')
    expect(texto).toContain('Fundamentos de la metrología')
  })
})

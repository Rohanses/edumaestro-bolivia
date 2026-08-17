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

const { accionCentral, momentosDeAnio, periodosDeAnio, recursosDeAnio, topeAccion } = await import(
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

  it('rotula cada bloque con su área y agrupa las semanas por momento', () => {
    const areas = [
      planDeArea('Matemática', '1°', [semanaDelCatalogo(1), semanaDelCatalogo(2)]),
      planDeArea('Comunicación y Lenguajes', '1°', [semanaDelCatalogo(3)]),
    ]
    const texto = momentosDeAnio(areas, '1°')

    expect(texto).toContain('MATEMÁTICA')
    expect(texto).toContain('COMUNICACIÓN Y LENGUAJES')
    // Un renglón por momento con las semanas dentro, no un bloque por semana:
    // el reparto semanal ya está en la tabla de integración de contenidos.
    expect(texto).toContain('Práctica: Práctica 1; Práctica 2')
    expect(texto).not.toContain('Semana 1')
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
    expect(texto.split('\n').filter((l) => l.startsWith('Práctica:'))).toHaveLength(1)
  })

  it('conserva los cuatro momentos: se recorta el largo, nunca un momento', () => {
    const areas = [planDeArea('Matemática', '1°', [semanaDelCatalogo(1)])]
    const lineas = momentosDeAnio(areas, '1°', 6).split('\n')
    for (const m of ['Práctica:', 'Teoría:', 'Producción:', 'Valoración:']) {
      expect(lineas.some((l) => l.startsWith(m)), `falta ${m}`).toBe(true)
    }
  })

  it('no repite dos veces la misma actividad', () => {
    // Dos semanas del trimestre suelen traer la misma secuencia; listarla dos
    // veces alarga el documento sin decir nada nuevo.
    const areas = [planDeArea('Matemática', '1°', [semanaDelCatalogo(1), semanaDelCatalogo(1)])]
    const practica = momentosDeAnio(areas, '1°')
      .split('\n')
      .find((l) => l.startsWith('Práctica:'))
    expect(practica).toBe('Práctica: Práctica 1.')
  })
})

/**
 * El límite que motivó el resumen: con el texto íntegro del catálogo un aula de
 * tres años con cuatro áreas producía un PDC de ~28 hojas. La maestra lo
 * imprime y lo entrega firmado a su dirección, así que el largo del documento
 * es parte de que sirva.
 */
describe('el PDC multigrado tiene que caber en las hojas que se imprimen', () => {
  const MOMENTO_LARGO =
    'Partimos planteando preguntas sobre nuestra comunidad, cuántas familias reciclan y cómo viven los jóvenes la migración, y notamos que unas piden números y otras piden comprender vivencias. Registramos todo en el cuaderno de campo. (Práctica)'

  const semanaLarga = (n) => ({
    contenido: { id: `c${n}`, titulo: `Contenido ${n}` },
    periodos: 4,
    secuencia: {
      practica: { texto: `${n} ${MOMENTO_LARGO}` },
      teoria: { texto: `${n} ${MOMENTO_LARGO}` },
      produccion: { texto: `${n} ${MOMENTO_LARGO}` },
      valoracion: { texto: `${n} ${MOMENTO_LARGO}` },
      recursos: [],
    },
  })

  /** Cuatro áreas de cuatro semanas: el aula típica de un PDC multigrado. */
  const aulaTipica = (anio) =>
    ['Comunicación y Lenguajes', 'Matemática', 'Ciencias Sociales', 'Ciencias Naturales'].map(
      (area, i) =>
        planDeArea(area, anio, [
          semanaLarga(i * 4 + 1),
          semanaLarga(i * 4 + 2),
          semanaLarga(i * 4 + 3),
          semanaLarga(i * 4 + 4),
        ]),
    )

  it('resume a menos de la mitad de lo que trae el catálogo', () => {
    const areas = aulaTipica('1°')
    const integro = areas
      .flatMap((a) => a.planPorAnio['1°'].semanas)
      .map((s) => Object.values(s.secuencia).slice(0, 4).map((m) => m?.texto ?? '').join(''))
      .join('').length

    // Medido contra el catálogo real de Primaria: 48.648 → 20.472 caracteres.
    // En hojas el ahorro es mayor (28 → 8), porque también desaparecen los
    // rótulos «Semana N» y los renglones en blanco entre bloques.
    expect(momentosDeAnio(areas, '1°', 3).length).toBeLessThan(integro / 2)
  })

  it('cuantos más años atiende el aula, más corta la acción', () => {
    // Cada año repite la columna entera, así que el presupuesto se reparte.
    const areas = aulaTipica('1°')
    const dosAnios = momentosDeAnio(areas, '1°', 2).length
    const seisAnios = momentosDeAnio(areas, '1°', 6).length
    expect(seisAnios).toBeLessThan(dosAnios)
  })
})

describe('topeAccion', () => {
  it('reparte el presupuesto entre las columnas del documento', () => {
    expect(topeAccion(2)).toBeGreaterThan(topeAccion(3))
    expect(topeAccion(3)).toBeGreaterThan(topeAccion(6))
  })

  it('no baja de lo que hace falta para entender la actividad', () => {
    // Por debajo de ~70 caracteres la línea deja de decir qué se hace.
    expect(topeAccion(12)).toBeGreaterThanOrEqual(70)
    expect(topeAccion(0)).toBeLessThanOrEqual(150)
    expect(topeAccion(undefined)).toBeLessThanOrEqual(150)
  })
})

describe('accionCentral', () => {
  it('quita el nombre del momento con que el catálogo cierra cada texto', () => {
    // En el multigrado cada línea ya va rotulada: repetir «(Práctica)» al final
    // gasta espacio del documento diciendo lo que el rótulo ya dijo.
    expect(accionCentral('Abrimos la clase con una ronda. (Práctica)')).toBe(
      'Abrimos la clase con una ronda.',
    )
    expect(accionCentral('Cerramos con el círculo de reflexión. (Valoración)')).toBe(
      'Cerramos con el círculo de reflexión.',
    )
  })

  it('deja intacto lo que ya es corto', () => {
    expect(accionCentral('Medimos el patio con pasos.', 80)).toBe('Medimos el patio con pasos.')
  })

  it('prefiere cortar en un final de oración antes que a mitad de frase', () => {
    const texto = 'Medimos el patio con pasos. Después comparamos los resultados entre los grupos.'
    expect(accionCentral(texto, 45)).toBe('Medimos el patio con pasos.')
  })

  it('recorta en la palabra cuando ninguna oración entra', () => {
    const texto = 'Comparamos las notas de dos estudiantes con igual promedio pero distinto rendimiento.'
    const corto = accionCentral(texto, 40)
    expect(corto.length).toBeLessThanOrEqual(41)
    expect(corto.endsWith('…')).toBe(true)
    expect(corto).not.toContain('  ')
  })

  it('normaliza los saltos de línea del catálogo', () => {
    expect(accionCentral('Una línea\n  y otra')).toBe('Una línea y otra')
  })

  it('no revienta con texto vacío', () => {
    expect(accionCentral('')).toBe('')
    expect(accionCentral(null)).toBe('')
    expect(accionCentral(undefined)).toBe('')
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

import { describe, it, expect } from 'vitest'
import {
  ESCALA_CUALITATIVA,
  formulaValoracion,
  pdcsDelCurso,
  planDelTrimestre,
  puntajeDimension,
  tramosDelTrimestre,
  valoracionCualitativa,
} from './cuadernoPDC.js'

const curso = { level: 'Secundaria Comunitaria Productiva', grade: '2', parallel: 'A' }
const T3 = { inicio: '2026-09-01', fin: '2026-12-02' }

let n = 0
const pdc = (extra = {}) => ({
  id: `p${++n}`,
  nivel: 'Secundaria',
  grado: '2°',
  trimestre: 3,
  num_pdc: 1,
  created_at: `2026-09-${String(n).padStart(2, '0')}T10:00:00Z`,
  pdc_areas: [
    {
      area: 'Matemática',
      objetivoAprendizaje: 'Resolvemos problemas con fracciones.',
      criterios: {
        ser: ['Coopera en el grupo'],
        saber: ['Explica fracciones', 'Compara fracciones'],
        hacer: ['Resuelve problemas'],
      },
      semanas: [
        {
          contenido: 'Fracciones equivalentes\n• Simplificación',
          momentos: 'Partimos de repartir pan.',
        },
        { contenido: 'Suma de fracciones' },
        { contenido: 'Resta de fracciones' },
        { contenido: 'Problemas' },
      ],
    },
  ],
  ...extra,
})

describe('la calificación: cada criterio sobre el puntaje de su dimensión', () => {
  it('la dimensión es el promedio de sus criterios, como en el registro real', () => {
    // Filas del registro que compartió el usuario: Ser 8 y 10 → 9; Saber 45 y 40 → 43.
    expect(puntajeDimension([8, 10], 10)).toBe(9)
    expect(puntajeDimension([45, 40], 45)).toBe(43)
    expect(puntajeDimension([40, 35], 40)).toBe(38)
  })

  it('un promedio nunca pasa el peso de la dimensión', () => {
    expect(puntajeDimension([50], 45)).toBe(45)
  })

  it('sin notas no hay puntaje (no es un cero)', () => {
    expect(puntajeDimension([], 45)).toBeNull()
    expect(puntajeDimension(['', null], 45)).toBeNull()
  })

  it('la valoración sigue el Reglamento de Evaluación (Art. 50)', () => {
    expect(ESCALA_CUALITATIVA.map((e) => [e.sigla, e.hasta])).toEqual([
      ['ED', 50],
      ['DA', 68],
      ['DO', 84],
      ['DP', 100],
    ])
    expect([50, 51, 68, 69, 84, 85, 100].map(valoracionCualitativa)).toEqual([
      'ED',
      'DA',
      'DA',
      'DO',
      'DO',
      'DP',
      'DP',
    ])
    expect(valoracionCualitativa('')).toBe('')
    expect(formulaValoracion('P5')).toBe(
      'IF(P5="","",IF(P5<=50,"ED",IF(P5<=68,"DA",IF(P5<=84,"DO","DP"))))',
    )
  })
})

describe('qué PDC corresponde a cada curso', () => {
  it('coinciden nivel, grado, trimestre y área, y se usa la última versión de cada N°', () => {
    const viejo = pdc({ num_pdc: 1, created_at: '2026-09-01T00:00:00Z' })
    const nuevo = pdc({ num_pdc: 1, created_at: '2026-09-20T00:00:00Z' })
    const dos = pdc({ num_pdc: 2 })
    const otroGrado = pdc({ grado: '3°', num_pdc: 3 })
    const otroTrimestre = pdc({ trimestre: 2, num_pdc: 3 })
    const r = pdcsDelCurso([viejo, nuevo, dos, otroGrado, otroTrimestre], curso, {
      periodoId: 'trimestre-3',
      area: 'Matemática',
    })
    expect(r[1].id).toBe(nuevo.id)
    expect(r[2].id).toBe(dos.id)
    expect(r[3]).toBeNull()
  })

  it('el PDC del propio paralelo va primero; si falta, se usa el de otro paralelo, marcado', () => {
    const deB = pdc({ grado: '2° B' })
    const deA = pdc({ grado: '2° A', num_pdc: 2 })
    const deB2 = pdc({ grado: '2° B', num_pdc: 2 })
    const r = pdcsDelCurso([deB, deA, deB2], curso, {
      periodoId: 'trimestre-3',
      area: 'Matemática',
    })
    // PDC 1: sólo existe el de 2° B → se usa, marcado.
    expect(r[1].id).toBe(deB.id)
    expect(r[1].deParalelo).toBe('B')
    // PDC 2: existe el de 2° A → gana el propio.
    expect(r[2].id).toBe(deA.id)
    expect(r[2].deParalelo).toBeUndefined()
  })

  it('un PDC vacío se detecta y sólo se elige si no hay otro con contenido para ese N°', async () => {
    const { pdcVacio } = await import('./cuadernoPDC.js')
    const vacio = pdc({
      num_pdc: 2,
      created_at: '2026-09-30T00:00:00Z',
      pdc_areas: [
        {
          area: 'Matemática',
          criterios: { ser: [], saber: [], hacer: [] },
          semanas: [{ contenido: '' }, {}, {}, {}],
        },
      ],
    })
    const lleno = pdc({ num_pdc: 2, created_at: '2026-09-01T00:00:00Z' })
    expect(pdcVacio(vacio, 'Matemática')).toBe(true)
    expect(pdcVacio(lleno, 'Matemática')).toBe(false)
    // El vacío es más reciente, pero gana el que tiene contenido.
    expect(
      pdcsDelCurso([vacio, lleno], curso, { periodoId: 'trimestre-3', area: 'Matemática' })[2].id,
    ).toBe(lleno.id)
    // Si es el único, se elige igual (y la pantalla lo marca en rojo).
    expect(
      pdcsDelCurso([vacio], curso, { periodoId: 'trimestre-3', area: 'Matemática' })[2].id,
    ).toBe(vacio.id)
  })

  it('un PDC de BTH sirve para un curso de Secundaria', () => {
    const r = pdcsDelCurso([pdc({ nivel: 'BTH' })], curso, {
      periodoId: 'trimestre-3',
      area: 'Matemática',
    })
    expect(r[1]).not.toBeNull()
  })
})

describe('el trimestre repartido en PDC y semanas', () => {
  it('cada PDC ocupa un tercio del trimestre y cada tercio sus 4 semanas', () => {
    const tramos = tramosDelTrimestre(T3, {})
    expect(tramos).toHaveLength(12)
    expect(tramos[0]).toMatchObject({ num: 1, semana: 1, desde: '2026-09-01' })
    expect(tramos.at(-1)).toMatchObject({ num: 3, semana: 4, hasta: '2026-12-02' })
    // Sin huecos ni solapes entre tramos.
    for (let i = 1; i < tramos.length; i += 1)
      expect(tramos[i].desde > tramos[i - 1].hasta).toBe(true)
  })

  it('usa las fechas propias del PDC si son creíbles; las del trimestre entero, no', () => {
    const propias = pdc({ fecha_inicio: '2026-09-07', fecha_fin: '2026-10-02' })
    expect(tramosDelTrimestre(T3, { 1: propias })[0].desde).toBe('2026-09-07')
    const trimestreEntero = pdc({ fecha_inicio: '2026-09-01', fecha_fin: '2026-12-02' })
    expect(tramosDelTrimestre(T3, { 1: trimestreEntero })[3].hasta < '2026-10-15').toBe(true)
  })
})

describe('lo que llega al cuaderno', () => {
  const plan = planDelTrimestre({
    pdcs: [pdc({ num_pdc: 1 }), pdc({ num_pdc: 2 })],
    curso,
    periodoId: 'trimestre-3',
    rango: T3,
    fechas: ['2026-09-02', '2026-09-09', '2026-10-05'],
    area: 'Matemática',
  })

  it('el tema de cada fecha sale de la clase que le toca, no del día del calendario', () => {
    // Tres clases repartidas en las 12 semanas: la 1.ª abre el PDC 1 y la 2.ª el PDC 2.
    expect(plan.temaPorFecha['2026-09-02']).toEqual({
      num: 1,
      semana: 1,
      tema: 'Fracciones equivalentes',
    })
    expect(plan.temaPorFecha['2026-09-09']).toMatchObject({ num: 2, semana: 1 })
  })

  it('el avance trae las 12 semanas y marca las del PDC que falta', () => {
    expect(plan.avance).toHaveLength(12)
    expect(plan.faltan).toEqual([3])
    expect(plan.avance.filter((a) => !a.tienePdc)).toHaveLength(4)
    expect(plan.avance[0].actividad).toBe('Partimos de repartir pan.')
  })

  it('los criterios son los de los PDC, sin repetir el mismo texto', () => {
    // Los dos PDC traen los mismos criterios: cada uno cuenta una vez.
    expect(plan.criterios.saber.map((c) => c.texto)).toEqual([
      'Explica fracciones',
      'Compara fracciones',
    ])
    expect(plan.totalCriterios).toBe(4)
  })

  it('sin ningún PDC ese trimestre, el cuaderno sigue como antes', () => {
    expect(
      planDelTrimestre({
        pdcs: [],
        curso,
        periodoId: 'trimestre-3',
        rango: T3,
        area: 'Matemática',
      }),
    ).toBeNull()
  })
})

describe('el campo de saberes sale del área', () => {
  it('reconoce las áreas de Primaria y de Secundaria', async () => {
    const { campoDelArea } = await import('./cuadernoPDC.js')
    expect(campoDelArea('Educación Física y Deportes')).toBe('Comunidad y Sociedad')
    expect(campoDelArea('Física')).toBe('Vida Tierra Territorio')
    expect(campoDelArea('Química')).toBe('Vida Tierra Territorio')
    expect(campoDelArea('Biología - Geografía')).toBe('Vida Tierra Territorio')
    expect(campoDelArea('Lengua Extranjera')).toBe('Comunidad y Sociedad')
    expect(campoDelArea('Matemática')).toBe('Ciencia Tecnología y Producción')
    expect(campoDelArea('Técnica Tecnológica General')).toBe('Ciencia Tecnología y Producción')
    expect(campoDelArea('Cosmovisiones, Filosofía y Psicología')).toBe('Cosmos y Pensamiento')
    expect(campoDelArea('Valores, Espiritualidades y Religiones')).toBe('Cosmos y Pensamiento')
    expect(campoDelArea('Educación Musical')).toBe('Comunidad y Sociedad')
    expect(campoDelArea('')).toBe('')
  })
})

describe('la asistencia en el SER', () => {
  it('licencia no descuenta, falta sí, y 3 retrasos son una falta', async () => {
    const { puntajeAsistencia, formulaAsistencia, COLUMNAS_FIJAS_SER } =
      await import('./cuadernoPDC.js')
    // El ejemplo acordado con el usuario: 16 clases, 2 F y 3 R → 13/16 → 8.
    expect(puntajeAsistencia({ clases: 16, faltas: 2, retrasos: 3 })).toBe(8)
    expect(puntajeAsistencia({ clases: 16, faltas: 0, retrasos: 2 })).toBe(10)
    expect(puntajeAsistencia({ clases: 10, faltas: 20 })).toBe(0)
    expect(puntajeAsistencia({ clases: 0 })).toBeNull()
    expect(formulaAsistencia('A1', 'B1', 'C1')).toBe(
      'IF(N(A1)=0,"",MAX(0,ROUND(10*(A1-N(B1)-INT(N(C1)/3))/A1,0)))',
    )
    expect(COLUMNAS_FIJAS_SER.map((c) => c.clave)).toEqual(['asistencia', 'participacion'])
  })
})

describe('el trimestre repartido por clases', () => {
  const fechas = (n) =>
    Array.from({ length: n }, (_, i) => `2026-09-${String(i + 1).padStart(2, '0')}`)

  it('13 clases: una por semana y la sobrante en la última', async () => {
    const { tramosPorClases } = await import('./cuadernoPDC.js')
    const t = tramosPorClases(fechas(13))
    expect(t).toHaveLength(12)
    expect(t.map((x) => x.fechas.length).reduce((a, b) => a + b, 0)).toBe(13)
    expect(t.map((x) => x.fechas.length).every((n) => n >= 1)).toBe(true)
    expect(t[0]).toMatchObject({ num: 1, semana: 1 })
    expect(t.at(-1)).toMatchObject({ num: 3, semana: 4 })
    // Ninguna clase se pierde ni se repite, y van en orden.
    expect(t.flatMap((x) => x.fechas)).toEqual(fechas(13))
  })

  it('con menos clases que semanas, algunas semanas quedan sin fecha', async () => {
    const { tramosPorClases } = await import('./cuadernoPDC.js')
    const t = tramosPorClases(fechas(8))
    expect(t.filter((x) => x.fechas.length === 0)).toHaveLength(4)
    expect(t.flatMap((x) => x.fechas)).toEqual(fechas(8))
  })

  it('el tema del día sale de la clase que le toca, no del día del calendario', async () => {
    const { planDelTrimestre } = await import('./cuadernoPDC.js')
    const plan = planDelTrimestre({
      pdcs: [pdc({ num_pdc: 1 }), pdc({ num_pdc: 2 }), pdc({ num_pdc: 3 })],
      curso,
      periodoId: 'trimestre-3',
      rango: T3,
      fechas: fechas(12),
      area: 'Matemática',
    })
    // 12 clases → una por semana: la 5.ª clase es la semana 1 del PDC 2.
    expect(plan.temaPorFecha['2026-09-05']).toMatchObject({ num: 2, semana: 1 })
    expect(plan.temaPorFecha['2026-09-12']).toMatchObject({ num: 3, semana: 4 })
  })
})

describe('el área del PDC y la del cuaderno', () => {
  it('acepta el nombre largo y el corto, pero no dos áreas distintas', async () => {
    const { coincidenciaArea, areaDelPDC } = await import('./cuadernoPDC.js')
    const deEF = pdc({ pdc_areas: [{ area: 'Educación Física', semanas: [], criterios: {} }] })
    expect(coincidenciaArea(deEF, 'Educación Física y Deportes')).toBe('parecida')
    expect(areaDelPDC(deEF, 'Educación Física y Deportes')?.area).toBe('Educación Física')
    expect(coincidenciaArea(pdc(), 'Matemática')).toBe('exacta')
    const deSociales = pdc({
      pdc_areas: [{ area: 'Ciencias Sociales', semanas: [], criterios: {} }],
    })
    expect(coincidenciaArea(deSociales, 'Ciencias Naturales')).toBeNull()
    expect(areaDelPDC(deSociales, 'Ciencias Naturales')).toBeNull()
  })
})

describe('la revisión de los PDC antes de descargar', async () => {
  const { revisarPdcsDelCurso } = await import('./cuadernoPDC.js')
  const EF = 'Educación Física y Deportes'
  const area = (tema) => ({
    area: EF,
    criterios: { ser: ['a'], saber: ['b'], hacer: ['c'] },
    semanas: [1, 2, 3, 4].map((i) => ({ contenido: `${tema} ${i}`, momentos: 'x' })),
  })
  const pdc = (id, num, inicio, fin, extra = {}) => ({
    id,
    nivel: 'Primaria',
    grado: '6° A',
    trimestre: 3,
    num_pdc: num,
    fecha_inicio: inicio,
    fecha_fin: fin,
    created_at: `2026-09-0${num}`,
    pdc_areas: [area(`Tema ${num}`)],
    ...extra,
  })
  const curso = { id: 'c6a', level: 'Primaria', grade: '6', parallel: 'A' }
  const periodo = { id: 'trimestre-3' }
  // Una clase por semana del 1/9 al 17/11: 12 semanas, 4 por PDC.
  const fechas = Array.from({ length: 12 }, (_, i) => {
    const d = new Date('2026-09-01T12:00:00')
    d.setDate(d.getDate() + 7 * i)
    return d.toISOString().slice(0, 10)
  })
  const plan = (pdcs) =>
    planDelTrimestre({ pdcs, curso, periodoId: 'trimestre-3', fechas, area: EF })

  it('el caso del usuario: el PDC de octubre guardado como N° 3 se ofrece como PDC 2', () => {
    const pdcs = [
      pdc('p1', 1, '2026-09-01', '2026-09-22'),
      pdc('p3', 3, '2026-09-29', '2026-10-20'),
    ]
    const r = revisarPdcsDelCurso({ curso, periodo, plan: plan(pdcs), pdcs, area: EF })
    expect(r).toHaveLength(1)
    expect(r[0]).toMatchObject({ tipo: 'numero', num: 2 })
    expect(r[0].candidato.id).toBe('p3')
    expect(r[0].texto).toMatch(/PDC N° 3 va del 29\/09 al 20\/10.*PDC 2/)
  })

  it('sin uno que calce por fechas, dice que falta y cuándo', () => {
    const pdcs = [pdc('p1', 1, '2026-09-01', '2026-09-22')]
    const r = revisarPdcsDelCurso({ curso, periodo, plan: plan(pdcs), pdcs, area: EF })
    expect(r.map((x) => [x.tipo, x.num])).toEqual([
      ['falta', 2],
      ['falta', 3],
    ])
    expect(r[0].texto).toMatch(/Falta el PDC 2 \(del 29\/09 al 20\/10\)/)
  })

  it('guardado sin armar y de otro nivel, cada uno con su motivo', () => {
    const vacio = pdc('v2', 2, '', '', { pdc_areas: [{ area: EF, semanas: [], criterios: {} }] })
    const pdcs = [pdc('p1', 1, '', ''), vacio, pdc('p3', 3, '', '')]
    const r = revisarPdcsDelCurso({ curso, periodo, plan: plan(pdcs), pdcs, area: EF })
    expect(r.map((x) => [x.tipo, x.num])).toEqual([['vacio', 2]])
    const secundaria = pdc('s2', 2, '', '', { nivel: 'Secundaria' })
    const elegido = planDelTrimestre({
      pdcs: [...pdcs, secundaria],
      curso,
      periodoId: 'trimestre-3',
      fechas,
      area: EF,
      elegidos: { 1: pdcs[0], 2: secundaria, 3: pdcs[2] },
    })
    expect(revisarPdcsDelCurso({ curso, periodo, plan: elegido, pdcs, area: EF })[0]).toMatchObject(
      {
        tipo: 'nivel',
        num: 2,
      },
    )
  })

  it('todo bien, nada que avisar', () => {
    const pdcs = [pdc('p1', 1, '', ''), pdc('p2', 2, '', ''), pdc('p3', 3, '', '')]
    expect(revisarPdcsDelCurso({ curso, periodo, plan: plan(pdcs), pdcs, area: EF })).toEqual([])
  })

  it('un PDC guardado en otro trimestre se reconoce por sus fechas', () => {
    const pdcs = [
      pdc('p1', 1, '2026-09-01', '2026-09-22'),
      pdc('t2', 2, '2026-09-29', '2026-10-20', { trimestre: 2 }),
      pdc('p3', 3, '2026-11-03', '2026-11-24'),
    ]
    const r = revisarPdcsDelCurso({ curso, periodo, plan: plan(pdcs), pdcs, area: EF })
    expect(r).toHaveLength(1)
    expect(r[0]).toMatchObject({ tipo: 'numero', num: 2 })
    expect(r[0].candidato.id).toBe('t2')
    expect(r[0].texto).toMatch(/guardado en el 2\.er trimestre/)
  })

  it('uno de Secundaria nunca se ofrece para un curso de Primaria', () => {
    const pdcs = [
      pdc('p1', 1, '2026-09-01', '2026-09-22'),
      pdc('s2', 2, '2026-09-29', '2026-10-20', { nivel: 'Secundaria' }),
      pdc('p3', 3, '2026-11-03', '2026-11-24'),
    ]
    const r = revisarPdcsDelCurso({ curso, periodo, plan: plan(pdcs), pdcs, area: EF })
    expect(r.map((x) => [x.tipo, x.num])).toEqual([['falta', 2]])
    expect(r[0].texto).toMatch(/no hay uno de Primaria 6°/)
  })

  it('si faltan PDC en un mes con notas, avisa que siguen guardadas', () => {
    const pdcs = [pdc('p1', 1, '2026-09-01', '2026-09-22')]
    const notasCurso = { [fechas[5]]: { k: { x: 'S' } }, [fechas[6]]: { k: { x: 'S' } } }
    const r = revisarPdcsDelCurso({ curso, periodo, plan: plan(pdcs), pdcs, area: EF, notasCurso })
    expect(r[0].texto).toMatch(/notas en 2 clases de esas fechas: están guardadas/)
  })
})

describe('un PDC para varios paralelos', () => {
  // Pedido del usuario (05-10-2026): un mismo plan para 4° A, B y C.
  const pdc = (grado) => ({
    id: grado,
    nivel: 'Primaria',
    grado,
    trimestre: 3,
    num_pdc: 1,
    created_at: '2026-09-01',
    pdc_areas: [{ area: 'Matemática', criterios: { ser: ['a'] }, semanas: [{ contenido: 'x' }] }],
  })
  const curso = (p) => ({ id: p, level: 'Primaria', grade: '4', parallel: p })
  it('«4° A, B y C» es propio de A, B y C, y no de D', () => {
    const pdcs = [pdc('4° A, B y C')]
    for (const p of ['A', 'B', 'C']) {
      const r = pdcsDelCurso(pdcs, curso(p), { periodoId: 'trimestre-3', area: 'Matemática' })
      expect(r[1]?.deParalelo, p).toBeUndefined()
    }
    const d = pdcsDelCurso(pdcs, curso('D'), { periodoId: 'trimestre-3', area: 'Matemática' })
    expect(d[1].deParalelo).toBe('A, B, C')
  })
})

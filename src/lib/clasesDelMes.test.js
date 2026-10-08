import { describe, it, expect } from 'vitest'
import {
  clasesDelPeriodo,
  columnasDelRegistro,
  criterioDe,
  mesesDelCurso,
  rotuloDeClase,
  rotulosDelRegistro,
} from './clasesDelMes.js'
import { planDelTrimestre } from './cuadernoPDC.js'

const curso = { level: 'Primaria', grade: '5', parallel: 'A' }
const T3 = { inicio: '2026-09-01', fin: '2026-12-02' }
const area = 'Educación Física y Deportes'

const pdc = (num, tema) => ({
  id: `p${num}`,
  nivel: 'Primaria',
  grado: '5°',
  trimestre: 3,
  num_pdc: num,
  created_at: `2026-09-0${num}`,
  pdc_areas: [
    {
      area,
      objetivoAprendizaje: 'Desarrollamos habilidades del voleibol en juegos cooperativos.',
      criterios: { ser: ['Coopera'], saber: ['Reconoce las reglas'], hacer: ['Ejecuta el voleo'] },
      semanas: [1, 2, 3, 4].map((s) => ({
        contenido: `${tema} ${s}`,
        momentos: `Practicamos ${tema} en parejas, semana ${s}.`,
      })),
    },
  ],
})

// Doce clases: una por semana, como el usuario (2 periodos por semana).
const fechas = Array.from({ length: 12 }, (_, i) => `2026-09-${String(i + 1).padStart(2, '0')}`)
const plan = planDelTrimestre({
  pdcs: [
    pdc(1, 'Voleibol: el voleo'),
    pdc(2, 'Voleibol: el saque'),
    pdc(3, 'Voleibol: el partido'),
  ],
  curso,
  periodoId: 'trimestre-3',
  rango: T3,
  fechas,
  area,
})

describe('el cronograma diario que sale del PDC mensual', () => {
  const clases = clasesDelPeriodo({ plan, fechas, curso, area })

  it('una ficha por clase, con el tema de la semana que le toca', () => {
    expect(clases).toHaveLength(12)
    expect(clases[0]).toMatchObject({ numero: 1, fecha: fechas[0], num: 1, semana: 1 })
    expect(clases[0].tema).toContain('Voleibol: el voleo')
    expect(clases[4]).toMatchObject({ num: 2, semana: 1 })
    expect(rotuloDeClase(clases[4])).toBe('PDC 2 · semana 1')
  })

  /**
   * Evidencias (07-10-2026): cada clase califica UNA cosa en la cancha y, al
   * pasar lista, la tarea de la clase anterior; la última del mes es la
   * evaluación del PDC. Todo va a una de las 5 casillas de su dimensión.
   */
  it('con guía de vóley: la cancha hoy y la tarea de la clase anterior al pasar lista', () => {
    const [primera, segunda] = clases
    expect(primera.guia).toBeTruthy()
    const enCancha = primera.productos.filter((p) => p.dimension === 'hacer')
    expect(enCancha).toHaveLength(1)
    expect(primera.productos.some((p) => p.cuando === 'Al pasar lista')).toBe(false)
    const revision = segunda.productos.filter((p) => p.cuando === 'Al pasar lista')
    expect(revision.length).toBeGreaterThanOrEqual(1)
    expect(revision.every((p) => p.id.startsWith(`${primera.guia.id}:`))).toBe(true)
  })

  it('la última clase de cada PDC es su evaluación: lección, estaciones y cuaderno', () => {
    const cuarta = clases[3]
    const casillas = cuarta.productos.map((p) => p.casilla)
    expect(casillas).toEqual(expect.arrayContaining(['lecciones', 'marcas', 'cuaderno']))
  })

  /**
   * El registro principal sigue POR CRITERIO DEL PDC (usuario, 07-10-2026): la
   * hoja de clase lleva los trabajos del día y cada casilla del registro es el
   * promedio de los trabajos de su criterio. Si no entran en 5, se agrupan por
   * PDC. La evaluación final y la demostración ocupan una casilla más.
   */
  it('cada trabajo va a una casilla de criterio del PDC, y la evaluación final suma en la suya', () => {
    const rot = rotulosDelRegistro(plan, clases)
    const criteriosSaber = plan.criterios.saber.length
    expect(rot.saber).toHaveLength(criteriosSaber + 1)
    expect(rot.saber.at(-1)).toBe('Evaluación final')
    for (const c of clases)
      for (const p of c.productos.filter((x) => x.dimension !== 'ser')) {
        expect(p.criterio, p.id).toBeGreaterThanOrEqual(0)
        expect(p.criterio, p.id).toBeLessThan(rot[p.dimension].length)
      }
    const final = clases.at(-1).productos.find((p) => p.id === 'final:leccion')
    expect(final?.criterio).toBe(criteriosSaber)
    expect(clases.slice(0, -1).some((c) => c.productos.some((p) => p.id === 'final:leccion'))).toBe(false)
  })

  it('el proyecto: ensayos en las clases previas y la demostración con su cotejo', () => {
    const proyectos = { x: { id: 'x', nombre: 'Rítmica', fecha: fechas[11], cursoIds: [curso.id] } }
    const conProyecto = clasesDelPeriodo({ plan, fechas, curso: { ...curso, id: 'c1' }, area, proyectos: { x: { ...proyectos.x, cursoIds: ['c1'] } } })
    const ensayos = conProyecto.filter((c) => c.ensayo)
    expect(ensayos.length).toBeGreaterThanOrEqual(6)
    const demo = conProyecto.at(-1).productos.find((p) => p.casilla === 'demostracion')
    expect(demo?.items?.length).toBe(4)
    expect(rotulosDelRegistro(plan, conProyecto).hacer.at(-1)).toBe('Demostración')
  })

  it('el Ser sigue con su criterio del PDC', () => {
    const ser = clases[0].productos.find((p) => p.dimension === 'ser')
    expect(ser).toBeTruthy()
    expect(ser.casilla).toBeUndefined()
  })

  it('las cuatro clases de un mismo PDC no evalúan siempre lo mismo', () => {
    const delMes = clases.slice(0, 4).map((c) => c.productos[0].id)
    expect(new Set(delMes).size).toBe(4)
  })

  it('sin guía para el tema, sigue el catálogo general: cuerpo, cuaderno y actitud', () => {
    const sinGuia = clasesDelPeriodo({ plan, fechas, curso, area: 'Matemática' })
    expect(sinGuia[0].guia).toBeNull()
    expect(sinGuia[0].productos.map((p) => p.dimension)).toEqual(['hacer', 'saber', 'ser'])
  })

  /**
   * Hubo una semana (23 al 24-09-2026) en que el registro rápido evaluaba con
   * el catálogo general. Esas notas no se pierden: la clase ya marcada sigue
   * con sus casillas de entonces.
   */
  it('una clase ya evaluada con el catálogo lo conserva', () => {
    // 'ef-voleo' es del catálogo de Ed. Física y es lo que proponía la 1.ª clase.
    const notasCurso = { [fechas[0]]: { est1: { 'ef-voleo': '5' } } }
    const despues = clasesDelPeriodo({ plan, fechas, curso, area, notasCurso })
    expect(despues[0].guia).toBeNull()
    expect(despues[0].productos.some((p) => p.id === 'ef-voleo')).toBe(true)
    expect(despues[1].guia).toBeTruthy() // las demás, con su guía
  })

  it('la meta que el maestro ajustó para su curso manda en lo que no es evidencia', () => {
    // Las evidencias se cuentan sobre un total fijo (aciertos, puntos del
    // cotejo); la meta editable queda para el catálogo y las familias sin
    // evidencias escritas.
    const sinGuia = clasesDelPeriodo({ plan, fechas, curso, area: 'Matemática' })
    const conteo = sinGuia.flatMap((c) => c.productos).find((p) => p.medicion === 'conteo')
    if (!conteo) return
    const ajustada = clasesDelPeriodo({ plan, fechas, curso, area: 'Matemática', metas: { [conteo.id]: 4 } })
    const mismo = ajustada.flatMap((c) => c.productos).find((p) => p.id === conteo.id)
    expect(mismo.meta).toBe(4)
  })
})

describe('cada nota va a un criterio del PDC, que es su casilla en el registro', () => {
  const planConCriterios = {
    criterios: {
      ser: [
        { num: 1, texto: 'S1' },
        { num: 1, texto: 'S2' },
        { num: 2, texto: 'S3' },
      ],
      saber: [{ num: 1, texto: 'A' }],
      hacer: [],
    },
  }

  it('con 2 criterios y 4 clases: las dos primeras al 1.º y las dos últimas al 2.º', () => {
    const indices = [0, 1, 2, 3].map((posicion) =>
      criterioDe(planConCriterios, { num: 1, dimension: 'ser', posicion, total: 4 }),
    )
    expect(indices).toEqual([0, 0, 1, 1])
  })

  it('el índice es el del registro: el criterio del PDC 2 es la casilla 3', () => {
    expect(criterioDe(planConCriterios, { num: 2, dimension: 'ser', posicion: 0, total: 4 })).toBe(
      2,
    )
  })

  it('sin criterio en el PDC, la nota no tiene casilla', () => {
    expect(
      criterioDe(planConCriterios, { num: 1, dimension: 'hacer', posicion: 0, total: 4 }),
    ).toBeNull()
  })

  it('los meses del curso renumeran sus clases desde 1', () => {
    const meses = mesesDelCurso({ periodos: [{ id: 'trimestre-3', plan, fechas }], curso, area })
    expect(meses).toHaveLength(3)
    expect(meses[1].id).toBe('trimestre-3-2')
    expect(meses[1].clases.map((c) => c.numero)).toEqual([1, 2, 3, 4])
  })
})

describe('bordes', () => {
  it('sin fechas no hay cronograma, y sin PDC la ficha lo dice', () => {
    expect(clasesDelPeriodo({ plan, fechas: [], curso, area })).toEqual([])
    expect(rotuloDeClase({})).toBe('Sin PDC conectado')
  })
})

describe('cambiar el PDC después de haber evaluado', () => {
  const curso = { id: 'c', grade: '5', level: 'Primaria', students: [{ name: 'ANA' }] }
  const fechas = ['2026-10-01', '2026-10-08']
  const plan = (tema) => ({
    avance: fechas.map((f, i) => ({
      num: 1,
      semana: i + 1,
      contenido: tema,
      tienePdc: true,
      fechas: [f],
    })),
    criterios: {
      ser: [{ num: 1, texto: 's' }],
      saber: [{ num: 1, texto: 'a' }],
      hacer: [{ num: 1, texto: 'h' }],
    },
  })
  const antes = clasesDelPeriodo({
    plan: plan('Voleibol: voleo de dedos'),
    fechas,
    curso,
    area: 'Educación Física',
  })

  it('la clase sin notas toma la guía del PDC nuevo', () => {
    const despues = clasesDelPeriodo({
      plan: plan('Baloncesto: el dribling'),
      fechas,
      curso,
      area: 'Educación Física',
    })
    expect(antes[1].guia.familia).not.toBe(despues[1].guia.familia)
  })

  it('la clase ya evaluada conserva su guía: sus notas no se pierden', () => {
    const p = antes[0].productos[0]
    const notasCurso = { [fechas[0]]: { ana: { [p.id]: 'S' } } }
    const despues = clasesDelPeriodo({
      plan: plan('Baloncesto: el dribling'),
      fechas,
      curso,
      area: 'Educación Física',
      notasCurso,
    })
    expect(despues[0].guia.id).toBe(antes[0].guia.id)
    expect(despues[0].productos.some((x) => x.id === p.id)).toBe(true)
    // La de la semana siguiente, sin notas, sí cambió.
    expect(despues[1].guia.id).not.toBe(antes[1].guia.id)
  })
})

describe('las notas ya puestas y los cambios del PDC', async () => {
  // Auditoría del 02-10-2026, a pedido del usuario: «que con cualquier
  // modificación de PDC no se toquen las asistencias y notas ya hechas».
  const { planDelTrimestre } = await import('./cuadernoPDC.js')
  const { casillasDelRegistro } = await import('./notasDeClase.js')
  const A = 'Matemática'
  const pdcDe = (id, num, criterios) => ({
    id,
    nivel: 'Primaria',
    grado: '6°',
    trimestre: 3,
    num_pdc: num,
    created_at: '2026-09-01',
    pdc_areas: [
      {
        area: A,
        criterios,
        semanas: [1, 2, 3, 4].map((i) => ({ contenido: `Tema ${i}`, momentos: 'x' })),
      },
    ],
  })
  const cursoX = {
    id: 'c',
    level: 'Primaria',
    grade: '6',
    parallel: 'A',
    students: [{ name: 'ANA' }],
  }
  const fechasX = Array.from({ length: 12 }, (_, i) => {
    const d = new Date('2026-09-01T12:00:00')
    d.setDate(d.getDate() + 7 * i)
    return d.toISOString().slice(0, 10)
  })
  const armar = (elegidos, notasCurso = {}) => {
    const plan = planDelTrimestre({
      pdcs: Object.values(elegidos).filter(Boolean),
      curso: cursoX,
      periodoId: 'trimestre-3',
      fechas: fechasX,
      area: A,
      elegidos,
    })
    const clases = clasesDelPeriodo({ plan, fechas: fechasX, curso: cursoX, area: A, notasCurso })
    return { clases, registro: casillasDelRegistro({ notasCurso, clave: 'k', clases }).promedio }
  }
  const notasDelPdc2 = (clases) =>
    Object.fromEntries(
      clases
        .filter((c) => c.num === 2)
        .map((c) => [
          c.fecha,
          {
            k: Object.fromEntries(
              c.productos.map((p) => [
                p.id,
                p.medicion === 'cotejo' ? 'S' : p.medicion === 'niveles' ? '3' : '10',
              ]),
            ),
          },
        ]),
    )

  it('un criterio repetido entre PDC (el mismo de Ser) no deja fuera las notas del segundo', () => {
    const p1 = pdcDe('p1', 1, { ser: ['Respeta las normas'], saber: ['s1'], hacer: ['h1'] })
    const p2 = pdcDe('p2', 2, { ser: ['Respeta las normas'], saber: ['s2'], hacer: ['h2'] })
    const notas = notasDelPdc2(armar({ 1: p1, 2: p2, 3: null }).clases)
    expect(armar({ 1: p1, 2: p2, 3: null }, notas).registro).toEqual({
      ser: 10,
      saber: 45,
      hacer: 40,
    })
  })

  it('editar o reemplazar el PDC no borra ni cambia las notas guardadas', () => {
    const C = { ser: ['a'], saber: ['b', 'c'], hacer: ['d', 'e'] }
    const p2 = pdcDe('p2', 2, C)
    const notas = notasDelPdc2(armar({ 1: null, 2: p2, 3: null }).clases)
    const copia = JSON.stringify(notas)
    const otro = pdcDe('otro', 2, { ser: ['x'], saber: ['y'], hacer: ['z'] })
    expect(armar({ 1: null, 2: otro, 3: null }, notas).registro).toEqual({
      ser: 10,
      saber: 45,
      hacer: 40,
    })
    // Quitarlo: las notas siguen guardadas y vuelven al registro al conectarlo de nuevo.
    expect(armar({ 1: null, 2: null, 3: null }, notas).registro.saber).toBeNull()
    expect(armar({ 1: null, 2: p2, 3: null }, notas).registro).toEqual({
      ser: 10,
      saber: 45,
      hacer: 40,
    })
    expect(JSON.stringify(notas)).toBe(copia)
  })
})

describe('las columnas del registro principal', () => {
  const plan6 = {
    criterios: {
      saber: [1, 1, 2, 2, 3, 3].map((num, i) => ({ num, texto: `c${i + 1}` })),
    },
  }

  it('si los criterios no entran en 5, se agrupan por PDC', () => {
    const cols = columnasDelRegistro(plan6, 'saber', 'Evaluación final')
    expect(cols.agrupado).toBe(true)
    expect(cols.rotulos).toEqual(['PDC 1: c1 / c2', 'PDC 2: c3 / c4', 'PDC 3: c5 / c6', 'Evaluación final'])
    // Los dos criterios del PDC 2 caen en la misma casilla.
    expect(cols.columna(2)).toBe(1)
    expect(cols.columna(3)).toBe(1)
    expect(cols.columna('extra')).toBe(3)
  })

  it('si entran, una casilla por criterio, como siempre', () => {
    const cols = columnasDelRegistro({ criterios: { saber: plan6.criterios.saber.slice(0, 4) } }, 'saber')
    expect(cols.agrupado).toBe(false)
    expect(cols.rotulos).toHaveLength(4)
    expect(cols.columna(3)).toBe(3)
  })
})

describe('dos o más sesiones por semana (08-10-2026)', () => {
  // Vóley y básquet traen 8 guías por grado (dos meses). Con 2 clases por
  // semana, un PDC del 1.º mes tiene 8 clases: antes se llevaba en las clases
  // 5 a 8 las guías del 2.º mes, y el torneo caía a mitad de mes.
  const temas = [
    'Voleibol: el saque bajo',
    'Voleibol: voleo de dedos y antebrazo',
    'Voleibol: voleo alto, bajo y saques',
    'Mini torneo de vóley: cooperación y normas',
  ]
  const deVoley = (num) => ({
    ...pdc(num, 'x'),
    grado: '4°',
    pdc_areas: [{ ...pdc(num, 'x').pdc_areas[0], semanas: temas.map((t) => ({ contenido: t })) }],
  })
  const cuarto = { ...curso, grade: '4' }
  // Martes y jueves, 12 semanas: 8 clases por PDC.
  const dosPorSemana = []
  for (let d = new Date('2026-09-01T12:00:00'); dosPorSemana.length < 24; d.setDate(d.getDate() + 1))
    if ([2, 4].includes(d.getDay())) dosPorSemana.push(d.toISOString().slice(0, 10))
  const plan8 = planDelTrimestre({
    pdcs: [deVoley(1), deVoley(2), deVoley(3)],
    curso: cuarto,
    periodoId: 'trimestre-3',
    rango: T3,
    fechas: dosPorSemana,
    area,
  })
  const clases = clasesDelPeriodo({ plan: plan8, fechas: dosPorSemana, curso: cuarto, area }).filter((c) => c.num === 1)

  it('las dos sesiones de cada semana comparten la guía de su tema, sin tomar las del 2.º mes', () => {
    expect(clases.map((c) => c.guia?.id)).toEqual([
      'vo4-saque', 'vo4-saque', 'vo4-voleo', 'vo4-voleo',
      'vo4-fundamentos', 'vo4-fundamentos', 'vo4-torneo', 'vo4-torneo',
    ])
    expect(clases[1].sesion).toEqual({ k: 1, n: 2 })
  })

  it('la evaluación del PDC cae en la última clase del mes, y la tarea se revisa al empezar la semana', () => {
    const lecciones = clases.map((c) => c.productos.some((p) => p.id === 'pdc-voleibol-4:leccion'))
    expect(lecciones).toEqual([false, false, false, false, false, false, false, true])
    // Lección, estaciones y cuaderno no entran en 40 minutos: las estaciones van en la 1.ª sesión.
    expect(clases[6].productos.filter((p) => /:e\d$/.test(p.id))).toHaveLength(3)
    expect(clases[7].productos.some((p) => /:e\d$/.test(p.id))).toBe(false)
    expect(clases[2].productos.some((p) => p.id === 'vo4-saque:resumen')).toBe(true)
    expect(clases[3].productos.some((p) => p.cuando === 'Al pasar lista')).toBe(false)
  })

  it('ninguna clase queda con notas sin total (las del torneo a mitad de semana tampoco)', () => {
    for (const c of clases)
      for (const p of c.productos.filter((x) => x.dimension !== 'ser')) expect(p.meta, `${c.fecha} ${p.id}`).toBeGreaterThan(0)
  })
})

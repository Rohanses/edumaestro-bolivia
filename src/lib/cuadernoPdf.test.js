import { describe, it, expect } from 'vitest'
import { FECHA_MINIMA, crearCuadernoPdf, crearHojaDelDiaPdf, disenoCualitativa, disenoRegistro } from './cuadernoPdf.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

// Carta horizontal: 279,4 mm menos 7 mm de margen a cada lado.
const CARTA = 279.4 - 14
const ancho = (d, nFechas) =>
  d.W.num +
  d.W.nombre +
  4 * d.W.resumen +
  d.dims.reduce((s, x) => s + x.items.length, 0) * d.W.item +
  3 * d.W.prom +
  d.W.auto +
  d.W.nota +
  d.W.valor +
  (d.fechasEnHoja ? nFechas * d.anchoFecha : 0)

describe('la hoja de registro en carta, como el registro real', () => {
  it('16 clases del trimestre caben en la hoja y lo que sobra ensancha los nombres', () => {
    const d = disenoRegistro({ anchoUtil: CARTA, nFechas: 16, criterios: {} })
    expect(d.fechasEnHoja).toBe(true)
    expect(d.W.nombre).toBeGreaterThan(52)
    expect(ancho(d, 16)).toBeLessThanOrEqual(CARTA + 0.01)
  })

  it('con 2 clases por semana el trimestre más largo (31 fechas) sigue en la misma hoja', () => {
    for (const n of [25, 27, 31, 36]) {
      const d = disenoRegistro({ anchoUtil: CARTA, nFechas: n, criterios: {} })
      expect(d.fechasEnHoja).toBe(true)
      expect(d.anchoFecha).toBeGreaterThanOrEqual(2.6)
      expect(d.W.nombre).toBeGreaterThanOrEqual(44)
      expect(ancho(d, n)).toBeLessThanOrEqual(CARTA + 0.01)
    }
  })

  it('con clase diaria (65 fechas) la asistencia entra en la misma hoja, aunque haya autoevaluación', () => {
    // Pedido del usuario (29-12-2026): una sola hoja también con clase diaria.
    for (const frases of [0, 6]) {
      const d = disenoRegistro({ anchoUtil: CARTA, nFechas: 65, criterios: {}, frases })
      expect(d.fechasEnHoja).toBe(true)
      expect(d.frases).toBe(frases)
      expect(d.anchoFecha).toBeGreaterThanOrEqual(FECHA_MINIMA)
      expect(ancho(d, 65) + (d.frases ? d.frases * d.W.frase + d.W.suma : 0)).toBeLessThanOrEqual(CARTA + 0.01)
    }
  })

  it('con 2 clases por semana las frases de la autoevaluación no achican las fechas de 2,6 mm', () => {
    for (const n of [16, 26, 31]) {
      const d = disenoRegistro({ anchoUtil: CARTA, nFechas: n, criterios: {}, frases: 6 })
      expect(d.frases).toBe(6)
      expect(d.anchoFecha).toBeGreaterThanOrEqual(2.6)
      expect(ancho(d, n) + 6 * d.W.frase + d.W.suma).toBeLessThanOrEqual(CARTA + 0.01)
    }
  })

  it('si ni así entra, primero sale la autoevaluación a su hoja y por último la asistencia va por mes', () => {
    const sinFrases = disenoRegistro({ anchoUtil: CARTA, nFechas: 75, criterios: {}, frases: 6 })
    expect(sinFrases.fechasEnHoja).toBe(true)
    expect(sinFrases.frases).toBe(0)
    const porMes = disenoRegistro({ anchoUtil: CARTA, nFechas: 120, criterios: {}, frases: 6 })
    expect(porMes.fechasEnHoja).toBe(false)
    expect(porMes.frases).toBe(6)
    expect(ancho(porMes, 120) + 6 * porMes.W.frase + porMes.W.suma).toBeLessThanOrEqual(CARTA + 0.01)
  })

  it('Inicial: la asistencia de clase diaria va en la hoja cualitativa, con 30 mm por columna para escribir', () => {
    const d = disenoCualitativa({ anchoUtil: CARTA, nFechas: 65 })
    expect(d.fechasEnHoja).toBe(true)
    expect(d.escribir).toBeGreaterThanOrEqual(29.99)
    expect(d.num + d.nombre + 4 * d.resumen + 65 * d.anchoFecha + 3 * d.escribir).toBeLessThanOrEqual(CARTA + 0.01)
    expect(disenoCualitativa({ anchoUtil: CARTA, nFechas: 120 }).fechasEnHoja).toBe(false)
  })

  it('el SER abre con Asistencia y Participación y trae al menos 2 casillas más; Saber y Hacer, 5; y todos los criterios de los PDC', () => {
    const vacio = disenoRegistro({ anchoUtil: CARTA, nFechas: 12, criterios: {} })
    expect(vacio.dims.map((x) => x.items.length)).toEqual([4, 5, 5])
    expect(vacio.dims[0].items[0]).toMatch(/^ASISTENCIA/)
    expect(vacio.dims[0].items[1]).toMatch(/^PARTICIPACIÓN/)
    const criterios = { ser: ['a', 'b', 'c'], saber: ['d', 'e', 'f', 'g', 'i', 'j'], hacer: ['h'] }
    const lleno = disenoRegistro({ anchoUtil: CARTA, nFechas: 12, criterios })
    expect(lleno.dims.map((x) => x.items.length)).toEqual([5, 6, 5])
    expect(lleno.dims.map((x) => x.peso)).toEqual([10, 45, 40])
  })
})

describe('el cuaderno en PDF', () => {
  const alumnos = (n) =>
    Array.from({ length: n }, (_, i) => ({
      name: `ESTUDIANTE NÚMERO ${i + 1}`,
      rude: String(i),
      gender: 'F',
      ci: '',
      birthDate: '2016-01-01',
    }))
  const curso = (id, n) => ({
    id,
    label: `Primaria · ${id}`,
    level: 'Primaria',
    grade: '5',
    parallel: id,
    shift: 'MAÑANA',
    students: alumnos(n),
  })
  const fechas = Array.from({ length: 16 }, (_, i) => `2026-09-${String(i + 1).padStart(2, '0')}`)

  it('un trimestre: portada y una hoja de registro por curso, aunque tenga 40 estudiantes', () => {
    const grupos = [curso('A', 40), curso('B', 25)]
    const doc = crearCuadernoPdf({
      config: { gestion: '2026', area: 'Matemática' },
      selectedGroups: grupos,
      calendarMap: { A: { 'trimestre-3': fechas }, B: { 'trimestre-3': fechas } },
      periods: [{ id: 'trimestre-3', label: 'Trimestre 3' }],
      planes: null,
      diasPorCurso: { A: [1], B: [1] },
      opciones: {
        hoja: 'carta',
        filiacion: false,
        avance: false,
        centralizador: true,
        autoevaluacion: false,
      },
    })
    expect(doc.getNumberOfPages()).toBe(3)
  })

  it('la autoevaluación del trimestre sale en el cuaderno, con la nota si ya se cargó', () => {
    // Pedido del usuario (02-10-2026) y RM 0001/2026, Art. 6: el cuaderno lleva
    // las autoevaluaciones de los estudiantes.
    const c = curso('A', 3)
    const [a] = c.students
    const doc = crearCuadernoPdf({
      config: { gestion: '2026', area: 'Educación Física y Deportes' },
      selectedGroups: [c],
      calendarMap: { A: { 'trimestre-3': fechas } },
      periods: [{ id: 'trimestre-3', label: 'Trimestre 3' }],
      planes: null,
      diasPorCurso: { A: [1] },
      casillas: { A: { 'trimestre-3': { [claveEstudiante(a, c)]: { auto: '4' } } } },
      opciones: { hoja: 'carta', filiacion: false, avance: false },
    })
    // Desde el 29-12-2026 va en la misma hoja del registro: portada + 1 hoja.
    expect(doc.getNumberOfPages()).toBe(2)
    const texto = doc.output()
    expect(texto).toContain('AUTOEVALUACI')
    expect(texto).toContain('Respeto las reglas')
    expect(texto).not.toContain('REGISTRO DE AUTOEVALUACI')
    expect(texto).toContain('(4) Tj')
  })

  it('la hoja del día trae la asistencia que ya se pasó en la app', () => {
    // Pedido del usuario (25-09-2026): pasó lista y la hoja del día salía vacía.
    const c = curso('A', 3)
    const [a, b] = c.students
    const marcasCurso = {
      '2026-09-24': { [claveEstudiante(a, c)]: 'F', [claveEstudiante(b, c)]: 'L' },
    }
    const doc = crearHojaDelDiaPdf({
      config: { area: 'Educación Física' },
      curso: c,
      clase: { numero: 4, fecha: '2026-09-24', tema: 'Voleibol', productos: [] },
      periodo: { id: 'trimestre-3', label: 'Trimestre 3' },
      marcasCurso,
    })
    const pdf = doc.output()
    expect(pdf).toContain('(ASIST.) Tj')
    expect(pdf).toContain('(F) Tj')
    expect(pdf).toContain('(L) Tj')
  })

  it('un día sin clases sale «SC» en el registro, con su motivo al pie, y no cuenta', () => {
    // Pedido del usuario (26-10-2026): el motivo queda escrito en el registro.
    const c = curso('A', 2)
    const [a] = c.students
    const doc = crearCuadernoPdf({
      config: {
        gestion: '2026',
        area: 'Matemática',
        diasSinClases: {
          '2026-09-03': { motivo: 'reunion', detalle: 'Convocada por la Distrital' },
        },
      },
      selectedGroups: [c],
      calendarMap: { A: { 'trimestre-3': fechas } },
      periods: [{ id: 'trimestre-3', label: 'Trimestre 3' }],
      planes: null,
      diasPorCurso: { A: [1] },
      // Una F puesta ese día (antes de marcarlo) tampoco se imprime ni cuenta.
      marcas: { A: { '2026-09-03': { [claveEstudiante(a, c)]: 'F' } } },
      opciones: { hoja: 'carta', filiacion: false, avance: false, autoevaluacion: false },
    })
    const pdf = doc.output()
    expect(pdf).toContain('(SC) Tj')
    expect(pdf).not.toContain('(F) Tj')
    expect(pdf).toContain('SC 03/09: Reuni')
    expect(pdf).toContain('Convocada por la Distrital')
  })

  it('las clases extra fuera de horario salen en hoja aparte y no tocan el registro (08-11-2026)', () => {
    const c = curso('A', 3)
    const [a, b, z] = c.students.map((s) => claveEstudiante(s, c))
    const clasesExtra = {
      x1: {
        id: 'x1',
        fecha: '2026-09-19',
        desde: '09:00',
        hasta: '11:00',
        cursos: ['A'],
        motivo: 'demostracion',
        detalle: '',
        lugar: 'Cancha',
        poa: true,
        marcas: { A: { [a]: 'A', [b]: 'N', [z]: 'L' } },
        comoFue: { salio: 'muy-bien', hecho: ['Ensayo general'], texto: 'Presentaron ante los padres.', proxima: 'Pedir parlante' },
      },
      // Fuera del trimestre: no sale.
      x2: { id: 'x2', fecha: '2026-12-19', desde: '', hasta: '', cursos: ['A'], motivo: 'ensayo', marcas: {}, comoFue: null },
    }
    const base = {
      selectedGroups: [c],
      calendarMap: { A: { 'trimestre-3': fechas } },
      periods: [{ id: 'trimestre-3', label: 'Trimestre 3' }],
      planes: null,
      diasPorCurso: { A: [1] },
      opciones: { hoja: 'carta', filiacion: false, avance: false, autoevaluacion: false, portada: false, horario: false },
    }
    const config = { gestion: '2026', area: 'Educación Física', clasesExtra, rangosEfectivos: { 'trimestre-3': { inicio: '2026-09-01', fin: '2026-12-05' } } }
    const sin = crearCuadernoPdf({ ...base, config: { ...config, clasesExtra: {} } })
    const conteo = {}
    const con = crearCuadernoPdf({ ...base, config, conteo })
    expect(con.getNumberOfPages()).toBe(sin.getNumberOfPages() + 1)
    expect(conteo.conClasesExtra).toBe(1)
    const pdf = con.output()
    expect(pdf).toContain('CLASES Y ACTIVIDADES FUERA DE HORARIO')
    expect(pdf).toContain('1 de 3')
    expect(pdf).toContain('Presentaron ante los padres.')
    expect(pdf).not.toContain('Pedir parlante')
    expect(pdf).not.toContain('19/12')
    // Apagada en «¿Qué quieres imprimir?», no sale.
    const apagada = crearCuadernoPdf({ ...base, config, opciones: { ...base.opciones, clasesExtra: false } })
    expect(apagada.getNumberOfPages()).toBe(sin.getNumberOfPages())
  })

  it('la hoja de un día sin clases lo dice arriba, con el motivo', () => {
    const c = curso('A', 2)
    const doc = crearHojaDelDiaPdf({
      config: { area: 'Matemática', diasSinClases: { '2026-09-24': { motivo: 'paro' } } },
      curso: c,
      clase: {
        numero: 4,
        fecha: '2026-09-24',
        tema: 'Fracciones',
        productos: [],
        sinClases: { motivo: 'paro', texto: 'Paro o movilización' },
      },
      periodo: { id: 'trimestre-3', label: 'Trimestre 3' },
    })
    const pdf = doc.output()
    expect(pdf).toContain('SIN CLASES')
    expect(pdf).toContain('Paro o movilizaci')
    expect(pdf).toContain('(SC) Tj')
  })

  it('las notas pasadas del papel salen en el registro oficial, con la nota del trimestre', () => {
    const c = curso('A', 2)
    const [a] = c.students
    const clave = claveEstudiante(a, c)
    const casillas = {
      A: {
        'trimestre-3': {
          [clave]: {
            participacion: '9',
            'ser:0': '10',
            'saber:0': '40 44',
            'hacer:0': '36',
            auto: '5',
          },
        },
      },
    }
    const doc = crearCuadernoPdf({
      config: { gestion: '2026', area: 'Matemática' },
      selectedGroups: [c],
      calendarMap: { A: { 'trimestre-3': fechas } },
      periods: [{ id: 'trimestre-3', label: 'Trimestre 3' }],
      planes: null,
      diasPorCurso: { A: [1] },
      casillas,
      opciones: { hoja: 'carta', centralizador: false },
    })
    const pdf = doc.output()
    // Saber: 40 y 44 → 42. Sin asistencia pasada, el Ser es 9 y 10 → 10 (9,5).
    expect(pdf).toContain('(42) Tj')
    expect(pdf).toContain(`(${10 + 42 + 36 + 5}) Tj`)
    expect(pdf).toContain('(DP) Tj')
  })
})

describe('la hoja de cada clase', () => {
  // Una columna, cómoda para leer y escribir a lápiz (usuario, 30-09-2026):
  // hasta 30 en UNA hoja por clase; si son más, la lista sigue en otra hoja
  // antes que apretar filas que ya no se pueden llenar.
  it.each([
    [20, 12],
    [30, 12],
    [35, 24],
    [40, 24],
  ])('con %i estudiantes, 12 clases son %i hojas', (n, hojas) => {
    const students = Array.from({ length: n }, (_, i) => ({
      name: `MAMANI QUISPE JUAN CARLOS ${i + 1}`,
    }))
    const curso = { id: 'a', label: '5° A', level: 'Primaria', grade: '5', parallel: 'A', students }
    const fechas = Array.from({ length: 12 }, (_, i) =>
      new Date(2026, 8, 7 + 7 * i, 12).toISOString().slice(0, 10),
    )
    const avance = fechas.map((f, i) => ({
      num: Math.floor(i / 4) + 1,
      semana: (i % 4) + 1,
      contenido: 'Voleibol: voleo de dedos',
      tienePdc: true,
      fechas: [f],
    }))
    const criterios = { ser: [], saber: [], hacer: [] }
    for (const num of [1, 2, 3])
      for (const d of ['ser', 'saber', 'hacer']) criterios[d].push({ num, texto: 'c' })
    const plan = {
      porNumero: { 1: {}, 2: {}, 3: {} },
      faltan: [],
      avance,
      temaPorFecha: {},
      criterios,
      totalCriterios: 9,
    }
    const paginas = (clases) =>
      crearCuadernoPdf({
        config: { gestion: '2026', area: 'Educación Física', sistema: 'trimestral' },
        selectedGroups: [curso],
        calendarMap: { a: { t3: fechas } },
        periods: [{ id: 't3', label: 'Tercer trimestre' }],
        planes: { a: { t3: plan } },
        diasPorCurso: { a: [1] },
        opciones: { hoja: 'carta', horario: false, filiacion: false, avance: false, clases },
      }).getNumberOfPages()
    expect(paginas(true) - paginas(false)).toBe(hojas)
  })

  it('el registro de autoevaluación se imprime solo, con la nota de quien ya la cargó', async () => {
    // Pedido del usuario (05-10-2026): «la autoevaluación trimestral debe ser imprimible».
    const { crearRegistroAutoevaluacionPdf } = await import('./cuadernoPdf.js')
    const c = {
      id: 'A',
      label: 'Primaria 6° A',
      students: Array.from({ length: 30 }, (_, i) => ({ name: `ESTUDIANTE ${i + 1}` })),
    }
    const [a] = c.students
    const doc = crearRegistroAutoevaluacionPdf({
      config: { area: 'Educación Física y Deportes', gestion: '2026' },
      curso: c,
      periodo: { id: 'trimestre-3', label: 'Trimestre 3' },
      casillasPeriodo: { [claveEstudiante(a, c)]: { auto: '4' } },
    })
    expect(doc.getNumberOfPages()).toBe(1)
    const texto = doc.output()
    expect(texto).toContain('REGISTRO DE AUTOEVALUACI')
    expect(texto).toContain('Firma y sello')
  })
})

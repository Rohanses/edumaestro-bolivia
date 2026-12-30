import { describe, it, expect } from 'vitest'
import { armarRespaldo, casillaEnLaHoja, crearRespaldoPdf, csvDelRespaldo, nombreDelRespaldo, rutasDeFotos } from './respaldoTrimestre.js'
import { planDelTrimestre } from './cuadernoPDC.js'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { idDelMes } from './clasesDelMes.js'

const area = 'Matemática'
const T3 = { inicio: '2026-09-01', fin: '2026-12-02' }
const curso = {
  id: 'c1',
  label: 'Primaria · 5.° A',
  level: 'Primaria',
  grade: '5',
  parallel: 'A',
  students: [
    { name: 'APAZA MAMANI BRUNO', rude: '1' },
    { name: 'CALLE ROJAS CARLA', rude: '2' },
  ],
}
const [bruno, carla] = curso.students
const kB = claveEstudiante(bruno, curso)
const kC = claveEstudiante(carla, curso)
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
      objetivoAprendizaje: 'Resolvemos problemas con fracciones.',
      criterios: { ser: ['Respeta turnos'], saber: ['Compara fracciones'], hacer: ['Resuelve problemas'] },
      semanas: [1, 2, 3, 4].map((s) => ({ contenido: `${tema} ${s}`, momentos: `Practicamos ${tema}, semana ${s}.` })),
    },
  ],
})
const fechas = Array.from({ length: 12 }, (_, i) => `2026-09-${String(i + 1).padStart(2, '0')}`)
const plan = planDelTrimestre({ pdcs: [pdc(1, 'Fracciones'), pdc(2, 'Decimales'), pdc(3, 'Porcentajes')], curso, periodoId: 'trimestre-3', rango: T3, fechas, area })
const periodo = { id: 'trimestre-3', label: 'Trimestre 3', plan, fechas }
const trabajosCurso = [
  { id: 'b', titulo: 'Prueba de decimales', fecha: fechas[5], dimension: 'saber', medicion: 'puntaje', sobre: 20, recordatorios: { [kB]: 'Avisé a la familia' } },
  { id: 'a', titulo: 'Maqueta de fracciones', fecha: fechas[1], dimension: 'hacer', medicion: 'entrega' },
  { id: 'z', titulo: 'Del trimestre pasado', fecha: '2026-08-10', dimension: 'hacer', medicion: 'entrega' },
]
const notasCurso = {
  [fechas[1]]: { [kB]: { 'trabajo:a': 'S' }, [kC]: { 'trabajo:a': 'N' } },
  [fechas[5]]: { [kB]: { 'trabajo:b': 16 } },
}
const marcasCurso = { [fechas[2]]: { [kC]: 'L' }, [fechas[3]]: { [kB]: 'F' } }
const fotos = [
  { id: 'trabajo:c1:a:x', tipo: 'trabajo', cursoId: 'c1', trabajoId: 'a', clave: kB },
  { id: 'trabajo:c1:z:x', tipo: 'trabajo', cursoId: 'c1', trabajoId: 'z', clave: kB },
  { id: 'trabajo:c9:a:x', tipo: 'trabajo', cursoId: 'c9', trabajoId: 'a', clave: kB },
  { id: 'permiso:c1:x', tipo: 'permiso', cursoId: 'c1', fecha: fechas[2], clave: kC },
]

const datos = armarRespaldo({
  curso,
  periodo,
  area,
  notasCurso,
  marcasCurso,
  trabajosCurso,
  cierresCurso: { [idDelMes('trimestre-3', 1)]: '2026-09-05' },
  fotos,
})

describe('el respaldo del trimestre (pedido del dueño, 30-12-2026)', () => {
  it('sólo los trabajos del trimestre, por fecha, numerados T1, T2… como las carpetas de fotos', () => {
    expect(datos.trabajos.map((x) => [x.codigo, x.trabajo.titulo])).toEqual([
      ['T1', 'Maqueta de fracciones'],
      ['T2', 'Prueba de decimales'],
    ])
  })

  it('cada trabajo dice a qué casilla de la hoja va y con qué criterio', () => {
    for (const x of datos.trabajos) {
      expect(x.casilla?.texto).toMatch(new RegExp(`^${x.trabajo.dimension.toUpperCase()} · casilla \\d`))
      expect(x.casilla.criterio).toMatch(/^PDC \d/)
    }
  })

  it('dice si la nota ya está en la hoja o espera la confirmación del PDC', () => {
    const [t1, t2] = datos.trabajos
    expect(t1.estado).toMatch(/Ya va a la hoja \(PDC 1 confirmado\)/)
    expect(t2.estado).toMatch(/al confirmar el PDC/)
  })

  it('la nota de cada estudiante como la ve el maestro, y cuántos tienen nota', () => {
    const [t1, t2] = datos.trabajos
    expect(t1.notas).toEqual({ [kB]: 'Sí', [kC]: 'NP' })
    expect(t2.notas[kB]).toBe('16/20')
    expect(t2.notas[kC]).toBe('')
    expect(t2.calificados).toBe(1)
  })

  it('los comentarios, los permisos y las fotos del curso, sin mezclar otros cursos ni trimestres', () => {
    expect(datos.comentarios).toEqual([expect.objectContaining({ codigo: 'T2', estudiante: bruno.name, texto: 'Avisé a la familia' })])
    expect(datos.permisos).toEqual([{ fecha: fechas[2], estudiante: carla.name, conFoto: true }])
    expect(datos.trabajos[0].fotos).toBe(1)
    const rutas = rutasDeFotos(datos, fotos).map((r) => r.ruta)
    expect(rutas).toEqual([
      `Fotos/Permisos/${fechas[2]} CALLE ROJAS CARLA.jpg`,
      `Fotos/Tareas/T1 ${fechas[1]} Maqueta de fracciones/APAZA MAMANI BRUNO.jpg`,
    ])
  })

  it('en el Ser la casilla empieza después de Asistencia y Participación', () => {
    expect(casillaEnLaHoja({ dimension: 'ser', criterio: 0 }, {}).numero).toBe(3)
    expect(casillaEnLaHoja({ dimension: 'hacer', criterio: 1 }, {}).numero).toBe(2)
    expect(casillaEnLaHoja({ dimension: 'hacer', criterio: null }, {})).toBeNull()
  })

  it('un trabajo en un día sin PDC lo dice en vez de inventar una casilla', () => {
    const sinPlan = armarRespaldo({ curso, periodo: { ...periodo, plan: null }, area, trabajosCurso })
    expect(sinPlan.trabajos[0].casilla).toBeNull()
    expect(sinPlan.trabajos[0].estado).toMatch(/no va a la hoja/)
  })

  it('el PDF lleva la lista, las notas y los comentarios; el .csv abre en Excel con tildes', () => {
    const doc = crearRespaldoPdf(datos, { institucion: 'U.E. Ejemplo', gestion: '2026', area })
    expect(doc.getNumberOfPages()).toBe(3)
    const pdf = doc.output()
    expect(pdf).toContain('RESPALDO DEL TRIMESTRE')
    expect(pdf).toContain('Maqueta de fracciones')
    const csv = csvDelRespaldo(datos)
    expect(csv.startsWith('\uFEFF')).toBe(true)
    expect(csv).toContain('APAZA MAMANI BRUNO;Sí;16/20')
    expect(nombreDelRespaldo(datos)).toBe('Respaldo Primaria · 5.° A - Trimestre 3')
  })
})

import { describe, it, expect } from 'vitest'
import { planDelTrimestre } from './cuadernoPDC.js'
import { clasesDelPeriodo, mesesDelCurso, rotulosDelRegistro } from './clasesDelMes.js'
import { crearCuadernoPdf } from './cuadernoPdf.js'
import { crearCuadernilloPdf, crearGuiaMaestroPdf } from './cuadernilloPdf.js'
import { crearEvaluacionMesPdf, crearEvaluacionFinalPdf } from './evaluacionMesPdf.js'
import { unirPdfs } from './unirPdf.js'

/**
 * La descarga completa del cuaderno de Educación Física, de punta a punta, con
 * los temas reales del catálogo (pedido del usuario, 08-10-2026: «revisa todo
 * para que lo pueda exportar sin problemas»). Con 2 clases por semana salían
 * guías del 2.º mes en un PDC del 1.º y un «Sobre undefined» en la evaluación.
 */
const area = 'Educación Física y Deportes'
const TEMAS = [
  ['Voleibol: el saque bajo', 'Voleibol: voleo de dedos y antebrazo', 'Voleibol: voleo alto, bajo y saques', 'Mini torneo de vóley: cooperación y normas'],
  ['Voleibol: la recepción y el pase al compañero', 'Voleibol: posición de espera y desplazamientos', 'Mini vóley 2 contra 2: reglas y conteo de puntos', 'Festival de mini vóley: juego limpio'],
  ['Básquet: lanzamiento a la canasta', 'Básquet: la entrada en bandeja', 'Mini básquet 3 contra 3: reglas y puntos', 'Festival de mini básquet: juego limpio'],
]
const pdc = (num) => ({
  id: `p${num}`,
  nivel: 'Primaria',
  grado: '4°',
  trimestre: 3,
  num_pdc: num,
  created_at: `2026-09-0${num}`,
  pdc_areas: [
    {
      area,
      criterios: { ser: ['Coopera'], saber: ['Reconoce las reglas', 'Explica'], hacer: ['Ejecuta', 'Aplica'] },
      semanas: TEMAS[num - 1].map((contenido) => ({ contenido })),
    },
  ],
})
const curso = {
  id: 'c',
  label: 'Primaria 4° A',
  level: 'Primaria',
  grade: '4',
  parallel: 'A',
  students: ['ANA', 'LUIS', 'SOFÍA'].map((name, i) => ({ name, rude: String(i), gender: 'F' })),
}
const fechasCon = (dias) => {
  const fechas = []
  for (let d = new Date('2026-09-01T12:00:00'); fechas.length < 12 * dias.length; d.setDate(d.getDate() + 1))
    if (dias.includes(d.getDay())) fechas.push(d.toISOString().slice(0, 10))
  return fechas
}
// Lo que nunca debe aparecer impreso (en los tests el PDF va sin comprimir).
const RARO = /\((?:[^()\\]|\\.)*(?:undefined|NaN|\[object Object\])(?:[^()\\]|\\.)*\) ?Tj/

describe.each([
  ['1 clase por semana', [2]],
  ['2 clases por semana', [2, 4]],
])('la descarga completa del cuaderno · %s', (_, dias) => {
  it('cuaderno, guías, cuadernillo, evaluaciones y final salen sin datos vacíos y se unen en un PDF', async () => {
    const fechas = fechasCon(dias)
    const plan = planDelTrimestre({
      pdcs: [pdc(1), pdc(2), pdc(3)],
      curso,
      periodoId: 't3',
      rango: { inicio: '2026-09-01', fin: '2026-12-02' },
      fechas,
      area,
    })
    const clases = clasesDelPeriodo({ plan, fechas, curso, area })
    // Cada PDC con las guías de SU mes y de su deporte.
    const guias = (num) => [...new Set(clases.filter((c) => c.num === num).map((c) => c.guia?.id))]
    expect(guias(1)).toEqual(['vo4-saque', 'vo4-voleo', 'vo4-fundamentos', 'vo4-torneo'])
    expect(guias(2)).toEqual(['vo4-recepcion', 'vo4-espera', 'vo4-dos', 'vo4-festival'])
    expect(guias(3)).toEqual(['bk4-lanzamiento', 'bk4-bandeja', 'bk4-tres', 'bk4-festival'])

    const docs = [
      crearCuadernoPdf({
        config: { gestion: '2026', area },
        selectedGroups: [curso],
        calendarMap: { c: { t3: fechas } },
        periods: [{ id: 't3', label: 'Tercer trimestre' }],
        planes: { c: { t3: { ...plan, rotulosRegistro: rotulosDelRegistro(plan, clases) } } },
        diasPorCurso: { c: dias },
        opciones: { hoja: 'carta', clases: true },
      }),
    ]
    const meses = mesesDelCurso({ periodos: [{ id: 't3', plan, fechas }], curso, area })
    for (const mes of meses) {
      const cuadernillo = await crearCuadernilloPdf({ curso, clases: mes.clases, guias: mes.guias, mes: 'sep' })
      // Una página (y su reverso) por guía, aunque la semana tenga dos sesiones:
      // instrucciones + 4 guías × 2 + bitácora (las portadas se bajan aparte).
      expect(cuadernillo.getNumberOfPages()).toBe(1 + 8 + 1)
      docs.push(cuadernillo)
      docs.push(await crearGuiaMaestroPdf({ config: { area }, curso, clases: mes.clases, guias: mes.guias }))
      docs.push(crearEvaluacionMesPdf({ curso, etiqueta: mes.etiqueta, clases: mes.clases }))
    }
    const final = meses.flatMap((m) => m.clases).find((c) => c.evaluacionFinal)?.evaluacionFinal
    expect(final).toBeTruthy()
    docs.push(crearEvaluacionFinalPdf({ curso, final }))

    // El conteo por parte de «¿Qué quieres imprimir?» suma las páginas reales,
    // con y sin portada (sin ella se borra la hoja con la que jsPDF empieza).
    for (const portada of [true, false]) {
      const conteo = {}
      const doc = crearCuadernoPdf({
        config: { gestion: '2026', area },
        selectedGroups: [curso],
        calendarMap: { c: { t3: fechas } },
        periods: [{ id: 't3', label: 'Tercer trimestre' }],
        planes: { c: { t3: plan } },
        diasPorCurso: { c: dias },
        opciones: { hoja: 'carta', portada, filiacion: true, avance: true, clases: true },
        conteo,
      })
      expect(conteo.conClases).toBe(clases.length)
      expect(conteo.conPortada ?? 0).toBe(portada ? 1 : 0)
      expect(Object.values(conteo).reduce((t, n) => t + n, 0)).toBe(doc.getNumberOfPages())
    }

    for (const d of docs) expect(d.output().match(RARO)?.[0] ?? null).toBeNull()
    const unido = await unirPdfs(docs)
    expect(unido.byteLength).toBeGreaterThan(0)
  }, 60000)
})

describe('la evaluación final en una clase sin evaluación del PDC', () => {
  // El reporte del usuario (08-10-2026): «no puedo descargar el cuaderno». En su
  // 6° B la última clase del trimestre era la feria de clausura, sin lección del
  // PDC, y la evaluación final («final:leccion») tumbaba toda la descarga.
  it('el PDF de evaluación del mes sale igual, con la clave de la final', () => {
    const clases = [
      {
        numero: 1,
        fecha: '2026-11-27',
        tema: 'Feria de clausura deportiva',
        guia: null,
        productos: [
          { id: 'final:leccion', casilla: 'lecciones', dimension: 'saber', titulo: 'Evaluación final', items: ['a', 'b'], meta: 2 },
          { id: 'ef-feria:hacer1', casilla: 'tecnica', dimension: 'hacer', titulo: 'Presenta su prueba', medicion: 'niveles' },
        ],
      },
    ]
    const doc = crearEvaluacionMesPdf({ curso, etiqueta: 'PDC 3', clases })
    expect(doc.output().match(RARO)?.[0] ?? null).toBeNull()
  })
})

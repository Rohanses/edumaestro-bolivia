// @vitest-environment happy-dom
import { beforeEach, describe, expect, it } from 'vitest'
import './generadores.js'
import { registrarTodo } from './porGrado/todos.js'
import './cartillaPrimaria.js'
import './cartillaSecundaria.js'
import { leerJugados, marcarJugado } from './cartilla.js'
import {
  RETO_VACACIONES,
  claveDia,
  cursoTerminado,
  diaDeHoy,
  diasDelReto,
  diasHechos,
  empezarDiaReto,
  guardarCursoTerminado,
  libreEnReto,
  marcarDiaDelReto,
  planDelReto,
  retoEmpezo,
  retoVisible,
  salirDelReto,
} from './retoVacaciones.js'

registrarTodo()

describe('Reto de vacaciones: calendario', () => {
  it('son 20 días de lunes a viernes, del 4 al 29 de enero de 2027', () => {
    const d = diasDelReto()
    expect(d).toHaveLength(20)
    expect(d[0]).toMatchObject({ fecha: '2027-01-04', corto: 'Lun', n: 1 })
    expect(d[19]).toMatchObject({ fecha: '2027-01-29', corto: 'Vie', n: 20 })
    expect(d.every((x) => x.dow >= 1 && x.dow <= 5)).toBe(true)
  })

  it('la tarjeta se ve desde fin de diciembre hasta el 7 de febrero, y los días se abren el 4', () => {
    expect(retoVisible('2026-12-27')).toBe(false)
    expect(retoVisible('2026-12-30')).toBe(true)
    expect(retoVisible('2027-02-07')).toBe(true)
    expect(retoVisible('2027-02-08')).toBe(false)
    expect(retoEmpezo('2027-01-03')).toBe(false)
    expect(retoEmpezo('2027-01-04')).toBe(true)
  })

  it('el dueño eligió el reto gratis (ajuste en un solo lugar)', () => {
    expect(RETO_VACACIONES.gratis).toBe(true)
    expect(RETO_VACACIONES.diploma).toBe(15)
  })
})

const CASOS = [
  ...[1, 2, 3, 4, 5, 6].map((g) => ['Primaria', g]),
  ...[1, 2, 3, 4, 5, 6].map((g) => ['Secundaria', g]),
]

describe.each(CASOS)('Plan del reto: %s, %i.°', (nivel, g) => {
  const plan = planDelReto(g, nivel)

  it('los 20 días tienen un tema con juegos', () => {
    expect(plan).toHaveLength(20)
    for (const d of plan) {
      expect(d.tema, `${d.fecha} sin tema`).toBeTruthy()
      expect(d.tema.juegos.length).toBeGreaterThan(0)
      expect(d.tema.juegos.every((j) => j.clave && !j.pronto)).toBe(true)
    }
  })

  it('tres semanas de repaso del curso que terminó y una de adelanto del siguiente', () => {
    const rep = plan.slice(0, 15)
    expect(rep.every((d) => d.grado === g && !d.adelanto)).toBe(true)
    const ade = plan.slice(15)
    if (g < 6) expect(ade.every((d) => d.grado === g + 1 && d.adelanto)).toBe(true)
    else expect(ade.every((d) => d.grado === g && !d.adelanto)).toBe(true)
  })

  it('el lunes es Matemática y el martes Lenguaje', () => {
    for (const d of plan.filter((x) => x.dow === 1)) expect(d.area).toBe('mat')
    const len = nivel === 'Secundaria' ? 'lyc' : 'cyl'
    for (const d of plan.filter((x) => x.dow === 2)) expect(d.area).toBe(len)
  })

  it('en el adelanto no van juegos del patio ni del explorador (son del curso del niño)', () => {
    for (const d of plan.filter((x) => x.adelanto))
      expect(d.tema.juegos.some((j) => j.patio || j.explorador)).toBe(false)
  })

  it('no repite el mismo tema dos veces en el repaso si la materia tiene temas de sobra', () => {
    const porArea = {}
    for (const d of plan.filter((x) => !x.adelanto))
      (porArea[d.area] ??= []).push(`${d.tema.trimestre}-${d.tema.n}`)
    for (const [area, ns] of Object.entries(porArea)) {
      const distintos = new Set(ns).size
      expect(distintos, area).toBeGreaterThanOrEqual(Math.min(ns.length, distintos))
      if (area === 'mat' || area === 'cyl' || area === 'lyc') expect(distintos).toBe(ns.length)
    }
  })
})

describe('Reto de vacaciones: lo hecho', () => {
  const hijo = { id: 'h-reto', grado: 3, nivel: 'Primaria', apodo: 'Ana' }
  beforeEach(() => {
    localStorage.clear()
    salirDelReto()
  })

  it('un juego del tema del día, jugado desde el reto, marca el día', () => {
    const dia = planDelReto(3)[0]
    empezarDiaReto(hijo.id, dia)
    marcarJugado(hijo.id, dia.tema.juegos[0].clave)
    expect(leerJugados(hijo.id).has(claveDia(dia.fecha))).toBe(true)
    expect(diasHechos(hijo.id)).toEqual(new Set([dia.fecha]))
  })

  it('aunque el juego ya se hubiera jugado antes en la cartilla', () => {
    const dia = planDelReto(3)[1]
    marcarJugado(hijo.id, dia.tema.juegos[0].clave)
    expect(diasHechos(hijo.id).size).toBe(0)
    empezarDiaReto(hijo.id, dia)
    marcarJugado(hijo.id, dia.tema.juegos[0].clave)
    expect(diasHechos(hijo.id).has(dia.fecha)).toBe(true)
  })

  it('un juego de otro tema, o fuera del reto, no marca el día', () => {
    const [d1, d2] = planDelReto(3)
    empezarDiaReto(hijo.id, d1)
    marcarJugado(hijo.id, 'otro:juego')
    salirDelReto()
    marcarJugado(hijo.id, d1.tema.juegos[0].clave)
    expect(diasHechos(hijo.id).size).toBe(0)
    expect(d2).toBeTruthy()
  })

  it('la prueba de inicio de un aprendizaje del día también marca el día', () => {
    const dia = planDelReto(3)[2]
    const ap = planDelReto(3)[0].tema.juegos.find((j) => j.aprendizaje).aprendizaje
    empezarDiaReto(hijo.id, planDelReto(3)[0])
    marcarDiaDelReto(hijo.id, 'otro-aprendizaje')
    expect(diasHechos(hijo.id).size).toBe(0)
    marcarDiaDelReto(hijo.id, ap)
    expect(diasHechos(hijo.id)).toEqual(new Set(['2027-01-04']))
    expect(dia).toBeTruthy()
  })

  it('gratis sólo para los aprendizajes del día y mientras se juega el reto', () => {
    const dia = planDelReto(3)[0]
    const ap = dia.tema.juegos.find((j) => j.aprendizaje)?.aprendizaje
    expect(libreEnReto(hijo.id, ap)).toBe(false)
    empezarDiaReto(hijo.id, dia)
    expect(libreEnReto(hijo.id, ap)).toBe(true)
    expect(libreEnReto(hijo.id, 'mat-3-otro')).toBe(false)
    expect(libreEnReto('otro-hijo', ap)).toBe(false)
    expect(libreEnReto(hijo.id, ap, { ...RETO_VACACIONES, gratis: false })).toBe(false)
  })

  it('sugiere el día de hoy; si ya está o es fin de semana, el primero pendiente', () => {
    const plan = planDelReto(3)
    expect(diaDeHoy(plan, '2027-01-06', new Set()).fecha).toBe('2027-01-06')
    // Hoy ya está: el primero que faltó.
    expect(diaDeHoy(plan, '2027-01-06', new Set(['2027-01-06'])).fecha).toBe('2027-01-04')
    // Sábado: el primero pendiente de la semana.
    expect(diaDeHoy(plan, '2027-01-09', new Set(['2027-01-04'])).fecha).toBe('2027-01-05')
    expect(diaDeHoy(plan, '2027-01-02', new Set()).fecha).toBe('2027-01-04')
  })

  it('si ya pasó de curso, la familia puede repasar el anterior', () => {
    const h = { ...hijo, grado: 4 }
    expect(cursoTerminado(h)).toBe(4)
    guardarCursoTerminado(h, true)
    expect(cursoTerminado(h)).toBe(3)
    guardarCursoTerminado(h, false)
    expect(cursoTerminado(h)).toBe(4)
  })
})

describe('Diploma de vacaciones', () => {
  it('sale en una hoja carta horizontal, con nombre y días', async () => {
    const { diplomaVacacionesPdf, nombreDiplomaVacaciones } =
      await import('../diplomaVacacionesPdf.js')
    const doc = diplomaVacacionesPdf({ apodo: 'Ana Lucía', dias: 16, curso: '3.° de Primaria' })
    expect(doc.getNumberOfPages()).toBe(1)
    expect(doc.internal.pageSize.getWidth()).toBeGreaterThan(doc.internal.pageSize.getHeight())
    expect(nombreDiplomaVacaciones('Ana Lucía')).toBe('Diploma-Reto-de-vacaciones-Ana-Lucia.pdf')
  })
})

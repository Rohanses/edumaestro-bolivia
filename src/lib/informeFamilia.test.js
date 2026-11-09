import { describe, expect, it } from 'vitest'
import { APRENDIZAJES } from './familiaAprendizajesIndice.js'
import {
  actividadesAula,
  armarInformeFamilia,
  capacidadesComoAprendizajes,
  calendario,
  capacidadDe,
  rachaMasLarga,
  regionDe,
} from './informeFamilia.js'
import { faltaParaInforme } from './informeFamiliaFalta.js'
import { crearInformeFamiliaPdf, nombreArchivoInforme } from './informeFamiliaPdf.js'
import { cerrarRonda, modoDe, progresoVacio } from './juegosFamilia/escalera.js'

const de3 = APRENDIZAJES.filter((a) => a.nivel === 'Primaria' && a.grado === 3).map((a) => ({
  ...a,
  modo: modoDe(a.id),
}))
const porId = Object.fromEntries(de3.map((a) => [a.id, a]))
const ronda = (fecha, nivel, solo, ayuda, no, tipo = 'falta', err) => ({ fecha, nivel, solo, ayuda, no, tipo, ...(err ? { err } : {}) })
const prueba = (fecha, tipo, p) => ({ fecha, nivel: 'N', tipo, prueba: p, ...(tipo === 'inicio' ? { inicio: true } : {}) })

const prog = {
  'mat-3-n-f0': {
    nivel: 'OK',
    monedas: 45,
    historial: [
      prueba('2026-10-02', 'inicio', { N: [2, 2], P: [0, 2], L: [0, 2] }),
      ronda('2026-10-03', 'P', 3, 2, 1, 'falta', { tabla: 2, suma: 1 }),
      ronda('2026-10-04', 'P', 6, 0, 0, 'sube'),
      ronda('2026-10-05', 'L', 6, 0, 0, 'dia1'),
      ronda('2026-10-07', 'L', 6, 0, 0, 'super'),
      prueba('2026-10-20', 'cierre', { N: [2, 2], P: [2, 2], L: [2, 2] }),
    ],
  },
  // Con prueba de inicio y sin cierre: no entra en el «antes y después».
  'mat-3-n-f1': {
    nivel: 'P',
    historial: [
      prueba('2026-10-08', 'inicio', { N: [0, 2], P: [0, 2], L: [0, 2] }),
      ronda('2026-10-09', 'N', 5, 1, 0, 'sube', { tabla: 1 }),
    ],
  },
  'cyl-3-pt-f0': {
    nivel: 'N',
    historial: [{ fecha: '2026-10-06', nivel: 'N', casa: true, resultado: 'costo', tipo: 'falta' }],
  },
}

describe('informe en PDF para la familia', () => {
  it('cada aprendizaje aporta a una capacidad del objetivo de Primaria', () => {
    expect(capacidadDe(porId['mat-3-n-f0'])).toBe('log')
    expect(capacidadDe(porId['mat-3-n-f1'])).toBe('res') // «…en la resolución de problemas»
    expect(capacidadDe(porId['mat-3-e-f1'])).toBe('res') // información en gráficos
    expect(capacidadDe(porId['cyl-3-cl-f0'])).toBe('lec')
    expect(capacidadDe(porId['cyl-3-pt-f0'])).toBe('esc')
    expect(capacidadDe(porId['cyl-3-go-f0'])).toBe('esc')
  })

  it('el dibujo sale del departamento', () => {
    expect(regionDe('Oruro')).toBe('altiplano')
    expect(regionDe('Tarija')).toBe('valles')
    expect(regionDe('Beni')).toBe('oriente')
    expect(regionDe('')).toBe('bolivia')
  })

  it('compara inicio y cierre sólo en los aprendizajes que tienen las dos pruebas', () => {
    const inf = armarInformeFamilia({ hijo: { apodo: 'Ana', grado: 3, departamento: 'Beni' }, aprendizajes: de3, prog, hoy: '2026-10-21' })
    const mat = inf.areas.find((a) => a.area === 'mat')
    expect(mat.inicio).toBe(33) // 2 de 6 en el que tiene cierre, no 2 de 12
    expect(mat.cierre).toBe(100)
    expect(inf.kpis.superados).toBe(1)
    expect(inf.kpis.diasPracticados).toBe(9)
    expect(inf.dias).toBe(20)
    expect(inf.region).toBe('oriente')
    expect(inf.titular).toBe('Ana avanzó mucho.')
  })

  it('las capacidades se calculan con lo resuelto solo y los errores se cuentan', () => {
    const inf = armarInformeFamilia({ hijo: { apodo: 'Ana', grado: 3 }, aprendizajes: de3, prog, hoy: '2026-10-21' })
    const log = inf.capacidades.find((c) => c.clave === 'log')
    expect(log.pct).toBe(Math.round((21 / 24) * 100))
    expect(inf.capacidades.find((c) => c.clave === 'esc')).toMatchObject({ pct: null, actividades: 1 })
    expect(inf.errores[0]).toMatchObject({ tipo: 'tabla', veces: 3 })
  })

  it('para lo pendiente trae actividades de la casa y del aula', () => {
    const datosCasa = { 'cyl-3-pt-f0': { N: { titulo: 'Tres dibujos', minutos: 10, materiales: ['El texto de abajo'], explicar: ['Lean el texto de abajo.'] } } }
    const inf = armarInformeFamilia({ hijo: { apodo: 'Ana', grado: 3 }, aprendizajes: de3, prog, hoy: '2026-10-21', datosCasa })
    const pt = inf.pendientes.find((p) => p.id === 'cyl-3-pt-f0')
    expect(pt.enCasa[0].titulo).toBe('Tres dibujos')
    expect(pt.enCasa[0].materiales).not.toMatch(/abajo/)
    expect(pt.enAula).toContain('Redacción de párrafos narrativos')
    expect(actividadesAula(porId['mat-3-n-f1']).length).toBeGreaterThan(0)
  })

  it('sin nada jugado: dice que todavía no empezó y no inventa números', () => {
    const inf = armarInformeFamilia({ hijo: { apodo: 'Leo', grado: 2 }, aprendizajes: APRENDIZAJES.filter((a) => a.nivel === 'Primaria' && a.grado === 2), prog: {}, hoy: '2026-11-09' })
    expect(inf.titular).toBe('Leo todavía no empezó.')
    expect(inf.kpis.inicio).toBeNull()
    expect(inf.calendario).toEqual([])
    expect(() => crearInformeFamiliaPdf(inf)).not.toThrow()
  })

  it('racha y calendario de pared (lunes primero)', () => {
    expect(rachaMasLarga(['2026-10-01', '2026-10-02', '2026-10-03', '2026-10-05'])).toBe(3)
    const [oct, nov] = calendario({ '2026-10-02': 'p', '2026-11-03': 'j' }, '2026-11-20')
    expect(oct.titulo).toBe('Octubre 2026')
    expect(oct.empieza).toBe(3) // 1 de octubre de 2026 es jueves
    expect(nov.dias[2].marca).toBe('j')
  })

  it('arma un PDF de 3 hojas sin dibujos (sin señal) y con buen nombre', () => {
    const inf = armarInformeFamilia({ hijo: { apodo: 'José Mamani', grado: 3 }, aprendizajes: de3, prog, hoy: '2026-10-21' })
    const doc = crearInformeFamiliaPdf(inf)
    expect(doc.getNumberOfPages()).toBe(3)
    expect(nombreArchivoInforme(inf)).toBe('informe-jose-mamani-2026-10-21.pdf')
  })

  it('la ronda anota sus errores contados para el informe', () => {
    const r = cerrarRonda(progresoVacio(), ['solo', 'no', 'no'], '2026-11-09', [{ tipo: 'tabla' }, { tipo: 'tabla' }])
    expect(r.pr.historial.at(-1).err).toEqual({ tabla: 2 })
    expect(cerrarRonda(progresoVacio(), ['solo'], '2026-11-09').pr.historial.at(-1).err).toBeUndefined()
  })

  describe('Secundaria', () => {
    const capsSec = capacidadesComoAprendizajes()
    const progSec = {
      'sec-lec': {
        nivel: 'P',
        monedas: 25,
        historial: [
          prueba('2026-10-10', 'inicio', { N: [2, 2], P: [1, 2], L: [0, 2] }),
          ronda('2026-10-11', 'P', 4, 1, 1, 'falta', { infiere: 2 }),
          ronda('2026-10-12', 'P', 5, 1, 0, 'sube', { evalua: 1 }),
        ],
      },
      'sec-log': { nivel: 'OK', historial: [ronda('2026-10-13', 'L', 6, 0, 0, 'super')] },
      'sec-ora': { nivel: 'P', historial: [{ fecha: '2026-10-14', nivel: 'N', casa: true, resultado: 'si', tipo: 'sube' }] },
    }
    const inf = armarInformeFamilia({
      hijo: { apodo: 'Rosa', grado: 2, departamento: 'Pando' },
      aprendizajes: capsSec,
      prog: progSec,
      hoy: '2026-10-21',
      nivel: 'Secundaria',
    })

    it('cada capacidad de la Estrategia aporta a las del objetivo de Secundaria', () => {
      const lec = inf.filas.find((f) => f.id === 'sec-lec')
      expect(lec.caps).toEqual(['ide', 'cri'])
      expect(inf.capacidades.map((c) => c.nombre)).toEqual([
        'Identidad cultural',
        'Valores sociocomunitarios',
        'Conciencia crítica',
        'Espiritualidad',
      ])
      // Identidad cultural sale sólo de la lectura: 9 de 12 resueltas solo.
      expect(inf.capacidades.find((c) => c.clave === 'ide').pct).toBe(75)
      // Lo oral se hace en casa: no hay % pero sí actividades.
      expect(inf.capacidades.find((c) => c.clave === 'val')).toMatchObject({ pct: null, actividades: 1 })
    })

    it('espiritualidad va sin %, aunque haya juegos', () => {
      expect(inf.capacidades.find((c) => c.clave === 'esp')).toMatchObject({ pct: null, sinPct: true })
    })

    it('cuenta los errores de lectura, trae actividades de casa y del aula, y el álbum es de lugares', () => {
      expect(inf.errores[0]).toMatchObject({ tipo: 'infiere', veces: 2 })
      const p = inf.pendientes.find((x) => x.id === 'sec-lec')
      expect(p.enCasa.length).toBeGreaterThan(0)
      expect(p.enAula.length).toBeGreaterThan(0)
      expect(inf.album.total).toBe(12)
      expect(inf.t.superados).toBe('Capacidades superadas')
      expect(inf.crecer).toMatch(/enséñe|enseñe/)
      expect(inf.region).toBe('oriente')
    })

    it('arma el PDF de 3 hojas', () => {
      expect(crearInformeFamiliaPdf(inf).getNumberOfPages()).toBe(3)
    })
  })

  it('antes de descargar dice cuánto le falta para el informe completo', () => {
    const f = faltaParaInforme({ aprendizajes: de3, prog })
    // mat-3-n-f0 tiene inicio y cierre; cyl-3-pt-f0 es «en casa» y ya hizo una.
    expect(f.listos).toBe(de3.filter((a) => ['mat-3-n-f0', 'cyl-3-pt-f0'].includes(a.id)).length)
    expect(f.sinCierre).toEqual([porId['mat-3-n-f1'].texto.replace(/\.$/, '')])
    expect(f.sinEmpezar.length).toBe(de3.length - 3)
    expect(f.completo).toBe(false)
    const todo = Object.fromEntries(
      de3.map((a) => [a.id, { historial: [{ fecha: '2026-10-01', casa: true, resultado: 'si' }, prueba('2026-10-01', 'inicio', { N: [1, 2] }), prueba('2026-10-20', 'cierre', { N: [2, 2] })] }]),
    )
    expect(faltaParaInforme({ aprendizajes: de3, prog: todo }).completo).toBe(true)
  })

  it('en Secundaria no pide prueba de cierre', () => {
    const caps = capacidadesComoAprendizajes()
    const f = faltaParaInforme({
      aprendizajes: caps,
      nivel: 'Secundaria',
      prog: { 'sec-lec': { historial: [prueba('2026-10-01', 'inicio', { N: [1, 2] }), ronda('2026-10-02', 'N', 5, 1, 0)] } },
    })
    expect(f).toMatchObject({ listos: 1, total: 5, sinCierre: [] })
    expect(f.sinEmpezar).toContain('Escritura')
  })
})

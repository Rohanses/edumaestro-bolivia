import { describe, expect, it } from 'vitest'
import {
  agregarFortalecimiento,
  claveDeMateria,
  fortalecimientoParaPdc,
  materiasDelPdc,
  objetivosDe,
  quitarFortalecimiento,
  relacionadosConAvance,
} from './bancoFortalecimiento.js'
import { BANCO_FORTALECIMIENTO } from './bancoFortalecimientoDatos.js'
import { AREAS_REFUERZO } from './rutaRefuerzoDatos.js'
import { formatoGuardadoAlDocumento, formatoParaGuardar } from './formatoGuardado.js'

describe('el banco de fortalecimiento', () => {
  it('cubre cada aprendizaje fundamental del Anexo 1 de Primaria, palabra por palabra', () => {
    for (const clave of ['mat', 'cyl']) {
      const oficiales = Object.entries(AREAS_REFUERZO[clave].grados).flatMap(([g, doms]) =>
        doms.flatMap((d) => d.fundamentales.map((t) => `${g}|${t}`)),
      )
      const banco = BANCO_FORTALECIMIENTO[clave].map((o) => `${o.grado}|${o.objetivo}`)
      expect(banco).toEqual(oficiales)
    }
  })

  it('Inicial: cada indicador del Anexo 2, con sus dos grupos (no tres)', () => {
    const oficiales = Object.entries(AREAS_REFUERZO.ini.grados).flatMap(([g, doms]) =>
      doms.flatMap((d) => d.indicadores.map((i) => `${g}|${i.texto}`)),
    )
    expect(BANCO_FORTALECIMIENTO.ini.map((o) => `${o.grado}|${o.objetivo}`)).toEqual(oficiales)
    expect(BANCO_FORTALECIMIENTO.ini.every((o) => Object.keys(o.estaciones).join() === 'P,L')).toBe(true)
  })

  it('cada objetivo trae propósito, las actividades de sus estaciones y cómo verificar', () => {
    for (const [clave, lista] of Object.entries(BANCO_FORTALECIMIENTO)) {
      const estaciones = clave === 'ini' ? ['P', 'L'] : ['N', 'P', 'L']
      for (const o of lista) {
        expect(o.proposito.length, o.id).toBeGreaterThan(20)
        expect(o.verificacion.length, o.id).toBeGreaterThan(20)
        for (const k of estaciones) {
          expect(o.estaciones[k]?.titulo, `${o.id} ${k}`).toBeTruthy()
          expect(o.estaciones[k]?.actividad.length, `${o.id} ${k}`).toBeGreaterThan(60)
        }
      }
    }
    expect(new Set(Object.values(BANCO_FORTALECIMIENTO).flat().map((o) => o.id)).size).toBe(
      Object.values(BANCO_FORTALECIMIENTO).flat().length,
    )
  })
})

describe('el botón del PDC', () => {
  it('sólo ofrece banco a las materias que lo tienen', () => {
    expect(claveDeMateria({ nivel: 'Primaria', area: 'Matemática' })).toBe('mat')
    expect(claveDeMateria({ nivel: 'Primaria', area: 'Comunicación y Lenguajes' })).toBe('cyl')
    expect(claveDeMateria({ nivel: 'Primaria', area: 'Ciencias Naturales' })).toBeNull()
    expect(claveDeMateria({ nivel: 'Secundaria', area: 'Matemática' })).toBeNull()
    const m = materiasDelPdc({ nivel: 'Primaria', areas: [{ area: 'Matemática' }, { area: 'Ciencias Naturales' }] })
    expect(m).toEqual([
      { area: 'Matemática', clave: 'mat' },
      { area: 'Ciencias Naturales', clave: null },
    ])
    // Inicial no reparte sus objetivos por campo: es una sola materia.
    expect(materiasDelPdc({ nivel: 'Inicial', areas: [{ area: 'Campo A' }, { area: 'Campo B' }] })).toHaveLength(1)
  })

  it('muestra los objetivos del grado y del anterior; en Inicial sólo su año', () => {
    const g = objetivosDe({ clave: 'mat', grado: '3°' })
    expect(g.map((x) => x.grado)).toEqual([3, 2])
    expect(g[0].items).toHaveLength(6)
    expect(objetivosDe({ clave: 'cyl', grado: '1°' }).map((x) => x.grado)).toEqual([1])
    expect(objetivosDe({ clave: 'ini', grado: '2°' }).map((x) => x.grado)).toEqual([2])
  })

  it('guarda una copia del objetivo y no lo repite', () => {
    const id = BANCO_FORTALECIMIENTO.mat.find((o) => o.grado === 3).id
    const f = fortalecimientoParaPdc({ clave: 'mat', id })
    expect(f).toMatchObject({ clave: 'mat', materia: 'Matemática', grado: 3 })
    expect(Object.keys(f.estaciones)).toEqual(['N', 'P', 'L'])
    let lista = agregarFortalecimiento([], f)
    lista = agregarFortalecimiento(lista, f)
    expect(lista).toHaveLength(1)
    expect(quitarFortalecimiento(lista, id)).toEqual([])
  })

  it('viaja con el PDC guardado para bajarlo igual del historial', () => {
    const f = fortalecimientoParaPdc({ clave: 'ini', id: BANCO_FORTALECIMIENTO.ini[0].id })
    const guardado = formatoParaGuardar({ fortalecimiento: [f] })
    expect(guardado.fortalecimiento).toEqual([f])
    expect(formatoGuardadoAlDocumento(guardado).fortalecimiento).toEqual([f])
    // Sin fortalecimiento ni formato distinto, no se ocupa la columna.
    expect(formatoParaGuardar({ fortalecimiento: [] })).toBeNull()
  })

  it('marca los objetivos que se relacionan con lo que el PDC avanza', () => {
    // «La adición…» en 3.°: la base es la adición de 2.° (3.° no la tiene en su Anexo 1).
    const ids = relacionadosConAvance({ clave: 'mat', grado: '3°', temas: ['La adición con números de tres cifras'] })
    expect([...ids]).toHaveLength(1)
    const o = BANCO_FORTALECIMIENTO.mat.find((x) => ids.has(x.id))
    expect(o).toMatchObject({ grado: 2 })
    expect(o.objetivo).toMatch(/adición y sustracción/)
    // Sin temas no se inventa relación.
    expect(relacionadosConAvance({ clave: 'cyl', grado: '2°', temas: [] }).size).toBe(0)
  })

  it('dice de dónde sale cada objetivo, para no hacer pasar una selección por lista oficial', () => {
    const f = fortalecimientoParaPdc({ clave: 'mat', id: BANCO_FORTALECIMIENTO.mat[0].id })
    expect(f.fuente).toMatch(/Anexo 1/)
    const i = fortalecimientoParaPdc({ clave: 'ini', id: BANCO_FORTALECIMIENTO.ini[0].id })
    expect(i.fuente).toMatch(/Anexo 2/)
  })
})

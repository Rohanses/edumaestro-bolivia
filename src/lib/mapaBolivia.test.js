import { describe, it, expect } from 'vitest'
import { DEPARTAMENTOS, PROPORCION_BOLIVIA } from './mapaBolivia.js'
import { dinamicasDeTema, asuntoDeTema } from './dinamicasPrimaria.js'
import { puntosDiagrama, hayDiagrama } from './dinamicasDiagramas.js'

/**
 * El mapa de Bolivia es el dibujo que más temas sirve de todo Primaria: 306 de
 * Ciencias Sociales hablan de departamentos, regiones o límites.
 *
 * Lo que estas pruebas defienden es que sea CORRECTO. Un mapa con ocho
 * departamentos, con Tarija al norte o con Sucre fuera de Chuquisaca se lo caza
 * cualquier maestro de Sociales, y estas hojas se reparten en el aula.
 */

const CLAVES = [
  'pando',
  'beni',
  'lapaz',
  'cochabamba',
  'santacruz',
  'oruro',
  'potosi',
  'chuquisaca',
  'tarija',
]

describe('el mapa', () => {
  it('tiene los nueve departamentos, ni uno más', () => {
    expect(Object.keys(DEPARTAMENTOS).sort()).toEqual([...CLAVES].sort())
  })

  it('cada contorno es un polígono cerrado y dibujable', () => {
    for (const [clave, dep] of Object.entries(DEPARTAMENTOS)) {
      expect(dep.contorno.length, clave).toBeGreaterThan(30)
      expect(dep.contorno[0], `${clave}: el contorno no cierra`).toEqual(
        dep.contorno[dep.contorno.length - 1],
      )
      for (const [x, y] of dep.contorno) {
        expect(x >= 0 && x <= 1 && y >= 0 && y <= 1, `${clave}: punto fuera del mapa`).toBe(true)
      }
    }
  })

  // La geografía de verdad: en el mapa la y crece hacia el sur.
  it('cada departamento está donde le toca', () => {
    const y = (c) => DEPARTAMENTOS[c].centro[1]
    const x = (c) => DEPARTAMENTOS[c].centro[0]
    expect(y('pando'), 'Pando es el más al norte').toBeLessThan(y('beni'))
    expect(y('beni')).toBeLessThan(y('cochabamba'))
    expect(y('cochabamba')).toBeLessThan(y('potosi'))
    expect(y('tarija'), 'Tarija es el más al sur').toBeGreaterThan(y('potosi'))
    expect(x('santacruz'), 'Santa Cruz es el más al este').toBeGreaterThan(x('cochabamba'))
    expect(x('lapaz'), 'La Paz es el más al oeste').toBeLessThan(x('cochabamba'))
  })

  it('no sale deformado: conserva la proporción del país', () => {
    expect(PROPORCION_BOLIVIA).toBeGreaterThan(1)
    expect(PROPORCION_BOLIVIA).toBeLessThan(1.3)
  })

  it('cada departamento sabe su capital y su región', () => {
    expect(DEPARTAMENTOS.chuquisaca.capital).toBe('Sucre')
    expect(DEPARTAMENTOS.pando.capital).toBe('Cobija')
    expect(DEPARTAMENTOS.beni.capital).toBe('Trinidad')
    const porRegion = {}
    for (const d of Object.values(DEPARTAMENTOS)) {
      porRegion[d.region] = (porRegion[d.region] ?? 0) + 1
    }
    expect(porRegion).toEqual({ altiplano: 3, valle: 3, llano: 3 })
  })

  it('el rótulo cae dentro del departamento, no en su punto más estrecho', () => {
    for (const [clave, dep] of Object.entries(DEPARTAMENTOS)) {
      expect(dep.rotulo, clave).toHaveLength(2)
      // Chuquisaca era el caso: su centro geométrico deja 0,109 de ancho y el
      // nombre no cabía.
      expect(dep.anchoRel, `${clave}: no hay sitio para el nombre`).toBeGreaterThan(0.12)
    }
  })

  it('está registrado como diagrama, con sus puntos para señalar', () => {
    expect(hayDiagrama('mapaBolivia')).toBe(true)
    const puntos = puntosDiagrama('mapaBolivia')
    expect(puntos.length).toBeGreaterThanOrEqual(3)
    for (const p of puntos) {
      expect(p.x > 0 && p.x < 1 && p.y > 0 && p.y < 1, `${p.nombre} fuera del mapa`).toBe(true)
    }
  })
})

describe('las hojas de geografía', () => {
  const ctx = { area: 'Ciencias Sociales', nivel: 'Primaria', grado: '4.to' }

  it('un tema de departamentos trae el mapa', () => {
    expect(asuntoDeTema(ctx.area, 'Los departamentos de Bolivia').asunto).toBe('geografia')
    const d = dinamicasDeTema('Los departamentos de Bolivia', ctx)
    const senalar = d.find((x) => x.tipo === 'senalar')
    expect(senalar?.diagrama).toBe('mapaBolivia')
    // Sin nombres: si el mapa los trajera escritos, la actividad se resuelve
    // copiando.
    expect(senalar?.opcionesDiagrama?.nombresVisibles).toBe(false)
  })

  it('ordenar de norte a sur está en el orden real', () => {
    const { elementos } = dinamicasDeTema('Las regiones de Bolivia', ctx).find(
      (x) => x.tipo === 'ordenar',
    )
    const porNombre = Object.fromEntries(
      Object.values(DEPARTAMENTOS).map((d) => [d.nombre, d.centro[1]]),
    )
    const enOrden = [...elementos].sort((a, b) => a.valor - b.valor)
    for (let i = 1; i < enOrden.length; i++) {
      expect(
        porNombre[enOrden[i].texto],
        `${enOrden[i - 1].texto} debería ir más al norte que ${enOrden[i].texto}`,
      ).toBeGreaterThan(porNombre[enOrden[i - 1].texto])
    }
  })

  it('colorear por región reparte los nueve entre las tres claves', () => {
    const d = dinamicasDeTema('Los pisos ecológicos', ctx).find((x) => x.tipo === 'colorear')
    expect(d.celdas).toHaveLength(9)
    const colores = new Set(d.clave.map((c) => c.color))
    for (const celda of d.celdas) expect(colores.has(celda.color), celda.texto).toBe(true)
  })
})

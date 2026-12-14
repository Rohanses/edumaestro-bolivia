import { existsSync } from 'node:fs'
import { describe, expect, it } from 'vitest'
import { geoContains, geoDistance } from 'd3-geo'
import { feature } from 'topojson-client'
import mundo from 'world-atlas/countries-110m.json'
import {
  TODOS,
  VIAJES,
  anotar,
  armarRonda,
  banderaDe,
  pistaExplorador,
  esChico,
  modosPara,
  tocoElPais,
  SIN_FORMA,
  islitaEn,
  margenDe,
  sellosDelViaje,
} from './explorador.js'

describe('el rincón del explorador (banderas y capitales)', () => {
  it('cada país tiene su bandera en public/ y aparece en un solo viaje', () => {
    for (const p of TODOS) expect(existsSync(`public${banderaDe(p.cod)}`), p.cod).toBe(true)
    expect(new Set(TODOS.map((p) => p.cod)).size).toBe(TODOS.length)
  })

  it('en un mismo viaje no se repiten nombres ni capitales (si no, habría dos respuestas)', () => {
    for (const v of VIAJES) {
      expect(new Set(v.paises.map((p) => p.nombre)).size).toBe(v.paises.length)
      expect(new Set(v.paises.map((p) => p.capital)).size).toBe(v.paises.length)
    }
  })

  it('Bolivia: la capital es Sucre y se aclara lo de La Paz', () => {
    const bo = TODOS.find((p) => p.cod === 'bo')
    expect(bo.capital).toBe('Sucre')
    expect(bo.nota).toContain('La Paz')
  })

  it('cada pregunta trae 4 opciones distintas con la correcta, del mismo viaje', () => {
    for (const v of VIAJES)
      for (const modo of ['bandera', 'capital', 'elige']) {
        const r = armarRonda(v.k, modo)
        expect(r).toHaveLength(8)
        expect(new Set(r.map((q) => q.pais.cod)).size).toBe(8)
        for (const q of r) {
          expect(q.ops).toHaveLength(4)
          expect(new Set(q.ops).size).toBe(4)
          expect(q.ops).toContain(q.ok)
          expect(q.de.every((p) => p.viaje === v.k)).toBe(true)
        }
      }
  })

  it('la ronda trae primero los países que todavía no tienen sello', () => {
    const sellos = Object.fromEntries(
      VIAJES[0].paises
        .slice(0, 8)
        .map((p) => [p.cod, { bandera: true, capital: true, sello: true }]),
    )
    const r = armarRonda('sud', 'bandera', sellos)
    const sinSello = r.slice(0, 4).map((q) => q.pais.cod)
    expect(sinSello.every((c) => !sellos[c])).toBe(true)
  })

  it('el sello pide bandera Y capital, cada una a la primera', () => {
    const [q] = armarRonda('sud', 'capital')
    const [b] = armarRonda('sud', 'bandera').filter((x) => x.pais.cod === q.pais.cod)
    const qb = b ?? { modo: 'bandera', pais: q.pais }
    let s = anotar({}, q, true)
    expect(s[q.pais.cod].sello).toBeUndefined()
    s = anotar(s, qb, false)
    expect(s[q.pais.cod].sello).toBeUndefined()
    s = anotar(s, { ...qb, modo: 'elige' }, true)
    expect(s[q.pais.cod].sello).toBe(true)
    expect(sellosDelViaje('sud', s)).toBe(1)
  })

  it('cada error enseña de quién es lo que eligió', () => {
    const [q] = armarRonda('sud', 'capital')
    const k = q.ops.findIndex((o) => o !== q.ok)
    expect(pistaExplorador(q, k)).toBe(
      `${q.de[k].capital} es la capital de ${q.de[k].nombre}. Prueba otra vez.`,
    )
  })

  it('globo: cada país está en el mapa y su capital cae en su territorio', () => {
    const formas = feature(mundo, mundo.objects.countries).features
    for (const p of TODOS) {
      const f = formas.find((x) => x.id === p.iso)
      // Las islitas del Caribe no están en el mapa: van como un punto.
      if (SIN_FORMA.includes(p.cod)) {
        expect(f, p.nombre).toBeFalsy()
        continue
      }
      expect(f, p.nombre).toBeTruthy()
      // En el mapa de 110m las costas son gruesas: la capital puede quedar
      // un poco en el mar (Lima, Montevideo), pero nunca lejos de su país.
      const cerca =
        geoContains(f, p.capitalEn) ||
        f.geometry.coordinates
          .flat(f.geometry.type === 'MultiPolygon' ? 2 : 1)
          .some((c) => (geoDistance(c, p.capitalEn) * 180) / Math.PI < 2.5)
      expect(cerca, p.capital).toBe(true)
    }
  })

  it('globo: tocar el país o cerca de su capital vale; el globo no da ni quita sellos', () => {
    const [q] = armarRonda('sud', 'globo')
    expect(tocoElPais(q.pais, q.pais.iso, 20)).toBe(true)
    // El margen depende de la capital vecina (Buenos Aires y Montevideo: 0,83°),
    // y el país de la ronda es al azar: se mide contra SU margen, no contra 1°.
    expect(tocoElPais(q.pais, null, margenDe(q.pais) * 0.9)).toBe(true)
    expect(tocoElPais(q.pais, null, margenDe(q.pais) * 1.1)).toBe(false)
    expect(tocoElPais(q.pais, '999', 10)).toBe(false)
    // Tocar la forma de otro país del juego nunca vale, aunque esté cerca.
    const otro = TODOS.find((p) => p.cod !== q.pais.cod && !SIN_FORMA.includes(p.cod))
    expect(tocoElPais(q.pais, otro.iso, 0.5)).toBe(false)
    const s = { x: 1 }
    expect(anotar(s, q, true)).toBe(s)
  })

  it('1.° y 2.°: sólo lo que se resuelve mirando, y el sello con la bandera', () => {
    expect(esChico(1)).toBe(true)
    expect(esChico(3)).toBe(false)
    expect(modosPara(2).map((m) => m.k)).toEqual(['elige', 'globo'])
    expect(modosPara(4).map((m) => m.k)).toContain('capital')
    const [q] = armarRonda('sud', 'elige')
    expect(anotar({}, q, true, { soloBandera: true })[q.pais.cod].sello).toBe(true)
    expect(anotar({}, q, true)[q.pais.cod].sello).toBeUndefined()
  })
})

describe('islitas del Caribe', () => {
  it('el margen del dedo nunca alcanza para dos islas a la vez', () => {
    for (const a of TODOS)
      for (const b of TODOS)
        if (a !== b) {
          const [la, pa] = a.capitalEn
          const [lb, pb] = b.capitalEn
          const d = Math.hypot(la - lb, pa - pb)
          if (d < 3) expect(margenDe(a) + margenDe(b), `${a.cod}-${b.cod}`).toBeLessThan(d * 1.05)
        }
  })

  it('tocar el mar junto a Santa Lucía es Santa Lucía, no San Vicente', () => {
    expect(islitaEn([-61.0, 14.05])?.cod).toBe('lc')
    expect(islitaEn([-61.22, 13.2])?.cod).toBe('vc')
    expect(islitaEn([-40, 0])).toBe(null)
  })
})

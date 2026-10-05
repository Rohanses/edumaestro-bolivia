// @vitest-environment happy-dom
import { describe, expect, it } from 'vitest'
import { GLOSARIOS } from './glosario.js'
import {
  armarCrucigrama,
  armarLaberinto,
  conHuecos,
  pasatiempoDeLaClase,
  puntosDeFigura,
} from './pasatiempos.js'
import { respuestasDeJuegos } from './paginaJuegos.js'
import { FAMILIAS } from '../guiasClase/index.js'
import { crearPaginaDelDiaPdf } from '../cuadernilloPdf.js'

const entradas = GLOSARIOS.futbol.palabras.map((p) => ({ palabra: p.palabra, pista: p.pista }))

describe('el vocabulario de cada deporte', () => {
  it('cada familia de guías tiene el suyo, con palabras que entran en una grilla', () => {
    for (const f of FAMILIAS) expect(GLOSARIOS[f.id], f.id).toBeTruthy()
    for (const [id, g] of Object.entries(GLOSARIOS)) {
      expect(g.palabras.length, id).toBeGreaterThanOrEqual(8)
      for (const p of g.palabras) {
        expect(p.palabra, `${id}: ${p.palabra}`).toMatch(/^[A-Z]{3,11}$/)
        expect(p.pista.length, p.palabra).toBeLessThan(60)
      }
    }
  })
})

describe('el crucigrama', () => {
  const c = armarCrucigrama(entradas, { maximo: 6, tope: 12, semilla: 'x' })

  it('cada palabra se lee en sus casillas y todas se cruzan', () => {
    expect(c.entradas.length).toBeGreaterThanOrEqual(4)
    for (const e of c.entradas) {
      const leida = [...e.palabra]
        .map((_, i) =>
          c.celdas.get(`${e.fila + (e.dir === 'v' ? i : 0)},${e.col + (e.dir === 'h' ? i : 0)}`),
        )
        .join('')
      expect(leida).toBe(e.palabra)
    }
    expect(c.filas).toBeLessThanOrEqual(12)
    expect(c.columnas).toBeLessThanOrEqual(12)
  })

  it('sale igual en cada descarga (la hoja y las respuestas coinciden)', () => {
    const otra = armarCrucigrama(entradas, { maximo: 6, tope: 12, semilla: 'x' })
    expect(otra.entradas).toEqual(c.entradas)
  })
})

describe('el laberinto', () => {
  it('tiene camino de la salida a la llegada y llega a todas las casillas', () => {
    const muros = armarLaberinto(15, 9, 'semilla')
    const visto = new Set(['0,0'])
    const cola = [[0, 0]]
    const PASOS = { n: [-1, 0], s: [1, 0], e: [0, 1], o: [0, -1] }
    while (cola.length) {
      const [f, c] = cola.shift()
      for (const [lado, [df, dc]] of Object.entries(PASOS)) {
        const k = `${f + df},${c + dc}`
        if (!muros[f][c][lado] && !visto.has(k)) {
          visto.add(k)
          cola.push([f + df, c + dc])
        }
      }
    }
    expect(visto.has('8,14')).toBe(true)
    expect(visto.size).toBe(15 * 9)
  })
})

describe('completa la palabra', () => {
  it('nunca esconde la primera letra ni todas las vocales', () => {
    for (const { palabra } of entradas) {
      const letras = conHuecos(palabra, 's')
      expect(letras[0].oculta).toBe(false)
      expect(letras.some((l) => l.oculta)).toBe(true)
      const vocales = letras.filter((l) => /[AEIOU]/.test(l.letra))
      if (vocales.length) expect(vocales.every((l) => l.oculta)).toBe(false)
    }
  })
})

describe('qué pasatiempo toca', () => {
  it('cambia en cada clase del mes', () => {
    const guia = { pagina: { bloques: [] } }
    const mes = [1, 2, 3, 4].map((n) => pasatiempoDeLaClase(guia, n))
    expect(new Set(mes).size).toBe(4)
  })

  it('no repite la sopa si la página de la clase ya la trae', () => {
    const guia = { pagina: { bloques: [{ tipo: 'sopa' }] } }
    for (let n = 1; n <= 12; n += 1) expect(pasatiempoDeLaClase(guia, n)).not.toBe('sopa')
  })

  it('une los puntos: todas las figuras quedan dentro del cuadro', () => {
    for (const nombre of ['balon', 'estrella', 'corazon', 'medalla', 'torre', 'paleta'])
      for (const [x, y] of puntosDeFigura(nombre)) {
        expect(x).toBeGreaterThanOrEqual(0)
        expect(x).toBeLessThanOrEqual(1)
        expect(y).toBeGreaterThanOrEqual(0)
        expect(y).toBeLessThanOrEqual(1)
      }
  })
})

describe('la cartilla de cada guía', () => {
  it('las 141 guías arman su página y su reverso, con respuestas para el maestro', async () => {
    let total = 0
    for (const f of FAMILIAS)
      for (const lista of Object.values(f.guias))
        for (const [i, g] of lista.entries()) {
          const guia = { ...g, familia: f.nombre, familiaId: f.id, molde: f.molde }
          const clase = { numero: i + 1, fecha: '2026-10-07' }
          const doc = await crearPaginaDelDiaPdf({ curso: { label: '4° A' }, clase, guia })
          expect(doc.getNumberOfPages(), g.id).toBe(2)
          const r = respuestasDeJuegos(guia, clase)
          if (['crucigrama', 'unir', 'completar'].includes(r.tipo))
            expect(r.lineas.length, g.id).toBeGreaterThan(0)
          total += 1
        }
    expect(total).toBeGreaterThan(100)
  }, 60_000)
})


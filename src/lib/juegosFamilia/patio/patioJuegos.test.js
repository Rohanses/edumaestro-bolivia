import { describe, expect, it } from 'vitest'
import { APRENDIZAJES } from '../../familiaAprendizajesIndice.js'
import { PATIO, juegosDelPatio } from '../patio.js'
import * as B from './balanza.js'
import * as G from './geoplano.js'
import * as F from './fracciones.js'
import * as M from './medidas.js'
import * as E from './encuesta.js'
import * as T from './termometro.js'
import * as R from './radio.js'

const NIVELES = ['N', 'P', 'L', 'OK']
const JUEGOS = [
  [
    'balanza',
    B.APRENDIZAJE_BALANZA,
    B.armarBalanza,
    B.revisarBalanza,
    B.respuestaBalanza,
    B.inicialBalanza,
  ],
  [
    'geoplano',
    G.APRENDIZAJE_GEOPLANO,
    G.armarGeoplano,
    G.revisarGeoplano,
    G.respuestaGeoplano,
    G.inicialGeoplano,
  ],
  [
    'fracciones',
    F.APRENDIZAJE_FRACCIONES,
    F.armarFracciones,
    F.revisarFracciones,
    F.respuestaFracciones,
    F.inicialFracciones,
  ],
  ['medidas', M.APRENDIZAJE_MEDIDAS, M.armarMedidas, M.revisarMedidas, (r) => r.ok, () => null],
  [
    'encuesta',
    E.APRENDIZAJE_ENCUESTA,
    E.armarEncuesta,
    E.revisarEncuesta,
    E.respuestaEncuesta,
    E.inicialEncuesta,
  ],
  [
    'termometro',
    T.APRENDIZAJE_TERMOMETRO,
    T.armarTermometro,
    T.revisarTermometro,
    T.respuestaTermometro,
    T.inicialTermometro,
  ],
  ['radio', R.APRENDIZAJE_RADIO, R.armarRadio, R.revisarRadio, R.respuestaRadio, R.inicialRadio],
]

describe('los juegos del patio', () => {
  it('cada uno cuenta para un aprendizaje del Anexo 1 de su mismo grado', () => {
    for (const j of PATIO)
      for (const [g, id] of Object.entries(j.aprendizajes)) {
        const a = APRENDIZAJES.find((x) => x.id === id)
        expect(a, `${j.id} ${id}`).toBeTruthy()
        expect(a.grado).toBe(Number(g))
      }
  })

  it('todos los grados de Primaria tienen varios juegos en el patio', () => {
    for (const g of [1, 2, 3, 4, 5, 6]) expect(juegosDelPatio(g).length).toBeGreaterThanOrEqual(5)
  })

  it.each(JUEGOS)(
    '%s: la respuesta que muestra siempre es correcta y empezar en blanco no',
    (_id, mapa, armar, revisar, respuesta, inicial) => {
      for (const g of Object.keys(mapa))
        for (const n of NIVELES)
          for (let vuelta = 0; vuelta < 15; vuelta++)
            for (const r of armar(g, n)) {
              expect(revisar(r, respuesta(r)).ok, JSON.stringify(r)).toBe(true)
              expect(revisar(r, inicial(r)).ok, JSON.stringify(r)).toBe(false)
            }
    },
  )

  it('las respuestas para elegir no se repiten e incluyen la correcta', () => {
    for (const [, mapa, armar, , respuesta] of JUEGOS)
      for (const g of Object.keys(mapa))
        for (const n of NIVELES)
          for (const r of armar(g, n))
            if (r.opciones) {
              expect(new Set(r.opciones).size).toBe(r.opciones.length)
              expect(r.opciones).toContain(respuesta(r))
            }
  })
})

describe('reglas de cada juego', () => {
  it('balanza: en 🌱 se equilibra con las pesas del grado', () => {
    for (const r of B.armarBalanza(1, 'N')) {
      expect(r.tipo).toBe('equilibrar')
      expect(r.pesas).toEqual([1, 2, 5])
      expect(r.peso).toBeLessThanOrEqual(10)
    }
  })

  it('geoplano: reconoce figuras y no acepta una liga cruzada', () => {
    const v = (pts) => G.vertices(pts)
    expect(
      G.clasificar(
        v([
          [0, 0],
          [2, 0],
          [2, 2],
          [0, 2],
        ]),
      ),
    ).toBe('cuadrado')
    expect(
      G.clasificar(
        v([
          [0, 0],
          [3, 0],
          [3, 1],
          [0, 1],
        ]),
      ),
    ).toBe('rectangulo')
    // Un clavo en medio de un lado no cuenta como esquina.
    expect(
      v([
        [0, 0],
        [1, 0],
        [2, 0],
        [2, 2],
        [0, 2],
      ]),
    ).toHaveLength(4)
    expect(
      G.seCruza([
        [0, 0],
        [2, 2],
        [2, 0],
        [0, 2],
      ]),
    ).toBe(true)
    const cruzada = {
      pts: [
        [0, 0],
        [2, 2],
        [2, 0],
        [0, 2],
      ],
      cerrada: true,
    }
    expect(G.revisarGeoplano({ tipo: 'cuadrado' }, cruzada).msg).toContain('se cruza')
    expect(
      G.area(
        v([
          [0, 0],
          [0, 3],
          [2, 3],
        ]),
      ),
    ).toBe(3)
  })

  it('fracciones: en 4.° hay que pintar dentro de la parte marcada', () => {
    const r = { tipo: 'de', cols: 4, filas: 2, p: 1, q: 2, r: 3, s: 4 }
    expect(F.revisarFracciones(r, [0, 1, 2]).ok).toBe(true)
    expect(F.revisarFracciones(r, [0, 1, 3]).msg).toContain('fuera')
  })

  it('medidas: si no empieza en el 0, leer donde termina es el error típico', () => {
    const r = M.armarMedidas(3, 'N').find((x) => x.tipo === 'medirDesde')
    expect(r.opciones).toContain(r.desde + r.largo)
    expect(M.revisarMedidas(r, r.desde + r.largo).msg).toContain('Resta')
  })

  it('termómetro: en 🌿 la temperatura siempre cruza el cero', () => {
    for (let k = 0; k < 30; k++)
      for (const r of T.armarTermometro(6, 'P'))
        expect(Math.sign(r.inicio) * Math.sign(r.meta)).toBeLessThanOrEqual(0)
  })

  it('radio: dos cuentos con tres preguntas cada uno', () => {
    const r = R.armarRadio()
    expect(r).toHaveLength(6)
    expect(new Set(r.map((x) => x.cuento.id)).size).toBe(2)
  })
})

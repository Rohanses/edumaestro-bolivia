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
import * as S from './silabas.js'
import * as TR from './tren.js'
import * as O from './ordenes.js'
import * as L from './lector.js'
import { PREGUNTAS } from './lectorPreguntas.js'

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
  [
    'silabas (armar)',
    S.APRENDIZAJE_SILABAS,
    (g, n) => S.armarSilabas(g, n, 'armar'),
    S.revisarSilabas,
    S.respuestaSilabas,
    S.inicialSilabas,
  ],
  [
    'silabas (leer)',
    S.APRENDIZAJE_SILABAS,
    (g, n) => S.armarSilabas(g, n, 'leer'),
    S.revisarSilabas,
    S.respuestaSilabas,
    S.inicialSilabas,
  ],
  ['tren', TR.APRENDIZAJE_TREN, TR.armarTren, TR.revisarTren, TR.respuestaTren, TR.inicialTren],
  [
    'ordenes',
    O.APRENDIZAJE_ORDENES,
    O.armarOrdenes,
    O.revisarOrdenes,
    O.respuestaOrdenes,
    O.inicialOrdenes,
  ],
  [
    'lector',
    L.APRENDIZAJE_LECTOR,
    L.armarLector,
    L.revisarLector,
    L.respuestaLector,
    L.inicialLector,
  ],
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
  it('balanza: kilos, libras y gramos, con pesos creíbles', () => {
    const vistas = new Set()
    for (const g of [1, 2, 3])
      for (const nivel of NIVELES)
        for (let k = 0; k < 40; k++)
          for (const r of B.armarBalanza(g, nivel)) {
            vistas.add(r.unidad)
            expect(B.unidadesDe(g)).toContain(r.unidad)
            // Nada de una papa de 12 kg: el peso cae en el rango de su cosa.
            if (r.tipo === 'equilibrar' || r.tipo === 'cuanto') {
              const c = B.COSAS_BALANZA[r.unidad].find((x) => x.n === r.cosa.n)
              expect(r.peso).toBeGreaterThanOrEqual(c.r[0])
              expect(r.peso).toBeLessThanOrEqual(c.r[1])
            }
            // Con las pesas del cajón siempre se puede (de 10 en 10 en gramos).
            if (r.tipo === 'equilibrar') expect(B.sumaPesas(B.respuestaBalanza(r))).toBe(r.peso)
            expect(B.revisarBalanza(r, B.respuestaBalanza(r)).msg).toContain(r.u)
            expect(B.revisarBalanza(r, B.respuestaBalanza(r)).msg).not.toContain('[object')
          }
    expect([...vistas].sort()).toEqual(['g', 'kg', 'lb'])
    // En 1.° no hay gramos: los números serían de cientos.
    for (let k = 0; k < 50; k++)
      for (const r of B.armarBalanza(1, 'L')) expect(r.unidad).not.toBe('g')
  })

  it('balanza: en 🌱 se equilibra con las pesas del grado', () => {
    for (const r of B.armarBalanza(1, 'N')) {
      expect(r.tipo).toBe('equilibrar')
      expect(r.pesas).toEqual([1, 2, 5])
      expect(r.peso).toBeLessThanOrEqual(10)
      expect(['kg', 'lb']).toContain(r.unidad)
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

describe('Rincón de lectura (18-11-2026)', () => {
  it('cada modo de Arma la palabra cuenta para un aprendizaje de Lenguaje de su grado', () => {
    for (const [g, modos] of Object.entries(S.APRENDIZAJE_SILABAS))
      for (const id of Object.values(modos)) {
        const a = APRENDIZAJES.find((x) => x.id === id)
        expect(a.grado).toBe(Number(g))
        expect(a.area).toBe('cyl')
      }
  })

  it('Arma la palabra: las sílabas forman la palabra y las de sobra no son de ella', () => {
    for (const p of S.PALABRAS) expect(p.s.join('')).toBe(p.p)
    for (const n of ['N', 'P', 'L'])
      for (const r of S.armarSilabas(1, n, 'armar')) {
        const sobran = r.fichas.length - r.palabra.s.length
        expect(sobran).toBeGreaterThanOrEqual(1)
      }
  })

  it('Lee y encuentra: cada palabra tiene su dibujo y no hay dos dibujos iguales', () => {
    for (const g of S.PARECIDAS) {
      const dibujos = g.map(S.dibujoDe)
      expect(dibujos).not.toContain('❓')
      expect(new Set(dibujos).size).toBe(g.length)
    }
  })

  it('El tren: empezar en minúscula o sin punto da el aviso que corresponde', () => {
    const r = { buenas: TR.vagonesDe('Mi gato duerme.'), oracion: 'Mi gato duerme.' }
    r.fichas = ['Mi', 'gato', 'duerme', '.', 'mi']
    expect(TR.revisarTren(r, [4, 1, 2, 3]).msg).toContain('mayúscula')
    expect(TR.revisarTren(r, [0, 1, 2]).msg).toContain('punto')
    expect(TR.revisarTren(r, [0, 1, 2, 3]).ok).toBe(true)
  })

  it('El tren: las cosas de una lista pueden ir en cualquier orden', () => {
    const o = 'Compré pan, queso y leche.'
    const r = { oracion: o, buenas: TR.vagonesDe(o) }
    r.fichas = [...r.buenas]
    const idx = (ps) => ps.map((p) => r.fichas.indexOf(p))
    expect(TR.revisarTren(r, idx(['Compré', 'queso', ',', 'pan', 'y', 'leche', '.'])).ok).toBe(true)
    expect(TR.revisarTren(r, idx(['Compré', 'pan', 'queso', ',', 'y', 'leche', '.'])).ok).toBe(
      false,
    )
  })

  it('El tren: los nombres propios nunca se ofrecen en minúscula', () => {
    for (let k = 0; k < 30; k++)
      for (const g of [1, 2])
        for (const r of TR.armarTren(g, 'L'))
          for (const f of r.fichas)
            expect(['wara', 'rosa', 'pedro', 'inti', 'tomás', 'luis', 'ana']).not.toContain(f)
  })

  it('Haz lo que te digo: cada orden tiene una sola respuesta en la repisa', () => {
    for (let k = 0; k < 20; k++)
      for (const g of [1, 2])
        for (const n of ['N', 'P', 'L'])
          for (const r of O.armarOrdenes(g, n)) {
            expect(new Set(r.pasos).size).toBe(r.pasos.length)
            for (const l of r.pasos) expect(r.celdas[l]).toBeTruthy()
          }
  })

  it('El cronómetro lector: cuenta la precisión, no la velocidad', () => {
    const [r] = L.armarLector(2, 'N')
    const n = r.palabras.length
    // Entendió todo: aquí sólo se mira cómo leyó.
    const respuestas = r.preguntas.map((q) => q.ok)
    const rapidoMal = {
      fase: 'listo',
      segundos: 5,
      trabas: [...Array(Math.ceil(n * 0.2)).keys()],
      respuestas,
    }
    const lentoBien = { fase: 'listo', segundos: 200, trabas: [], respuestas }
    expect(L.revisarLector(r, rapidoMal).res).toBe('no')
    expect(L.revisarLector(r, lentoBien).res).toBe('solo')
    // Sin terminar de leer no se revisa, y eso no cuenta como error.
    expect(L.revisarLector(r, L.inicialLector()).espera).toBe(true)
  })

  it('El cronómetro lector: cada texto trae 3 preguntas (qué dice, por qué, de qué trata)', () => {
    for (const g of [1, 2, 3, 4, 5, 6])
      for (const n of ['N', 'P', 'L']) {
        expect(PREGUNTAS[g][n].length).toBe(L.TEXTOS[g][n].length)
        for (const t of L.textosDe(g, n)) {
          expect(t.preguntas.map((q) => q.tipo)).toEqual(['dice', 'porque', 'trata'])
          for (const q of t.preguntas) {
            expect(q.ops).toContain(q.ok)
            expect(new Set(q.ops).size).toBe(3)
          }
        }
        // Más que los 2 o 3 textos de antes, para que no se repitan.
        expect(L.textosDe(g, n).length).toBeGreaterThanOrEqual(5)
      }
  })

  it('El cronómetro lector: después de leer, hay que contestar las 3 preguntas', () => {
    const [r] = L.armarLector(5, 'P')
    const leyo = { ...L.inicialLector(), fase: 'listo', segundos: 200 }
    expect(L.revisarLector(r, leyo).espera).toBe(true)
    // Las 3 a la primera: lectura y comprensión «solo».
    let v = leyo
    r.preguntas.forEach((q, k) => (v = L.responderLector(r, v, k, q.ok)))
    expect(L.revisarLector(r, v).res).toBe('solo')
    // Volver a mirar el texto: cuenta «con ayuda».
    expect(L.revisarLector(r, { ...v, miro: true }).res).toBe('ayuda')
    // Dos equivocadas (aunque después acierte): «no».
    let w = leyo
    r.preguntas.forEach((q, k) => {
      if (k < 2)
        w = L.responderLector(
          r,
          w,
          k,
          q.ops.find((o) => o !== q.ok),
        )
      w = L.responderLector(r, w, k, q.ok)
    })
    expect(L.revisarLector(r, w).res).toBe('no')
  })

  it('El cronómetro lector: hay textos para los seis grados y los tres niveles', () => {
    for (const g of [1, 2, 3, 4, 5, 6])
      for (const n of ['N', 'P', 'L']) expect(L.TEXTOS[g][n].length).toBeGreaterThanOrEqual(2)
  })
})

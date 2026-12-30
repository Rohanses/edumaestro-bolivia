import { describe, expect, it } from 'vitest'
import { CIENCIA_CN_CS as JUEGOS_CIENCIA, registrarTodo } from './porGrado/todos.js'
import {
  MOLDES,
  armarCiencia,
  caminoMasCorto,
  correrCamino,
  juegoCiencia,
  leerMapa,
  tarjetasDe,
} from './ciencias.js'
// Cada nivel se registra al cargarse: en la app lo hace su pantalla.
import { CARTILLA } from './cartillaPrimaria.js'
import './cartillaSecundaria.js'
import { temasDe } from './cartilla.js'

const PRACTICOS = ['color', 'sesion', 'melodia', 'experimento']

// En la app cada grado llega en su trozo (porGrado.js); aquí, todos.
registrarTodo()

const GRADOS = [1, 2, 3, 4, 5, 6]
const AREAS = ['cn', 'cs', 'ing', 'val', 'mus', 'tec', 'art', 'ef']
// Una semilla fija para que una falla se pueda repetir.
const semilla = (s) => () => ((s = (s * 16807) % 2147483647) - 1) / 2147483646

describe('juegos de Ciencias Naturales y Sociales', () => {
  it('cada id es único y cada juego usa uno de los seis moldes', () => {
    const ids = JUEGOS_CIENCIA.map((j) => j.id)
    expect(new Set(ids).size).toBe(ids.length)
    for (const j of JUEGOS_CIENCIA) {
      expect(MOLDES, j.id).toContain(j.molde)
      expect(AREAS, j.id).toContain(j.area)
      expect(j.id.endsWith(`-${j.grado}`), j.id).toBe(true)
      expect(j.nombre && j.consigna, j.id).toBeTruthy()
    }
  })

  it('cada ronda se puede jugar: la respuesta está entre las opciones y no se repiten', () => {
    for (const j of JUEGOS_CIENCIA)
      for (let s = 1; s <= 25; s++) {
        const { pasos } = armarCiencia(j, semilla(s * 7919))
        expect(pasos.length, j.id).toBeGreaterThanOrEqual(
          ['linea', 'reto', 'experimento'].includes(j.molde) ? 1 : 4,
        )
        for (const p of pasos) {
          // Los moldes prácticos tienen su propia prueba (practica.test.js).
          if (PRACTICOS.includes(p.tipo)) continue
          if (p.tipo === 'pinta') {
            expect(p.titulo && p.guia, j.id).toBeTruthy()
            continue
          }
          if (p.tipo === 'ritmo') {
            expect(p.patron.length, j.id).toBeGreaterThanOrEqual(3)
            expect(
              p.patron.every((x) => x === 'x' || x === '.'),
              j.id,
            ).toBe(true)
            continue
          }
          if (p.tipo === 'camino') {
            const corto = caminoMasCorto(p)
            expect(corto, `${j.id}: mapa sin salida`).not.toBeNull()
            expect(corto, j.id).toBeGreaterThan(1)
            if (p.max) expect(corto, `${j.id}: no alcanzan las flechas`).toBeLessThanOrEqual(p.max)
            continue
          }
          if (p.tipo === 'reto') {
            expect(p.pasos.length, j.id).toBeGreaterThanOrEqual(3)
            continue
          }
          if (p.tipo === 'orden') {
            expect(p.pasos.length, j.id).toBeGreaterThanOrEqual(3)
            expect(new Set(p.pasos).size, j.id).toBe(p.pasos.length)
            continue
          }
          expect(p.ops, j.id).toContain(p.correcta)
          expect(new Set(p.ops).size, `${j.id}: ${p.ops}`).toBe(p.ops.length)
          expect(p.ops.length, j.id).toBeGreaterThanOrEqual(2)
          expect(p.ops.length, j.id).toBeLessThanOrEqual(4)
          expect(p.pregunta, j.id).not.toContain('{a}')
        }
        const claves = pasos.map((p) => p.tarjeta ?? p.pregunta ?? p.titulo)
        expect(new Set(claves).size, `${j.id}: pasos repetidos`).toBe(claves.length)
      }
  })

  it('las parejas y los dibujos no repiten respuesta (si no, dos opciones serían buenas)', () => {
    for (const j of JUEGOS_CIENCIA) {
      if (j.molde === 'parejas' || j.molde === 'escucha') {
        const ps = j.data.pares.split('|').map((p) => p.split('=').map((x) => x.trim()))
        for (const k of [0, 1]) expect(new Set(ps.map((p) => p[k])).size, j.id).toBe(ps.length)
      }
      if (j.molde === 'dibujo') {
        const ns = j.data.partes.split('|').map((p) => p.split('=')[1].trim())
        expect(new Set(ns).size, j.id).toBe(ns.length)
      }
      if (j.molde === 'canastas' || j.molde === 'mapa') {
        const ts = tarjetasDe(j).map(([t]) => t)
        expect(new Set(ts).size, `${j.id}: tarjeta en dos grupos`).toBe(ts.length)
        expect(Object.keys(j.data.grupos).length, j.id).toBeGreaterThanOrEqual(2)
      }
    }
  })
})

describe('Programa el camino', () => {
  it('Kusi llega, choca o se queda corto', () => {
    const m = leerMapa('K.#|..#|..M')
    expect(correrCamino(m, ['⬇️', '⬇️', '➡️', '➡️'])).toMatchObject({ ok: true, choco: null })
    expect(correrCamino(m, ['➡️', '➡️'])).toMatchObject({ ok: false, choco: 2 })
    expect(correrCamino(m, ['⬆️'])).toMatchObject({ ok: false, choco: 1 })
    expect(correrCamino(m, ['⬇️'])).toMatchObject({ ok: false, choco: null })
    expect(caminoMasCorto(m)).toBe(4)
  })
})

describe('Naturales y Sociales en la cartilla', () => {
  it('75 temas con juegos (39 de naturales y 36 de sociales) más 2 lecturas en familia', () => {
    const cuenta = { cn: 0, cs: 0 }
    for (const g of GRADOS)
      for (const area of ['cn', 'cs']) {
        expect(CARTILLA[g][area]).toHaveLength(3)
        cuenta[area] += CARTILLA[g][area].flat().length
      }
    expect(cuenta).toEqual({ cn: 41, cs: 36 })
  })

  it('cada juego del tema se abre y es del mismo grado', () => {
    for (const g of GRADOS)
      for (const area of ['cn', 'cs'])
        for (const t of CARTILLA[g][area].flat()) {
          if (t.lectura) expect(t.juegos).toEqual([])
          else expect(t.juegos.length, t.titulo).toBeGreaterThan(0)
          for (const j of t.juegos) {
            if (j[0] === 'ciencia') expect(juegoCiencia(j[1])?.grado, j[1]).toBe(g)
            if (j[0] === 'ciencia') expect(juegoCiencia(j[1])?.area, j[1]).toBe(area)
          }
          expect(
            temasDe(g, area)
              .flat()
              .find((x) => x.titulo === t.titulo).juegos,
          ).toHaveLength(t.juegos.length)
        }
  })

  it('usa todos los juegos de ciencias escritos', () => {
    const usados = new Set(
      GRADOS.flatMap((g) =>
        AREAS.flatMap((a) =>
          CARTILLA[g][a]
            .flat()
            .flatMap((t) => t.juegos)
            .filter((j) => j[0] === 'ciencia')
            .map((j) => j[1]),
        ),
      ),
    )
    expect(JUEGOS_CIENCIA.map((j) => j.id).filter((id) => !usados.has(id))).toEqual([])
  })

  it('Inglés y Valores: un tema por trimestre, con el 1.er trimestre gratis', () => {
    for (const g of GRADOS)
      for (const a of ['ing', 'val', 'mus', 'tec', 'art', 'ef']) {
        expect(CARTILLA[g][a].map((t) => t.length)).toEqual([1, 1, 1])
        const [t1, t2] = temasDe(g, a)
        expect(t1[0].juegos.filter((j) => j.ciencia).every((j) => j.libre)).toBe(true)
        expect(t2[0].juegos.some((j) => j.libre)).toBe(false)
        for (const t of temasDe(g, a).flat())
          expect(t.juegos.length, `${g} ${a} ${t.titulo}`).toBeGreaterThan(0)
      }
  })

  it('reproducción (5.°) y pubertad (6.°) son lectura en familia, sin juego', () => {
    const lecturas = GRADOS.flatMap((g) =>
      ['cn', 'cs'].flatMap((a) => CARTILLA[g][a].flat().filter((t) => t.lectura)),
    ).map((t) => t.titulo)
    expect(lecturas).toEqual(['Los sistemas reproductores', 'Descubriendo la pubertad'])
  })

  it('el primer tema de cada materia es gratis; los demás piden el Pase', () => {
    const t = temasDe(3, 'cn').flat()
    expect(t[0].juegos.every((j) => j.libre)).toBe(true)
    expect(t[1].juegos.some((j) => j.libre)).toBe(false)
  })
})

describe('ecuacionParabola (dueño, 21-12-2026: mostrar la ecuación)', () => {
  it('escribe la parábola como en el cuaderno', async () => {
    const { ecuacionParabola, leerGrafica } = await import('./ciencias.js')
    expect(ecuacionParabola(leerGrafica('q 1,0,0'))).toBe('y = x²')
    expect(ecuacionParabola(leerGrafica('q 1,-1,-4'))).toBe('y = (x + 1)² − 4')
    expect(ecuacionParabola(leerGrafica('q -2,0,4'))).toBe('y = −2x² + 4')
    expect(ecuacionParabola(leerGrafica('r 2,1'))).toBe(null)
  })
})

describe('preguntas al revés: más preguntas con los mismos datos (22-12-2026)', () => {
  const opcion = (x) => (x.startsWith('/familia/') ? x.replace(/^\S+\s+/, '') : x)
  it('«¿Cuál va en X?» tiene una sola respuesta buena, y es de ese grupo', () => {
    let vistas = 0
    for (const j of JUEGOS_CIENCIA.filter((x) => x.molde === 'canastas' || x.molde === 'mapa'))
      for (let s = 1; s <= 10; s++)
        for (const p of armarCiencia(j, semilla(s * 104729)).pasos.filter((x) => x.alReves)) {
          vistas += 1
          const g = /«(.+)»/.exec(p.pregunta)[1]
          const delGrupo = tarjetasDe(j)
            .filter(([, gg]) => gg === g)
            .map(([t]) => opcion(t))
          expect(delGrupo, j.id).toContain(p.correcta)
          for (const o of p.ops)
            if (o !== p.correcta) expect(delGrupo, `${j.id}: ${o}`).not.toContain(o)
        }
    expect(vistas).toBeGreaterThan(100)
  })

  it('«¿Qué va primero?» respeta el orden de la línea', () => {
    for (const j of JUEGOS_CIENCIA.filter((x) => x.molde === 'linea'))
      for (const p of armarCiencia(j, semilla(7)).pasos.filter((x) => x.alReves)) {
        const [a, b] = [...p.ops].sort((x, y) => p.tarjeta.indexOf(x) - p.tarjeta.indexOf(y))
        const linea = j.data.lineas.find((l) => p.pregunta.includes(`«${l.titulo}»`))
        const ps = linea.pasos.split('>').map((x) => x.trim())
        expect(ps.indexOf(a), j.id).toBeLessThan(ps.indexOf(b))
        expect(p.correcta).toBe(a)
      }
  })
})

import { describe, expect, it } from 'vitest'
import { TODOS_CIENCIA } from './porGrado/todos.js'
import { JUEGOS_SEC, CARTILLA_SEC } from '../familiaSecundaria/juegosCartillaSec.js'
import { JUEGOS_PRACTICA_SEC } from '../familiaSecundaria/practicaSec.js'
import { JUEGOS_PRACTICA_PRI } from './practicaPrimaria.js'
import { CARTILLA } from './cartillaPrimaria.js'
import { armarCiencia } from './ciencias.js'
import {
  BOTES,
  PARECIDO,
  distancia,
  leccionDe,
  leerMelodia,
  leerReceta,
  mezclarGotas,
  pistaColor,
} from './practica.js'
import { GUIAS_TECNICA } from '../../components/familia/practicaDibujos.js'

/**
 * Aprender haciendo (dueño, 30-12-2026): «el objetivo es que lo desarrollen,
 * lo apliquen y lo aprendan dentro de la plataforma», sin la cartilla del
 * colegio. Estas pruebas fijan esa regla.
 */
const PRACTICOS = [...JUEGOS_PRACTICA_PRI, ...JUEGOS_PRACTICA_SEC]
const TODOS = [...TODOS_CIENCIA, ...JUEGOS_SEC]
// «¿Cuál va en Anfibios?» muestra la tarjeta con su emoji; la lección, aparte.
const sinEmoji = (s) =>
  String(s).replace(
    /^\p{Extended_Pictographic}[\uFE0F\u200D\p{Extended_Pictographic}\p{EMod}]*\s+/u,
    '',
  )
const de = (molde) => PRACTICOS.filter((j) => j.molde === molde)

describe('«Aprende primero»: nada se pregunta sin enseñarlo antes', () => {
  it('cada respuesta de cada ronda está en la mini clase del juego', () => {
    const faltan = []
    let conLeccion = 0
    for (const j of TODOS) {
      const l = leccionDe(j)
      if (!l) continue
      conLeccion++
      const texto = JSON.stringify(l)
      for (let k = 0; k < 8; k++)
        for (const p of armarCiencia(j).pasos) {
          const buenas = p.tipo === 'orden' ? p.pasos : [p.correcta]
          for (const b of buenas)
            if (b && !texto.includes(JSON.stringify(sinEmoji(b)).slice(1, -1)))
              faltan.push(`${j.id}: «${b}»`)
        }
    }
    expect([...new Set(faltan)]).toEqual([])
    // Casi todos los juegos de preguntas tienen su lección.
    expect(conLeccion).toBeGreaterThan(600)
  })

  it('cada página trae entre 1 y 4 cosas, para leer en un celular', () => {
    for (const j of TODOS) {
      const l = leccionDe(j)
      if (!l) continue
      for (const p of l.paginas) {
        expect(p.items.length, j.id).toBeGreaterThan(0)
        if (!p.numerada) expect(p.items.length, j.id).toBeLessThanOrEqual(4)
      }
    }
  })
})

describe('Taller de color', () => {
  it('los primarios y secundarios salen como en las témperas', () => {
    const hex = (r) => mezclarGotas(leerReceta(r))
    expect(hex('r1 y1')).toEqual([1, 0.5, 0]) // naranja
    expect(hex('r1 b1')).toEqual([0.5, 0, 0.5]) // violeta
    expect(hex('y1 b1')[1]).toBeGreaterThan(hex('y1 b1')[0]) // verde
    expect(hex('r1 w2')[0]).toBe(1) // rosado: el blanco no apaga el rojo
    // Dos gotas de cada uno es el mismo color que una: cuenta la proporción.
    expect(distancia(hex('r2 y2'), hex('r1 y1'))).toBe(0)
  })

  it('cada reto se logra con sus botes, y la pista lleva al color sin lavar', () => {
    for (const j of de('color')) {
      expect(j.data.retos.length, j.id).toBeGreaterThanOrEqual(4)
      for (const r of j.data.retos) {
        const receta = leerReceta(r.meta)
        const botes = r.botes ? [...r.botes] : ['r', 'y', 'b', 'w', 'k']
        for (const b of Object.keys(receta)) expect(botes, `${j.id}: ${r.meta}`).toContain(b)
        for (const b of botes) expect(BOTES[b], j.id).toBeTruthy()
        expect(r.explica.length, j.id).toBeGreaterThan(10)
        // Siguiendo sólo las pistas, desde el pincel limpio, se llega.
        const meta = mezclarGotas(receta)
        const g = {}
        let n = 0
        for (; n < 16 && distancia(mezclarGotas(g), meta) > PARECIDO; n++) {
          const b = pistaColor(g, meta, receta)
          expect(b, `${j.id}: «${r.texto}» se trabó en ${JSON.stringify(g)}`).not.toBe('lavar')
          g[b] = (g[b] ?? 0) + 1
        }
        expect(distancia(mezclarGotas(g), meta), `${j.id}: «${r.texto}»`).toBeLessThanOrEqual(
          PARECIDO,
        )
      }
    }
  })
})

describe('técnicas, sesiones, xilófono y experimentos', () => {
  it('cada técnica tiene su guía y sus pasos', () => {
    for (const j of de('tecnica'))
      for (const [titulo, guia, como] of j.data.tecnicas) {
        const letra = /^[\p{L}]$/u.test(guia)
        expect(GUIAS_TECNICA[guia] || letra, `${j.id}: ${titulo}`).toBeTruthy()
        expect(como.split('|').length, `${j.id}: ${titulo}`).toBeGreaterThanOrEqual(3)
      }
  })

  it('una sesión empieza calentando, termina en calma y cada ejercicio se mide', () => {
    for (const j of de('sesion')) {
      const es = j.data.ejercicios
      expect(es[0].fase, j.id).toBe('calienta')
      expect(es.at(-1).fase, j.id).toBe('calma')
      expect(j.data.papa, j.id).toBeTruthy()
      for (const e of es) {
        expect(Boolean(e.seg) !== Boolean(e.reps), `${j.id}: ${e.nombre}`).toBe(true)
        if (e.seg) expect(e.seg, e.nombre).toBeLessThanOrEqual(60)
        expect(e.como.split('|').length, `${j.id}: ${e.nombre}`).toBeGreaterThanOrEqual(2)
      }
      const { pasos } = armarCiencia(j)
      expect(pasos.map((p) => p.nombre)).toEqual(es.map((e) => e.nombre))
    }
  })

  it('las melodías usan notas del xilófono', () => {
    for (const j of de('melodia'))
      for (const [t, notas] of j.data.melodias)
        expect(leerMelodia(notas).length, `${j.id}: ${t}`).toBeGreaterThanOrEqual(3)
  })

  it('un experimento: lo que se predice es lo mismo que luego se observa', () => {
    for (const j of de('experimento'))
      for (const e of j.data.experimentos) {
        const [, ...pred] = e.prediccion
        const [, buena, ...malas] = e.observa
        expect(new Set(pred), `${j.id}: ${e.titulo}`).toEqual(new Set([buena, ...malas]))
        expect(e.materiales.split('|').length, e.titulo).toBeGreaterThanOrEqual(2)
        expect(e.pasos.split('|').length, e.titulo).toBeGreaterThanOrEqual(2)
        expect(e.explica.length, e.titulo).toBeGreaterThan(40)
      }
  })
})

describe('en la cartilla', () => {
  it('ningún práctico choca con el id de un juego que ya existía', () => {
    const ids = [...TODOS_CIENCIA, ...JUEGOS_SEC].map((j) => j.id)
    const repetidos = ids.filter((id, k) => ids.indexOf(id) !== k)
    expect(repetidos).toEqual([])
  })

  const temasPri = Object.entries(CARTILLA).flatMap(([g, areas]) =>
    Object.values(areas).flatMap((tris) => tris.flat().map((t) => ({ g, t }))),
  )
  const temasSec = Object.entries(CARTILLA_SEC).flatMap(([g, areas]) =>
    Object.values(areas).flatMap((tris) => tris.flat().map((t) => ({ g, t }))),
  )
  it('cada actividad práctica va PRIMERO en un tema de su grado', () => {
    for (const [lista, temas] of [
      [JUEGOS_PRACTICA_PRI, temasPri],
      [JUEGOS_PRACTICA_SEC, temasSec],
    ])
      for (const j of lista) {
        const donde = temas.filter(({ t }) => t.juegos.some((r) => r[1] === j.id))
        expect(donde.length, j.id).toBe(1)
        expect(Number(donde[0].g), j.id).toBe(j.grado)
        // Primero, o detrás de otro práctico del mismo tema.
        const k = donde[0].t.juegos.findIndex((r) => r[1] === j.id)
        const antes = donde[0].t.juegos.slice(0, k).map((r) => r[1])
        expect(
          antes.every((id) => PRACTICOS.some((p) => p.id === id)),
          j.id,
        ).toBe(true)
      }
  })

  it('Artes, Ed. Física y Música tienen práctica en cada grado, de 1.° de Primaria a 6.° de Secundaria', () => {
    for (const [lista, nivel] of [
      [JUEGOS_PRACTICA_PRI, 'P'],
      [JUEGOS_PRACTICA_SEC, 'S'],
    ])
      for (const g of [1, 2, 3, 4, 5, 6])
        for (const area of ['art', 'ef', 'mus'])
          expect(
            lista.some((j) => j.grado === g && j.area === area),
            `${nivel}${g} ${area}`,
          ).toBe(true)
  })
})
